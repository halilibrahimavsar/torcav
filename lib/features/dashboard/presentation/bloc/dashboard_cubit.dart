import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/network/connectivity_watcher.dart';
import '../../../cellular/data/services/connection_snapshot_service.dart';
import '../../../cellular/domain/entities/cellular_status.dart';
import '../../../heatmap/domain/services/connected_signal_service.dart';
import '../../../monitoring/data/datasources/background_watch_log.dart';
import '../../../monitoring/domain/entities/background_finding.dart';
import '../../../monitoring/domain/services/background_findings_importer.dart';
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

  static const signalPollInterval = Duration(seconds: 3);
  static const scanInterval = Duration(seconds: 60);

  /// Wait for a network change to settle (DHCP, captive checks) before
  /// reading it.
  static const linkSettleDelay = Duration(milliseconds: 1500);

  /// How far back the "while the app was closed" line looks.
  static const backgroundWindow = Duration(hours: 24);

  final List<StreamSubscription<Object?>> _subscriptions = [];
  StreamSubscription<LinkState>? _linkSub;
  Timer? _signalTimer;
  Timer? _scanTimer;
  Timer? _linkDebounce;
  bool _active = false;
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
  ) : super(const DashboardInitial()) {
    _subscriptions
      ..add(_scanStore.snapshots.listen((_) => load()))
      ..add(_probeImporter.imported.listen((_) => load()))
      ..add(_findingsImporter.imported.listen((_) => load()));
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
    final previous = _lastLink;
    _lastLink = link;
    if (previous == null || previous == link) return;
    _linkDebounce?.cancel();
    _linkDebounce = Timer(linkSettleDelay, () {
      if (!isClosed) unawaited(_refreshScan(force: true));
    });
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
    if (isClosed || signal == null) return;
    final latest = state;
    if (latest is! DashboardSuccess || !latest.isConnected) return;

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
      final isConnected =
          _cleanSsid(results[0]) != null ||
          ip != null ||
          gateway != null ||
          liveBssid != null;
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

      // Speed test (Needed early for Health Score)
      final speedResults = await _speedRepository.getRecent(limit: 1);
      final lastSpeed = speedResults.isEmpty ? null : speedResults.first;

      // The link's signal straight from the radio — newer than any scan.
      final signal =
          isConnected
              ? await _signalService.getLinkSignal().catchError(
                (Object _) => null,
              )
              : null;

      // Security assessment
      int secScore = 100;
      var worstAssessment =
          (state is DashboardSuccess)
              ? (state as DashboardSuccess).worstAssessment
              : null;
      final ssidForCtx = _cleanSsid(results[0]) ?? '';

      WifiNetwork? connectedNet;
      SecurityAssessment? connectedAssessment;
      var connectedCtx =
          (state is DashboardSuccess)
              ? (state as DashboardSuccess).connectedContext
              : null;

      if (networks.isNotEmpty) {
        final contexts = await Future.wait(
          networks.map((n) => _contextResolver.resolve(n)),
        );
        final assessments =
            networks.asMap().entries.map((entry) {
              return _securityAnalyzer.assess(
                entry.value,
                localBaseline: networks,
                context: contexts[entry.key],
              );
            }).toList();

        if (assessments.isNotEmpty) {
          worstAssessment = assessments.reduce(
            (a, b) => a.score < b.score ? a : b,
          );
          secScore = worstAssessment.score;

          if (ssidForCtx.isNotEmpty) {
            for (var i = 0; i < networks.length; i++) {
              if (networks[i].ssid == ssidForCtx) {
                connectedNet = networks[i];
                connectedCtx = contexts[i];
                connectedAssessment = assessments[i];
                break;
              }
            }
          }
        }
      }

      // Snapshot diff
      int newDeviceCount = 0;
      final allSnapshots = _scanStore.all;
      if (allSnapshots.length >= 2) {
        final prev = allSnapshots[allSnapshots.length - 2];
        final prevBssids = prev.networks.map((n) => n.bssid).toSet();
        final latestBssids =
            latestSnapshot!.networks.map((n) => n.bssid).toSet();
        newDeviceCount = latestBssids.difference(prevBssids).length;
      }

      // Score history: one entry per scan, not one per reload of it.
      final scannedAt = latestSnapshot?.timestamp;
      if (networks.isNotEmpty && scannedAt != _lastScoredScanAt) {
        _lastScoredScanAt = scannedAt;
        await _scoreStore.saveScore(secScore);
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

      if (networks.isNotEmpty && ssidForCtx.isNotEmpty) {
        final connected = networks.where((n) => n.ssid == ssidForCtx).toList();
        if (connected.isNotEmpty) {
          currentCh = connected.first.channel;
          final List<ChannelRating> band24 =
              ratings.where((r) => r.frequency < 4000).toList()
                ..sort((a, b) => b.rating.compareTo(a.rating));
          final List<ChannelRating> band5 =
              ratings
                  .where((r) => r.frequency >= 4000 && r.frequency < 6000)
                  .toList()
                ..sort((a, b) => b.rating.compareTo(a.rating));
          final List<ChannelRating> sameBand =
              connected.first.frequency < 4000 ? band24 : band5;

          if (sameBand.isNotEmpty &&
              sameBand.first.channel != currentCh &&
              sameBand.first.rating > 7.0) {
            bestCh = sameBand.first;
          } else {
            bestCh = null;
          }
        }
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

      // Passive diagnosis — feeds both the hero card's "one action" and the
      // Network Health Score. Runs on whatever inputs exist; DiagnoseUseCase
      // degrades gracefully when probes are missing.
      final diagnosis = _diagnoseUseCase(
        DiagnosisInputs(
          connectedNetwork: connectedNet,
          visibleNetworks: networks,
          speedTest: lastSpeed,
          gatewayPingMs: null,
          dnsBenchmark: null,
          context: connectedCtx ?? NetworkContextType.unknown,
        ),
      );

      NetworkHealthScore? healthScore;
      // Score the network the user is on; the weakest neighbour only stands
      // in when the connected one was not found in the scan.
      final scoredAssessment = connectedAssessment ?? worstAssessment;
      if (scoredAssessment != null) {
        healthScore = _healthScoreUseCase(
          securityAssessment: scoredAssessment,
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
          securityScore: secScore,
          signalQualityPct: qualityPct,
          threatCount: unreadCount,
          newDeviceCount: newDeviceCount,
          bestChannel: bestCh,
          currentChannel: currentCh,
          channelRatings: ratings,
          worstAssessment: worstAssessment,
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
