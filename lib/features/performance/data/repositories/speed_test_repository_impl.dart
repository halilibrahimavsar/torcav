import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/speed_test_budget.dart';
import '../../domain/entities/speed_test_failure.dart';
import '../../domain/entities/speed_test_progress.dart';
import '../../domain/repositories/speed_test_repository.dart';
import '../../domain/services/latency_stats.dart';
import '../../domain/services/throughput_meter.dart';

/// Measures latency, download and upload against `speed.cloudflare.com`.
///
/// Time budgets, not sizes: ~1.5 s of pings, then 10 s in each direction, so
/// a run takes about 22 s on any line (see [SpeedTestBudget]).
///
/// Cancelling the stream stops everything at once — transfers, the pings
/// under load and their connections. A run that measures nothing ends in a
/// [SpeedTestFailure], never in a result full of zeros.
@LazySingleton(as: SpeedTestRepository)
class SpeedTestRepositoryImpl implements SpeedTestRepository {
  const SpeedTestRepositoryImpl() : _config = const _RunConfig();

  /// Points the test at a local server with short budgets.
  @visibleForTesting
  SpeedTestRepositoryImpl.forTest({
    required String baseUrl,
    Duration download = const Duration(milliseconds: 600),
    Duration upload = const Duration(milliseconds: 600),
    Duration pingTimeout = const Duration(milliseconds: 500),
  }) : _config = _RunConfig(
         baseUrl: baseUrl,
         download: download,
         upload: upload,
         pingTimeout: pingTimeout,
         tick: const Duration(milliseconds: 50),
         loadedPingGap: const Duration(milliseconds: 50),
         slowUploadGrace: const Duration(milliseconds: 500),
       );

  final _RunConfig _config;

  @override
  Stream<SpeedTestProgress> runSpeedTest() {
    late final StreamController<SpeedTestProgress> controller;
    late final _SpeedTestRun run;
    controller = StreamController<SpeedTestProgress>(
      onListen: () async {
        run = _SpeedTestRun(_config, controller.add);
        try {
          await run.execute();
        } catch (e, st) {
          if (!run.cancelled) controller.addError(e, st);
        } finally {
          run.cancel();
          await controller.close();
        }
      },
      // Not awaiting the run: on a stalled line that would leave "Stop"
      // waiting for the very answer that is not coming.
      onCancel: () => run.cancel(),
    );
    return controller.stream;
  }
}

class _RunConfig {
  const _RunConfig({
    this.baseUrl = 'https://speed.cloudflare.com',
    this.download = SpeedTestBudget.download,
    this.upload = SpeedTestBudget.upload,
    this.pingTimeout = const Duration(seconds: 3),
    this.tick = const Duration(milliseconds: 200),
    this.loadedPingGap = const Duration(milliseconds: 500),
    this.slowUploadGrace = const Duration(seconds: 6),
  });

  final String baseUrl;
  final Duration download;
  final Duration upload;
  final Duration pingTimeout;

  /// How often a live reading is emitted.
  final Duration tick;
  final Duration loadedPingGap;

  /// Extra time a very slow line gets to finish its first upload chunk.
  final Duration slowUploadGrace;

  static const pings = 7;

  /// Parallel transfers, so one connection's limits do not cap the line.
  static const downloadStreams = 4;
  static const uploadStreams = 3;

  static const connectTimeout = Duration(seconds: 8);

  Uri get pingUri => Uri.parse('$baseUrl/__down?bytes=1');

  /// Large enough to last seconds on mid-speed lines; faster ones loop.
  Uri get downloadUri => Uri.parse('$baseUrl/__down?bytes=20000000');
  Uri get uploadUri => Uri.parse('$baseUrl/__up');
}

/// One run: its connections, its timers and its numbers so far.
class _SpeedTestRun {
  _SpeedTestRun(this._config, this._emit);

  final _RunConfig _config;
  final void Function(SpeedTestProgress) _emit;
  final Set<HttpClient> _clients = {};

  bool cancelled = false;

  SpeedTestProgress _now = const SpeedTestProgress(
    phase: SpeedTestPhase.latency,
  );

