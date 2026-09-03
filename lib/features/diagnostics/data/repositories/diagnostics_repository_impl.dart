import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:network_info_plus/network_info_plus.dart';

import '../../../heatmap/domain/services/connected_signal_service.dart';
import '../../../monitoring/domain/usecases/ping_node_usecase.dart';
import '../../../performance/domain/entities/speed_test_progress.dart';
import '../../../performance/domain/entities/speed_test_result.dart';
import '../../../performance/domain/repositories/speed_test_history_repository.dart';
import '../../../performance/domain/usecases/run_speed_test_usecase.dart';
import '../../../security/data/datasources/dns_test_data_source.dart';
import '../../../security/domain/entities/dns_test_result.dart';
import 'package:torcav/core/network/network_context_type.dart';
import '../../../security/domain/services/network_context_resolver.dart';
import '../../../wifi_scan/domain/entities/wifi_network.dart';
import '../../../wifi_scan/domain/services/scan_session_store.dart';
import '../../../wifi_scan/domain/usecases/scan_wifi.dart';
import '../../domain/entities/diagnostic_findings.dart';
import '../../domain/entities/diagnosis_inputs.dart';
import '../../domain/repositories/diagnostics_repository.dart';

@LazySingleton(as: DiagnosticsRepository)
class DiagnosticsRepositoryImpl implements DiagnosticsRepository {
  final RunSpeedTestUseCase _runSpeedTest;
  final DnsDataSource _dnsDataSource;
  final ConnectedSignalService _connectedSignal;
  final ScanSessionStore _scanStore;
  final NetworkContextResolver _contextResolver;
  final PingNodeUseCase _pingNode;
  final NetworkInfo _networkInfo;
  final SpeedTestHistoryRepository _speedHistory;
  final ScanWifi _scanWifi;

  DiagnosticsRepositoryImpl(
    this._runSpeedTest,
    this._dnsDataSource,
    this._connectedSignal,
    this._scanStore,
    this._contextResolver,
    this._pingNode,
    this._networkInfo,
    this._speedHistory,
    this._scanWifi,
  );

  @override
  Stream<DiagnosticsProgress> collectInputs() async* {
    // Step 1: signal + visible networks (cheap, sync-ish).
    yield const DiagnosticsProgress(
      step: DiagnosticsStep.signal,
      progress: 0.05,
    );

    // The scan and the live signal read are independent, so pay for the slower
    // one rather than both. The channel step needs each of them.
    final scanFuture = _freshScan();
    final connectedSignal = await _connectedSignal.getConnectedSignal();

    yield DiagnosticsProgress(
      step: DiagnosticsStep.channel,
      progress: 0.12,
      findings: DiagnosticFindings(
        ssid:
            connectedSignal?.ssid.isEmpty ?? true
                ? null
                : connectedSignal!.ssid,
        rssi: connectedSignal?.rssi,
      ),
    );

    final scan = await scanFuture;
    final visible = scan.networks;
    final connected = _resolveConnectedNetwork(visible, connectedSignal);

    var findings = _initialFindings(connected, visible, scan.ageSeconds);

    yield DiagnosticsProgress(
      step: DiagnosticsStep.speedTest,
      progress: 0.2,
      findings: findings,
      partialInputs: DiagnosisInputs(
        connectedNetwork: connected,
        visibleNetworks: visible,
        speedTest: null,
        gatewayPingMs: null,
        dnsBenchmark: null,
        context: NetworkContextType.unknown,
      ),
    );

    // Step 2: kick off speed test, DNS benchmark, and gateway ping in parallel.
    final dnsFuture = _safeDnsBenchmark();
    final contextFuture = _safeContext(connected);
    final gatewayPingFuture = _safeGatewayPing();

    SpeedTestResult? speedTest;
    await for (final progress in _safeSpeedTestStream()) {
      // Map the speed test's own position — phase plus how far through that
      // phase it is — into the 0.25 .. 0.85 slice of overall progress. Using
      // the phase alone would pin the bar for the whole 10 s of each transfer.
      yield DiagnosticsProgress(
        step: DiagnosticsStep.speedTest,
        progress: 0.25 + _phaseFraction(progress) * 0.6,
        findings: findings,
        speedSample: progress,
      );
      if (progress.phase == SpeedTestPhase.done) {
        speedTest = SpeedTestResult(
          recordedAt: DateTime.now(),
          latencyMs: progress.latencyMs,
          jitterMs: progress.jitterMs,
          downloadMbps: progress.downloadMbps,
          uploadMbps: progress.uploadMbps,
          packetLoss: progress.packetLoss,
          loadedLatencyMs: progress.loadedLatencyMs,
        );
      }
    }

    // The diagnosis just spent a full speed test's worth of time and data.
    // Persisting it feeds plan comparison, the dashboard tile and the ISP
    // evidence report from the same measurement instead of asking the user to
    // run a second one.
    if (speedTest != null) await _safeSaveSpeedTest(speedTest);

    yield DiagnosticsProgress(
      step: DiagnosticsStep.dns,
      progress: 0.9,
      findings: findings,
    );

    final dns = await dnsFuture;
    final context = await contextFuture;
    final gatewayPing = await gatewayPingFuture;

    if (dns != null && dns.latencyMs >= 0) {
      findings = findings.copyWith(
        dnsName: dns.name,
        dnsLatencyMs: dns.latencyMs,
      );
    }

    final inputs = DiagnosisInputs(
      connectedNetwork: connected,
      visibleNetworks: visible,
      speedTest: speedTest,
      gatewayPingMs: gatewayPing,
      dnsBenchmark: dns,
      context: context,
    );

    yield DiagnosticsProgress(
      step: DiagnosticsStep.finalize,
      progress: 1.0,
      findings: findings,
      partialInputs: inputs,
    );
  }

