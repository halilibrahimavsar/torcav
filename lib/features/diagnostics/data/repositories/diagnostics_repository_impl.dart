import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:network_info_plus/network_info_plus.dart';

import '../../../../core/settings/app_settings_store.dart';

import '../../../heatmap/domain/services/connected_signal_service.dart';
import '../../../monitoring/domain/usecases/ping_node_usecase.dart';
import '../../../performance/domain/entities/measured_on.dart';
import '../../../performance/domain/entities/speed_test_failure.dart';
import '../../../performance/domain/entities/speed_test_progress.dart';
import '../../../performance/domain/entities/speed_test_result.dart';
import '../../../performance/domain/repositories/speed_test_history_repository.dart';
import '../../../performance/domain/services/measurement_context_service.dart';
import '../../../performance/domain/usecases/run_speed_test_usecase.dart';
import '../../../ping_stabilizer/domain/entities/dns_candidate.dart';
import '../../../ping_stabilizer/domain/repositories/ping_stabilizer_repository.dart';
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
  final AppSettingsStore _settings;
  final MeasurementContextService _measuredOn;
  final PingStabilizerRepository _resolvers;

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
    this._settings,
    this._measuredOn,
    this._resolvers,
  );

  @override
  Stream<DiagnosticsProgress> collectInputs({
    Duration? reuseSpeedTestWithin,
  }) async* {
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
    final systemDnsFuture = _safeSystemDns();
    final contextFuture = _safeContext(connected);
    final gatewayPingFuture = _safeGatewayPing();
    // The line the speed test is about to measure.
    final measuredOnFuture = _measuredOn.current();

    SpeedTestResult? speedTest;
    SpeedTestFailureReason? speedFailure;
    var measuredNow = false;

    final recent = await _recentSpeedTest(
      reuseSpeedTestWithin,
      measuredOnFuture,
    );
    if (recent != null) {
      speedTest = recent;
      yield DiagnosticsProgress(
        step: DiagnosticsStep.speedTest,
        progress: 0.85,
        findings: findings,
        speedSample: SpeedTestProgress(
          phase: SpeedTestPhase.done,
          latencyMs: recent.latencyMs,
          jitterMs: recent.jitterMs,
          downloadMbps: recent.downloadMbps,
          uploadMbps: recent.uploadMbps,
          packetLoss: recent.packetLoss,
          loadedLatencyMs: recent.loadedLatencyMs,
          phaseProgress: 1,
        ),
      );
    }

    final Stream<SpeedTestProgress> speedStream =
        recent != null
            ? const Stream.empty()
            : _safeSpeedTestStream((reason) => speedFailure = reason);
    await for (final progress in speedStream) {
      // Map the speed test's own position — phase plus how far through that
      // phase it is — into the 0.25 .. 0.85 slice of overall progress. Using
      // the phase alone would pin the bar for the whole 10 s of each transfer.
      yield DiagnosticsProgress(
        step: DiagnosticsStep.speedTest,
        progress: 0.25 + _phaseFraction(progress) * 0.6,
        findings: findings,
        speedSample: progress,
      );
      // A test that moved nothing is not a 0 Mbps line.
      if (progress.phase == SpeedTestPhase.done && progress.downloadMbps > 0) {
        measuredNow = true;
        speedTest = SpeedTestResult(
          recordedAt: DateTime.now(),
          latencyMs: progress.latencyMs,
          jitterMs: progress.jitterMs,
          downloadMbps: progress.downloadMbps,
          uploadMbps: progress.uploadMbps,
          packetLoss: progress.packetLoss,
          loadedLatencyMs: progress.loadedLatencyMs,
          measuredOn: await measuredOnFuture,
        );
      }
    }

    // The diagnosis just spent a full speed test's worth of time and data.
    // Persisting it feeds plan comparison, the dashboard tile and the ISP
    // evidence report from the same measurement instead of asking the user to
    // run a second one.
    if (speedTest != null && measuredNow) await _safeSaveSpeedTest(speedTest);

    yield DiagnosticsProgress(
      step: DiagnosticsStep.dns,
      progress: 0.9,
      findings: findings,
    );

    final dns = await dnsFuture;
    final systemDns = await systemDnsFuture;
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
      // The home plan only judges a result measured on the home line: over
      // mobile data, or on someone else's Wi-Fi, there is nothing to compare.
      planMbps:
          speedTest == null || speedTest.measuredOn.countsForPlan()
              ? _settings.value.planDownloadMbps
              : null,
      linkSpeedMbps: connectedSignal?.linkSpeedMbps,
      systemDns: systemDns,
      // Neither the test server nor any resolver answered. One of the two
      // alone can be a blocked server; both is a dead line.
      internetUnreachable:
          speedFailure == SpeedTestFailureReason.offline && dns == null,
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

  /// The speed test, ending quietly when it fails: [onFailure] says why, and
  /// the diagnosis goes on without a speed instead of with a zero.
  ///
  /// `await for`, not `yield*`: a delegated stream hands its errors straight
  /// to the listener and this `catch` would never see them.
  Stream<SpeedTestProgress> _safeSpeedTestStream(
    void Function(SpeedTestFailureReason) onFailure,
  ) async* {
    try {
      await for (final progress in _runSpeedTest.call()) {
        yield progress;
      }
    } catch (e) {
      onFailure(
        e is SpeedTestFailure ? e.reason : SpeedTestFailureReason.offline,
      );
    }
  }

  /// The newest stored result, when it is younger than [within] and was
  /// measured on the connection in use now.
  Future<SpeedTestResult?> _recentSpeedTest(
    Duration? within,
    Future<MeasuredOn> measuredOn,
  ) async {
    if (within == null) return null;
    try {
      final now = await measuredOn;
      final results = await _speedHistory.getRecent(limit: 1);
      if (results.isEmpty) return null;
      final last = results.first;
      final age = DateTime.now().difference(last.recordedAt);
      if (age.isNegative || age > within || last.downloadMbps <= 0) return null;
      final on = last.measuredOn;
      final sameLine =
          on.link != MeasuredLink.unknown &&
          on.link == now.link &&
          (now.link != MeasuredLink.wifi ||
              (now.bssid == null && now.ssid == null) ||
              on.isSameWifi(bssid: now.bssid, ssid: now.ssid));
      return sameLine ? last : null;
    } catch (_) {
      return null;
    }
  }

  /// The network's own resolver, measured the way the public ones are.
  Future<DnsBenchmarkResult?> _safeSystemDns() async {
    try {
      final ips = await _resolvers.systemDnsServers();
      if (ips.isEmpty) return null;
      final ip = ips.first;
      final measured = await _resolvers.benchmarkDns([
        DnsCandidate(ip: ip, label: ip),
      ]);
      final rtt = measured.fold(
        (_) => null,
        (list) => list.isEmpty ? null : list.first.lastRttMs,
      );
      if (rtt == null) return null;
      return DnsBenchmarkResult(
        name: ip,
        primaryIp: ip,
        latencyMs: rtt.round(),
        features: const [],
      );
    } catch (_) {
      return null;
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
        return within * 0.07;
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