  void cancel() {
    cancelled = true;
    for (final client in [..._clients]) {
      _close(client);
    }
  }

  Future<void> execute() async {
    _publish(_now);

    await _measureLatency();
    if (cancelled) return;

    _publish(_now.copyWith(phase: SpeedTestPhase.download, phaseProgress: 0));
    await _measureDownload();
    if (cancelled) return;

    _publish(
      _now.copyWith(
        phase: SpeedTestPhase.upload,
        phaseProgress: 0,
        liveMbps: 0,
      ),
    );
    await _measureUpload();
    if (cancelled) return;

    _publish(
      _now.copyWith(phase: SpeedTestPhase.done, phaseProgress: 1, liveMbps: 0),
    );
  }

  void _publish(SpeedTestProgress progress) {
    _now = progress;
    if (!cancelled) _emit(progress);
  }

  // ── Latency ───────────────────────────────────────────────────────────────

  /// One discarded request pays for DNS, TCP and TLS; the timed ones reuse
  /// its connection. Every reply is published, so the screen shows them
  /// arrive instead of a pause.
  Future<void> _measureLatency() async {
    final client = _open();
    await _ping(client, timeout: _RunConfig.connectTimeout);

    final samples = <double>[];
    var failed = 0;
    for (var i = 0; i < _RunConfig.pings && !cancelled; i++) {
      final rtt = await _ping(client);
      if (rtt == null) {
        failed++;
        // Nothing has answered at all: there is no internet to measure.
        if (samples.isEmpty && failed >= 3) {
          throw const SpeedTestFailure(SpeedTestFailureReason.offline);
        }
      } else {
        samples.add(rtt);
      }
      _publish(
        _now.copyWith(
          latencyMs: LatencyStats.median(samples),
          jitterMs: LatencyStats.jitter(samples),
          packetLoss: failed / (i + 1) * 100,
          phaseProgress: (i + 1) / _RunConfig.pings,
        ),
      );
    }
    _close(client);
  }

  /// Round trip of a one-byte request in ms, or null when it failed.
  Future<double?> _ping(HttpClient client, {Duration? timeout}) async {
    final sw = Stopwatch()..start();
    try {
      await () async {
        final request = await client.getUrl(_config.pingUri);
        final response = await request.close();
        await response.drain<void>();
      }().timeout(timeout ?? _config.pingTimeout);
      return sw.elapsedMicroseconds / 1000;
    } catch (_) {
      return null;
    }
  }

  // ── Download ──────────────────────────────────────────────────────────────

  Future<void> _measureDownload() async {
    final client = _open();
    final pingClient = _open();
    final sw = Stopwatch()..start();
    final meter = ThroughputMeter();
    final loaded = <double>[];
    var refused = false;
    var running = true;

    final ticker = Timer.periodic(_config.tick, (_) {
      _publish(
        _now.copyWith(
          downloadMbps: meter.averageMbps,
          liveMbps: meter.liveMbps(sw.elapsedMilliseconds),
          loadedLatencyMs: LatencyStats.median(loaded),
          phaseProgress: _fraction(sw.elapsed, _config.download),
        ),
      );
    });
    // Closing the client is what ends a transfer that has stalled: its read
    // would otherwise wait far past the budget.
    final deadline = Timer(_config.download, () {
      running = false;
      _close(client);
    });

    // Latency while the line is busy — the difference to the idle figure is
    // the bufferbloat evidence. The first reply includes the handshake.
    unawaited(() async {
      await _ping(pingClient);
      while (running && !cancelled) {
        final rtt = await _ping(pingClient);
        if (rtt != null && running) loaded.add(rtt);
        await Future<void>.delayed(_config.loadedPingGap);
      }
    }());

    Future<void> worker() async {
      while (running && !cancelled) {
        try {
          final request = await client.getUrl(_config.downloadUri);
          final response = await request.close();
          if (response.statusCode < 200 || response.statusCode >= 300) {
            refused = true;
            return;
          }
          await for (final chunk in response) {
            if (!running) return;
            meter.add(chunk.length, sw.elapsedMilliseconds);
          }
        } catch (_) {
          return;
        }
      }
    }

    await Future.wait([
      for (var i = 0; i < _RunConfig.downloadStreams; i++) worker(),
    ]);
    running = false;
    ticker.cancel();
    deadline.cancel();
    _close(client);
    _close(pingClient);
    if (cancelled) return;

    if (meter.totalBytes == 0) {
      throw SpeedTestFailure(
        refused
            ? SpeedTestFailureReason.serverBusy
            : SpeedTestFailureReason.offline,
      );
    }
    _publish(
      _now.copyWith(
        downloadMbps: meter.averageMbps,
        liveMbps: meter.averageMbps,
        loadedLatencyMs: LatencyStats.median(loaded),
        phaseProgress: 1,
      ),
    );
  }

