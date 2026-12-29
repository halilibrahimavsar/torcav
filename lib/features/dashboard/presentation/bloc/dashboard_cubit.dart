import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/network/connectivity_watcher.dart';
import '../../../../core/settings/app_settings_store.dart';
import '../../../cellular/data/services/connection_snapshot_service.dart';
import '../../../cellular/domain/entities/cellular_status.dart';
import '../../../heatmap/domain/services/connected_signal_service.dart';
import '../../../monitoring/data/datasources/background_watch_log.dart';
import '../../../monitoring/domain/entities/background_finding.dart';
import '../../../monitoring/domain/services/background_findings_importer.dart';
import '../../../performance/domain/services/current_link_result.dart';
import '../../../performance/domain/repositories/speed_test_history_repository.dart';
import '../../../performance/domain/services/scheduled_probe_importer.dart';
import 'package:torcav/core/network/network_context_type.dart';
import '../../../security/domain/entities/security_assessment.dart';
import '../../../security/domain/repositories/security_repository.dart';
import '../../../security/domain/services/network_context_resolver.dart';
import '../../../security/domain/usecases/security_analyzer.dart';
import '../../../wifi_scan/domain/entities/wifi_network.dart';
import '../../../wifi_scan/domain/services/channel_rating_engine.dart';
import '../../../wifi_scan/domain/services/live_scan_service.dart';
import '../../../wifi_scan/domain/services/scan_session_store.dart';
import '../../../diagnostics/domain/entities/diagnosis_inputs.dart';
import '../../../diagnostics/domain/services/latest_check.dart';
import '../../../diagnostics/domain/usecases/diagnose_usecase.dart';
import '../../../diagnostics/domain/usecases/get_network_health_score_usecase.dart';
import '../../../diagnostics/domain/entities/network_health_score.dart';
import '../../data/datasources/score_history_local_data_source.dart';
import '../../domain/services/status_summary_builder.dart';
import '../../../security/domain/entities/security_event.dart';
import '../../../wifi_scan/domain/entities/channel_rating.dart';
import 'dashboard_state.dart';

/// The Status screen's data, kept current while the screen is visible.
///
/// "Live" means three loops, all paused while the screen is hidden or the
/// app is in the background ([setActive]):
///  - the Wi-Fi link's signal every [signalPollInterval] (a radio read, no
///    scan, so it costs nothing against Android's scan budget);
///  - a fresh Wi-Fi scan every [scanInterval] through [LiveScanService];
///  - a reload whenever the phone joins, leaves or switches networks.
/// Background speed probes and connection findings trigger a reload when
/// the app imports them.
@injectable
class DashboardCubit extends Cubit<DashboardState> {
  final NetworkInfo _networkInfo;
  final ScanSessionStore _scanStore;
  final SecurityAnalyzer _securityAnalyzer;
  final NetworkContextResolver _contextResolver;
  final ScoreHistoryLocalDataSource _scoreStore;
  final ChannelRatingEngine _ratingEngine;
  final ConnectedSignalService _signalService;
  final SecurityRepository _securityRepository;
  final SpeedTestHistoryRepository _speedRepository;
  final DiagnoseUseCase _diagnoseUseCase;
  final GetNetworkHealthScoreUseCase _healthScoreUseCase;
  final LiveScanService _liveScan;
  final ConnectivityWatcher _connectivity;
  final ConnectionSnapshotService _links;
  final ScheduledProbeImporter _probeImporter;
  final BackgroundFindingsImporter _findingsImporter;
  final BackgroundWatchLog _watchLog;
  final AppSettingsStore _settings;
  final LatestCheck _latestCheck;

  static const signalPollInterval = Duration(seconds: 3);
  static const scanInterval = Duration(seconds: 60);

  /// Wait for a network change to settle (DHCP, captive checks) before
  /// reading it.
  static const linkSettleDelay = Duration(milliseconds: 1500);

  /// How long the OS must keep saying "no internet" before the screen does.
  /// Every network starts out unconfirmed for a second or two after joining.
  @visibleForTesting
  static Duration unreachableAfter = const Duration(seconds: 6);

  /// How far back the "while the app was closed" line looks.
  static const backgroundWindow = Duration(hours: 24);

  final List<StreamSubscription<Object?>> _subscriptions = [];
  StreamSubscription<LinkState>? _linkSub;
  Timer? _signalTimer;
  Timer? _scanTimer;
  Timer? _linkDebounce;
  Timer? _unreachableCheck;
  DateTime? _unvalidatedSince;
  bool _active = false;