  /// Signal and channel findings, both readable without any network round-trip.
  ///
  /// [WifiNetwork.channel] is 0 on the synthetic record built when the
  /// connected AP is missing from the scan; that is reported as "no channel"
  /// rather than as channel zero.
  DiagnosticFindings _initialFindings(
    WifiNetwork? connected,
    List<WifiNetwork> visible,
    int? scanAgeSeconds,
  ) {
    if (connected == null) {
      return DiagnosticFindings(
        channelDataAvailable: visible.isNotEmpty,
        scanAgeSeconds: scanAgeSeconds,
      );
    }
    final channel = connected.channel > 0 ? connected.channel : null;
    return DiagnosticFindings(
      ssid: connected.ssid.isEmpty ? null : connected.ssid,
      rssi: connected.signalStrength,
      channel: channel,
      neighbourCount:
          channel == null
              ? null
              : visible
                  .where(
                    (n) =>
                        n.channel == channel &&
                        n.bssid.toUpperCase() != connected.bssid.toUpperCase(),
                  )
                  .length,
      channelDataAvailable: visible.isNotEmpty,
      scanAgeSeconds: scanAgeSeconds,
    );
  }

  /// Networks to analyse, refreshed when the last scan is no longer current.
  ///
  /// The channel evidence used to be computed from whatever the session store
  /// happened to hold — possibly a snapshot restored from days-old history —
  /// and presented as a current reading. Now the diagnosis runs its own scan
  /// and, when that is refused or fails, falls back to the cached sample while
  /// reporting how old it is.
  Future<_ScanData> _freshScan() async {
    final cached = _scanStore.latest;
    final cachedAge =
        cached == null ? null : DateTime.now().difference(cached.timestamp);

    if (cached != null && cachedAge! <= kDiagnosticsScanFreshness) {
      return _ScanData(cached.toLegacyNetworks(), cachedAge.inSeconds);
    }

    final fallback =
        cached == null
            ? const _ScanData(<WifiNetwork>[], null)
            : _ScanData(cached.toLegacyNetworks(), cachedAge!.inSeconds);

    try {
      final result = await _scanWifi();
      return result.fold((_) => fallback, (snapshot) {
        final sorted = snapshot.sortedBySignal();
        _scanStore.add(sorted);
        return _ScanData(sorted.toLegacyNetworks(), 0);
      });
    } catch (_) {
      return fallback;
    }
  }