  // ── Upload ────────────────────────────────────────────────────────────────

  static const _minChunk = 64 * 1024;
  static const _maxChunk = 6 * 1024 * 1024;

  /// Time one chunk should take; sizes adapt to it, so a slow line reports
  /// as often as a fast one and does not overrun on one huge request.
  static const _chunkTargetMs = 400;

  /// Only bytes the server confirmed count: what sits in the phone's send
  /// buffer has not been uploaded yet.
  Future<void> _measureUpload() async {
    final client = _open();
    final payload = Uint8List(_maxChunk)..fillRange(0, _maxChunk, 0x41);
    final sw = Stopwatch()..start();
    final meter = ThroughputMeter();
    var running = true;

    final ticker = Timer.periodic(_config.tick, (_) {
      _publish(
        _now.copyWith(
          uploadMbps: meter.averageMbps,
          liveMbps: meter.liveMbps(sw.elapsedMilliseconds),
          phaseProgress: _fraction(sw.elapsed, _config.upload),
        ),
      );
    });
    Timer? grace;
    final deadline = Timer(_config.upload, () {
      running = false;
      if (meter.totalBytes > 0) {
        _close(client);
      } else {
        grace = Timer(_config.slowUploadGrace, () => _close(client));
      }
    });

    Future<void> worker() async {
      var chunk = 2 * _minChunk;
      while (running && !cancelled) {
        final startedMs = sw.elapsedMilliseconds;
        try {
          final request = await client.postUrl(_config.uploadUri);
          request.headers.set(
            HttpHeaders.contentTypeHeader,
            'application/octet-stream',
          );
          request.contentLength = chunk;
          request.add(Uint8List.sublistView(payload, 0, chunk));
          final response = await request.close();
          await response.drain<void>();
          if (response.statusCode < 200 || response.statusCode >= 300) return;
        } catch (_) {
          return;
        }
        final now = sw.elapsedMilliseconds;
        meter.add(chunk, now);
        final took = (now - startedMs).clamp(1, 1 << 20);
        final ideal = chunk * _chunkTargetMs ~/ took;
        chunk = ideal.clamp(chunk ~/ 4, chunk * 4).clamp(_minChunk, _maxChunk);
      }
    }

    await Future.wait([
      for (var i = 0; i < _RunConfig.uploadStreams; i++) worker(),
    ]);
    ticker.cancel();
    deadline.cancel();
    grace?.cancel();
    _close(client);

    // A download worked, so a missing upload is reported as "not measured"
    // (0) rather than throwing the whole result away.
    _publish(
      _now.copyWith(
        uploadMbps: meter.averageMbps,
        liveMbps: meter.averageMbps,
        phaseProgress: 1,
      ),
    );
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  HttpClient _open() {
    final client =
        HttpClient()
          ..connectionTimeout = _RunConfig.connectTimeout
          // Count what crosses the line, not what it unpacks to.
          ..autoUncompress = false;
    _clients.add(client);
    return client;
  }

  void _close(HttpClient client) {
    if (_clients.remove(client)) client.close(force: true);
  }

  static double _fraction(Duration elapsed, Duration budget) =>
      (elapsed.inMilliseconds / budget.inMilliseconds).clamp(0.0, 1.0);
}
