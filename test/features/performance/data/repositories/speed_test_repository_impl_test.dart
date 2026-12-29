import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/features/performance/data/repositories/speed_test_repository_impl.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_failure.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_progress.dart';

/// A stand-in for the test server that counts what it is asked for.
class _Server {
  _Server._(this._server);

  final HttpServer _server;
  int pings = 0;
  int uploadedBytes = 0;

  /// Status answered to large downloads; anything but 200 refuses them.
  int downloadStatus = 200;

  /// Accepts downloads but never sends a byte.
  bool stallDownloads = false;

  String get url => 'http://127.0.0.1:${_server.port}';

  static Future<_Server> start() async {
    final server = _Server._(await HttpServer.bind('127.0.0.1', 0));
    server._server.listen(
      (request) => unawaited(server._handle(request).catchError((_) {})),
    );
    return server;
  }

  Future<void> _handle(HttpRequest request) async {
    final response = request.response;
    if (request.uri.path == '/__up') {
      await for (final chunk in request) {
        uploadedBytes += chunk.length;
      }
      await response.close();
      return;
    }
    if (request.uri.queryParameters['bytes'] == '1') {
      pings++;
      response.add([1]);
      await response.close();
      return;
    }
    if (downloadStatus != 200) {
      response.statusCode = downloadStatus;
      await response.close();
      return;
    }
    if (stallDownloads) {
      await response.flush();
      return;
    }
    final chunk = Uint8List(64 * 1024);
    for (var i = 0; i < 300; i++) {
      response.add(chunk);
      await response.flush();
    }
    await response.close();
  }

  Future<void> stop() => _server.close(force: true);
}

void main() {
  late _Server server;

  setUp(() async => server = await _Server.start());
  tearDown(() => server.stop());

  test('measures both directions and shows live readings on the way', () async {
    final repo = SpeedTestRepositoryImpl.forTest(baseUrl: server.url);
    final events = await repo.runSpeedTest().toList();
    final done = events.last;

    expect(done.phase, SpeedTestPhase.done);
    expect(done.latencyMs, greaterThan(0));
    expect(done.downloadMbps, greaterThan(0));
    expect(done.uploadMbps, greaterThan(0));
    expect(done.packetLoss, 0);
    expect(server.uploadedBytes, greaterThan(0));

    Iterable<SpeedTestProgress> of(SpeedTestPhase p) =>
        events.where((e) => e.phase == p);
    // Each ping is its own event, so the screen has something to show.
    expect(of(SpeedTestPhase.latency).length, greaterThanOrEqualTo(7));
    expect(of(SpeedTestPhase.download).any((e) => e.liveMbps > 0), isTrue);
    expect(of(SpeedTestPhase.upload).any((e) => e.liveMbps > 0), isTrue);
  });

  test('a dead line is a failure, not a 0 Mbps result', () async {
    final url = server.url;
    await server.stop();
    final repo = SpeedTestRepositoryImpl.forTest(baseUrl: url);
    await expectLater(
      repo.runSpeedTest().toList(),
      throwsA(
        isA<SpeedTestFailure>().having(
          (f) => f.reason,
          'reason',
          SpeedTestFailureReason.offline,
        ),
      ),
    );
  });

  test('a refusing server is told apart from a dead line', () async {
    server.downloadStatus = 429;
    final repo = SpeedTestRepositoryImpl.forTest(baseUrl: server.url);
    await expectLater(
      repo.runSpeedTest().toList(),
      throwsA(
        isA<SpeedTestFailure>().having(
          (f) => f.reason,
          'reason',
          SpeedTestFailureReason.serverBusy,
        ),
      ),
    );
  });

  test('a stalled download ends with its budget', () async {
    server.stallDownloads = true;
    final repo = SpeedTestRepositoryImpl.forTest(baseUrl: server.url);
    final sw = Stopwatch()..start();
    await expectLater(
      repo.runSpeedTest().toList(),
      throwsA(isA<SpeedTestFailure>()),
    );
    expect(sw.elapsed, lessThan(const Duration(seconds: 4)));
  });

  test('stopping returns at once and leaves no pings behind', () async {
    server.stallDownloads = true;
    final repo = SpeedTestRepositoryImpl.forTest(
      baseUrl: server.url,
      download: const Duration(seconds: 30),
    );
    final downloading = Completer<void>();
    final sub = repo.runSpeedTest().listen((p) {
      if (p.phase == SpeedTestPhase.download && !downloading.isCompleted) {
        downloading.complete();
      }
    });
    await downloading.future;
    await Future<void>.delayed(const Duration(milliseconds: 200));

    final sw = Stopwatch()..start();
    await sub.cancel();
    expect(sw.elapsedMilliseconds, lessThan(300));

    // The pings under load used to go on until the app was killed.
    await Future<void>.delayed(const Duration(milliseconds: 150));
    final after = server.pings;
    await Future<void>.delayed(const Duration(milliseconds: 400));
    expect(server.pings, after);
  });
}