  /// Best-effort persistence: a storage error must not fail a diagnosis whose
  /// measurements are already in hand.
  Future<void> _safeSaveSpeedTest(SpeedTestResult result) async {
    try {
      await _speedHistory.save(result);
    } catch (_) {
      // Ignored — the result still flows into this run's diagnosis.
    }
  }

  /// Build a [WifiNetwork] for the currently-connected AP. Prefers a row from
  /// the latest scan (it carries PHY rate / channel width / standard) and
  /// falls back to a synthetic record from [ConnectedSignal] alone.
  WifiNetwork? _resolveConnectedNetwork(
    List<WifiNetwork> visible,
    connectedSignal,
  ) {
    if (connectedSignal == null) return null;
    final bssid = (connectedSignal.bssid as String).toUpperCase();
    for (final net in visible) {
      if (net.bssid.toUpperCase() == bssid) {
        // Trust the live RSSI from the connected-signal channel — it's
        // typically fresher than the scan sample.
        return net.copyWith(signalStrength: connectedSignal.rssi as int);
      }
    }
    return WifiNetwork(
      ssid: connectedSignal.ssid as String,
      bssid: bssid,
      signalStrength: connectedSignal.rssi as int,
      channel: 0,
      frequency: connectedSignal.frequency as int,
      security: SecurityType.unknown,
    );
  }

  Future<DnsBenchmarkResult?> _safeDnsBenchmark() async {
    try {
      final group = await _dnsDataSource.runBenchmarkWithDnssec();
      if (group.benchmarks.isEmpty) return null;
      // benchmarks are pre-sorted ascending by latency; the first non-failed
      // entry is the winner.
      for (final b in group.benchmarks) {
        if (b.latencyMs >= 0) return b;
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  /// Resolve the default gateway IP via [NetworkInfo] and ping it. Best-
  /// effort: any failure (no Wi-Fi, permission denied, ICMP blocked)
  /// returns null and the caller treats gateway latency as unknown.
  Future<int?> _safeGatewayPing() async {
    try {
      final gateway = await _networkInfo.getWifiGatewayIP();
      if (gateway == null || gateway.isEmpty) return null;
      final result = await _pingNode(gateway);
      return result.fold((_) => null, (latency) => latency);
    } catch (_) {
      return null;
    }
  }

  Future<NetworkContextType> _safeContext(WifiNetwork? connected) async {
    if (connected == null) return NetworkContextType.unknown;
    try {
      return await _contextResolver.resolve(connected);
    } catch (_) {
      return NetworkContextType.unknown;
    }
  }

  Stream<SpeedTestProgress> _safeSpeedTestStream() async* {
    try {
      yield* _runSpeedTest.call();
    } catch (_) {
      yield const SpeedTestProgress(phase: SpeedTestPhase.done);
    }
  }

  /// Position of the speed test within its own run, 0..1.
  ///
  /// Weighted by each phase's real time budget (~1.5 s latency, 10 s download,
  /// 10 s upload) so the bar advances at a roughly constant rate, and offset by
  /// the within-phase fraction so it keeps moving during the two transfers.
  double _phaseFraction(SpeedTestProgress p) {
    final within = p.phaseProgress.clamp(0.0, 1.0);
    switch (p.phase) {
      case SpeedTestPhase.idle:
        return 0;
      case SpeedTestPhase.latency:
        return 0.07;
      case SpeedTestPhase.download:
        return 0.07 + within * 0.47;
      case SpeedTestPhase.upload:
        return 0.54 + within * 0.46;
      case SpeedTestPhase.done:
        return 1.0;
    }
  }
}

/// Networks the diagnosis will analyse, plus how old that sample is in
/// seconds (0 for a scan taken just now, null when there is no sample at all).
class _ScanData {
  const _ScanData(this.networks, this.ageSeconds);

  final List<WifiNetwork> networks;
  final int? ageSeconds;
}