  /// The link the screen was last built from, or the newest one reported.
  LinkState? _lastLink;

  Future<void>? _loading;
  bool _reloadQueued = false;

  /// The scan the score history was last written for — one entry per scan,
  /// not per reload.
  DateTime? _lastScoredScanAt;

  DashboardCubit(
    this._networkInfo,
    this._scanStore,
    this._securityAnalyzer,
    this._contextResolver,
    this._scoreStore,
    this._ratingEngine,
    this._signalService,
    this._securityRepository,
    this._speedRepository,
    this._diagnoseUseCase,
    this._healthScoreUseCase,
    this._liveScan,
    this._connectivity,
    this._links,
    this._probeImporter,
    this._findingsImporter,
    this._watchLog,
    this._settings,
    this._latestCheck,
  ) : super(const DashboardInitial()) {
    _subscriptions
      ..add(_scanStore.snapshots.listen((_) => load()))
      // The plan is a diagnosis input: changing it can change the verdict.
      ..add(
        _settings.changes
            .map((s) => s.planDownloadMbps)
            .distinct()
            .listen((_) => load()),
      )
      ..add(_probeImporter.imported.listen((_) => load()))
      ..add(_findingsImporter.imported.listen((_) => load()))
      // A check just finished, here or on another screen.
      ..add(_latestCheck.changes.listen((_) => load()));
  }

  /// Starts the live loops while the Status screen is on screen and the
  /// app in the foreground; stops them otherwise.
  void setActive(bool active) {
    if (active == _active || isClosed) return;
    _active = active;
    if (active) {
      _linkSub = _connectivity.changes.listen(_onLinkChanged);
      _signalTimer = Timer.periodic(signalPollInterval, (_) => pollSignal());
      _scanTimer = Timer.periodic(scanInterval, (_) => _refreshScan());
      unawaited(_refreshScan());
    } else {
      _stopLiveLoops();
    }
  }

  bool get isActive => _active;

  void _stopLiveLoops() {
    _linkSub?.cancel();
    _linkSub = null;
    _signalTimer?.cancel();
    _signalTimer = null;
    _scanTimer?.cancel();
    _scanTimer = null;
    _linkDebounce?.cancel();
    _linkDebounce = null;
    _unreachableCheck?.cancel();
    _unreachableCheck = null;
  }

  /// "Check again": a scan now (Android's throttle permitting) and a full
  /// re-read.
  Future<void> recheck() async {
    await _liveScan.refresh(force: true);
    if (isClosed) return;
    await load();
  }

  Future<void> _refreshScan({bool force = false}) async {
    final outcome = await _liveScan.refresh(force: force);
    if (isClosed) return;
    // A fresh scan reloads through the snapshot stream; otherwise re-read
    // so the signal, link and mobile state are current anyway.
    if (outcome != LiveScanOutcome.fresh) await load();
  }

  void _onLinkChanged(LinkState link) {
    // Compared with what the screen shows, not with the previous event: the
    // watcher is the channel's first listener, so the first event that
    // reaches this cubit is already a change.
    if (link == _lastLink) return;
    // Same network, only confirmed or lost by Android: the check still holds.
    if (link.transport != _lastLink?.transport) _latestCheck.clear();
    _lastLink = link;
    _linkDebounce?.cancel();
    _linkDebounce = Timer(linkSettleDelay, () {
      if (!isClosed) unawaited(_refreshScan(force: true));
    });
  }

  /// Whether the Wi-Fi (or cable) the phone is on has been without internet
  /// for [unreachableAfter], going by the OS' own check — nothing is sent.
  bool _internetUnreachable(LinkState? link) {
    final fixedLine =
        link?.transport == LinkTransport.wifi ||
        link?.transport == LinkTransport.ethernet;
    if (!fixedLine || link!.validated) {
      _unvalidatedSince = null;
      return false;
    }
    final since = _unvalidatedSince ??= DateTime.now();
    final left = unreachableAfter - DateTime.now().difference(since);
    if (left <= Duration.zero) return true;
    if (_active) {
      _unreachableCheck?.cancel();
      _unreachableCheck = Timer(left, () {
        if (!isClosed) unawaited(load());
      });
    }
    return false;
  }

  /// Reads the Wi-Fi link's signal and updates only that. When the reading
  /// crosses into another band (strong / fair / weak) the verdict may
  /// change too, so a full reload follows.
  @visibleForTesting
  Future<void> pollSignal() async {
    final current = state;
    if (current is! DashboardSuccess || !current.isConnected) return;
    if (_loading != null) return;

    final signal = await _signalService.getLinkSignal().catchError(
      (Object _) => null,
    );
    if (isClosed) return;
    final latest = state;
    if (latest is! DashboardSuccess || !latest.isConnected) return;
    if (signal == null) {
      // The radio stopped answering: the link is probably gone.
      if (latest.signalAt != null) unawaited(load());
      return;
    }

    final history = List<int>.from(latest.rssiHistory)..add(signal.rssi);
    if (history.length > 20) history.removeRange(0, history.length - 20);
    emit(
      latest.withLiveSignal(
        rssi: signal.rssi,
        qualityPct: _qualityOf(signal.rssi),
        rssiHistory: history,
        at: signal.timestamp,
      ),
    );

    final before = latest.connectedRssi;
    if (before != null && _band(before) != _band(signal.rssi)) {
      unawaited(load());
    }
  }

  static int _band(int rssi) =>
      rssi >= StatusSummaryBuilder.strongRssi
          ? 2
          : rssi >= StatusSummaryBuilder.fairRssi
          ? 1
          : 0;

  static int _qualityOf(int rssi) =>
      (((rssi + 100) / 70) * 100).round().clamp(0, 100);

  /// A load that starts after this call, even when an older one is running —
  /// for a caller that just changed what a load reads.
  Future<void> reload() async {
    await _loading;
    if (!isClosed) await load();
  }

  /// Re-reads everything. Calls made while a load runs share it and queue
  /// one more pass, so bursts of triggers cost at most two loads.
  Future<void> load() {
    final running = _loading;
    if (running != null) {
      _reloadQueued = true;
      return running;
    }
    final run = _load();
    _loading = run;
    return run.whenComplete(() {
      _loading = null;
      if (_reloadQueued && !isClosed) {
        _reloadQueued = false;
        unawaited(load());
      }
    });
  }

  Future<void> _load() async {
    if (state is DashboardInitial) {
      emit(const DashboardLoading());
    }

    try {
      final results = await Future.wait([
        _networkInfo.getWifiName(),
        _networkInfo.getWifiIP(),
        _networkInfo.getWifiGatewayIP(),
        _networkInfo.getWifiBSSID(),
      ]);

      final ip = _cleanAddress(results[1]);
      final gateway = _cleanAddress(results[2]);
      final liveBssid = _cleanBssid(results[3]);
      // Android hides the SSID without location permission (or with location
      // services off); an IP/gateway/BSSID still proves we're on a network,
      // so connectivity must never be inferred from the SSID alone.
      //
      // And not from the IP either: on Android 12+ network_info_plus reports
      // the *active* network's address as the "Wi-Fi IP", which over mobile
      // data is the operator's. When Android says which link carries the
      // traffic, that decides; the heuristic only fills in when it cannot.
      final link = await _connectivity.current().catchError((Object _) => null);
      if (link != null) _lastLink = link;
      final isConnected = switch (link?.transport) {
        LinkTransport.wifi || LinkTransport.ethernet => true,
        LinkTransport.cellular || LinkTransport.none => false,
        _ =>
          _cleanSsid(results[0]) != null ||
              ip != null ||
              gateway != null ||
              liveBssid != null,
      };
      var needsLocationForSsid = false;
      if (isConnected && _cleanSsid(results[0]) == null) {
        try {
          needsLocationForSsid = !await Permission.location.status.isGranted;
        } catch (_) {
          // Platform kanalı yoksa (test ortamı) ipucu gösterilmez.
        }
      }

      final latestSnapshot = _scanStore.latest;
      final networks =
          latestSnapshot?.networks.map((n) => n.toWifiNetwork()).toList() ??
          const <WifiNetwork>[];

      // Speed test (Needed early for Health Score). Only a result measured
      // on the connection in use now: a mobile-data test must never judge
      // the Wi-Fi, nor a home test the mobile line.
      final speedResults = await _speedRepository.getRecent(limit: 50);
      final lastSpeed = latestOnCurrentLink(
        speedResults,
        onWifi: isConnected,
        bssid: liveBssid,
        ssid: _cleanSsid(results[0]),
      );

      // The link's signal straight from the radio — newer than any scan.
      final signal =
          isConnected
              ? await _signalService.getLinkSignal().catchError(
                (Object _) => null,
              )
              : null;

      // Security assessment: the network the phone is on, and no other. A
      // neighbour's open access point says nothing about how safe the user is.
      final ssidForCtx = _cleanSsid(results[0]) ?? '';

      WifiNetwork? connectedNet;
      SecurityAssessment? connectedAssessment;
      var connectedCtx =
          (state is DashboardSuccess)
              ? (state as DashboardSuccess).connectedContext
              : null;

      // The access point in use, by address; the name only when Android
      // hides the address. Another network may carry the same name.
      var connectedIndex = -1;
      if (isConnected) {
        connectedIndex = networks.indexWhere(
          (n) => n.bssid.toLowerCase() == liveBssid?.toLowerCase(),
        );
        if (connectedIndex < 0 && ssidForCtx.isNotEmpty) {
          connectedIndex = networks.indexWhere((n) => n.ssid == ssidForCtx);
        }
      }

      if (connectedIndex >= 0) {
        connectedNet = networks[connectedIndex];
        connectedCtx = await _contextResolver.resolve(connectedNet);
        final trusted = (await _securityRepository.getTrustedNetworkProfiles())
            .getOrElse(() => const []);
        connectedAssessment = _securityAnalyzer.assess(
          connectedNet,
          localBaseline: networks,
          context: connectedCtx,
          trustedProfile:
              trusted
                  .where(
                    (p) =>
                        p.bssid.toLowerCase() ==
                        connectedNet!.bssid.toLowerCase(),
                  )
                  .firstOrNull,
          trustedBssids: {for (final p in trusted) p.bssid},
        );
      }

      // Snapshot diff
      int newNetworkCount = 0;
      final allSnapshots = _scanStore.all;
      if (allSnapshots.length >= 2) {
        final prev = allSnapshots[allSnapshots.length - 2];
        final prevBssids = prev.networks.map((n) => n.bssid).toSet();
        final latestBssids =
            latestSnapshot!.networks.map((n) => n.bssid).toSet();
        newNetworkCount = latestBssids.difference(prevBssids).length;
      }

      // Score history: one entry per scan, not one per reload of it.
      final scannedAt = latestSnapshot?.timestamp;
      if (connectedAssessment != null && scannedAt != _lastScoredScanAt) {
        _lastScoredScanAt = scannedAt;
        await _scoreStore.saveScore(connectedAssessment.score);
      }
      final recentScores = await _scoreStore.getRecentScores();
      final scoreHistory = recentScores.map((e) => e.score).toList();

      // Channel ratings
      final List<ChannelRating> ratings =
          networks.isNotEmpty
              ? _ratingEngine.calculateRatings(networks)
              : <ChannelRating>[];
      var bestCh =
          (state is DashboardSuccess)
              ? (state as DashboardSuccess).bestChannel
              : null;
      int? currentCh;

      if (connectedNet != null) {
        currentCh = connectedNet.channel;
        bestCh = ChannelRatingEngine.clearlyBetter(
          _ratingEngine.calculateRatings(
            ChannelRatingEngine.neighboursOf(
              networks,
              bssid: connectedNet.bssid,
              ssid: connectedNet.ssid,
            ),
          ),
          connectedNet,
        );
      }

      // The diagnosis judges the signal the radio reports now, not the one
      // the last scan happened to catch.
      if (connectedNet != null && signal != null) {
        connectedNet = connectedNet.copyWith(signalStrength: signal.rssi);
      }

      final qualityPct = signal == null ? null : _qualityOf(signal.rssi);

      final rssiHistory =
          (state is DashboardSuccess)
              ? List<int>.from((state as DashboardSuccess).rssiHistory)
              : <int>[];
      if (signal != null) {
        rssiHistory.add(signal.rssi);
        if (rssiHistory.length > 20) {
          rssiHistory.removeRange(0, rssiHistory.length - 20);
        }
      }

      // Security events
      final eventsResult = await _securityRepository.getSecurityEvents();
      final List<SecurityEvent> events = eventsResult.fold(
        (_) => <SecurityEvent>[],
        (list) => list,
      );
      final unreadCount = events.where((e) => !e.isRead).length;

      // Off Wi-Fi the phone may still be online over mobile data; that is
      // the network the Status screen should talk about then.
      CellularStatus? mobile;
      if (!isConnected) {
        mobile = await _links.cellular().catchError(
          (Object _) => CellularStatus.unavailable,
        );
      }

      final backgroundFindings = _recentFindings();

      // Passive diagnosis — feeds both the screen's "one action" and the
      // Network Health Score. Runs on whatever inputs exist; DiagnoseUseCase
      // degrades gracefully when probes are missing. What only a full check
      // measures (router ping, DNS) comes from the last one, while it holds.
      final check = isConnected ? _latestCheck.inputsFor(liveBssid) : null;
      final diagnosis = _diagnoseUseCase(
        DiagnosisInputs(
          connectedNetwork: connectedNet,
          visibleNetworks: networks,
          // The Wi-Fi diagnosis reads only a Wi-Fi result, and holds it
          // against the home plan only when it was measured on the home line.
          speedTest: isConnected ? lastSpeed : null,
          gatewayPingMs: check?.gatewayPingMs,
          dnsBenchmark: check?.dnsBenchmark,
          systemDns: check?.systemDns,
          context: connectedCtx ?? NetworkContextType.unknown,
          planMbps:
              lastSpeed != null &&
                      lastSpeed.measuredOn.countsForPlan(
                        contextOverride: connectedCtx,
                      )
                  ? _settings.value.planDownloadMbps
                  : null,
          linkSpeedMbps: signal?.linkSpeedMbps,
          internetUnreachable:
              _internetUnreachable(link) ||
              (check?.internetUnreachable ?? false),
        ),
      );

      NetworkHealthScore? healthScore;
      if (connectedAssessment != null) {
        healthScore = _healthScoreUseCase(
          securityAssessment: connectedAssessment,
          diagnosisResult: diagnosis,
        );
      }

      if (isClosed) return;
      emit(
        DashboardSuccess(
          ssid: _cleanSsid(results[0]) ?? '—',
          ip: ip ?? '—',
          gateway: gateway ?? '—',
          isConnected: isConnected,
          needsLocationForSsid: needsLocationForSsid,
          networkCount: latestSnapshot?.networks.length ?? 0,
          securityScore: connectedAssessment?.score,
          signalQualityPct: qualityPct,
          threatCount: unreadCount,
          newNetworkCount: newNetworkCount,
          bestChannel: bestCh,
          currentChannel: currentCh,
          channelRatings: ratings,
          connectedAssessment: connectedAssessment,
          connectedRssi: signal?.rssi ?? connectedNet?.signalStrength,
          connectedContext: connectedCtx,
          connectedBssid: connectedNet?.bssid ?? liveBssid,
          scoreHistory: scoreHistory,
          rssiHistory: rssiHistory,
          recentEvents: events.take(20).toList(),
          recentSnapshots: allSnapshots.reversed.take(6).toList(),
          lastSpeedTest: lastSpeed,
          networkHealthScore: healthScore,
          diagnosis: diagnosis,
          scannedAt: scannedAt,
          signalAt: signal?.timestamp,
          mobile: mobile,
          backgroundFindings: backgroundFindings,
          linkSpeedMbps: signal?.linkSpeedMbps,
          frequency: signal?.frequency ?? connectedNet?.frequency,
          gatewayPingMs: check?.gatewayPingMs,
          dnsLatencyMs:
              check?.systemDns?.latencyMs ?? check?.dnsBenchmark?.latencyMs,
        ),
      );
    } catch (e) {
      if (isClosed) return;
      emit(DashboardFailure(ServerFailure(e.toString())));
    }
  }

  List<BackgroundFinding> _recentFindings() {
    try {
      return _watchLog.since(DateTime.now().subtract(backgroundWindow));
    } catch (_) {
      return const [];
    }
  }

  String? _cleanSsid(String? raw) {
    final ssid = raw?.replaceAll('"', '');
    if (ssid == null || ssid.isEmpty || ssid == '<unknown ssid>') return null;
    return ssid;
  }

  String? _cleanAddress(String? raw) {
    if (raw == null || raw.isEmpty || raw == '0.0.0.0') return null;
    return raw;
  }

  String? _cleanBssid(String? raw) {
    // Android reports a placeholder MAC when location permission is missing.
    if (raw == null ||
        raw.isEmpty ||
        raw == '02:00:00:00:00:00' ||
        raw == '00:00:00:00:00:00') {
      return null;
    }
    return raw;
  }

  @override
  Future<void> close() {
    _stopLiveLoops();
    for (final sub in _subscriptions) {
      sub.cancel();
    }
    return super.close();
  }
}
