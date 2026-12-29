import 'dart:async';
import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/l10n/locale_cubit.dart';
import '../../../../core/logging/app_logger.dart';
import '../../../diagnostics/domain/services/latest_check.dart';
import '../../data/datasources/ping_stabilizer_settings_store.dart';
import '../../domain/entities/dns_candidate.dart';
import '../../domain/entities/jitter_sample.dart';
import '../../domain/entities/live_stats.dart';
import '../../domain/entities/stabilization_session.dart';
import '../../domain/entities/stabilizer_preflight.dart';
import '../../domain/entities/stabilizer_recommendation.dart';
import '../../domain/services/dns_verdict.dart';
import '../../domain/repositories/ping_stabilizer_repository.dart';
import '../../domain/usecases/apply_dns_usecase.dart';
import '../../domain/usecases/baseline_ping_usecase.dart';
import '../../domain/usecases/benchmark_dns_usecase.dart';
import '../../domain/usecases/observe_live_stats_usecase.dart';
import '../../domain/usecases/start_stabilization_usecase.dart';
import '../../domain/usecases/stop_stabilization_usecase.dart';
import 'ping_stabilizer_state.dart';
import 'stabilizer_start_check.dart';

/// Singleton: the tunnel itself is process-global (one VpnService at a time)
/// so the cubit's state must be too. Multiple BlocProviders (dashboard tile +
/// dedicated page) share this single instance via `BlocProvider.value`.
@lazySingleton
class PingStabilizerCubit extends Cubit<PingStabilizerState> {
  final StartStabilizationUseCase _start;
  final StopStabilizationUseCase _stop;
  final ObserveLiveStatsUseCase _observe;
  final BenchmarkDnsUseCase _benchmarkDns;
  final ApplyDnsUseCase _applyDns;
  final BaselinePingUseCase _baseline;
  final PingStabilizerRepository _repository;
  final PingStabilizerSettingsStore _settings;
  final LatestCheck _latestCheck;

  StreamSubscription? _statsSub;
  StreamSubscription? _stoppedSub;
  bool _bootstrapped = false;

  /// Cards the user dismissed. An alert card stays dismissed until its
  /// episode ends (a new episode shows it again); the DNS suggestion stays
  /// dismissed for the session.
  final Set<RecommendationType> _dismissed = {};

  /// Watchdog: native tarafın çöktüğünü `tunnelStopped` event'i bize ulaşmadan
  /// fark edebilmek için, sample stream'inin sessiz kaldığı süreyi izleriz.
  /// Sample'lar normalde ~1 Hz akar; [_silenceThreshold] üst sınırı aşıldığında
  /// native tünelin öldüğünü varsayıp [_onNativeStopped] çalıştırırız.
  Timer? _healthCheckTimer;
  DateTime _lastSampleTime = DateTime.now();
  static const Duration _healthCheckInterval = Duration(seconds: 30);
  static const Duration _silenceThreshold = Duration(seconds: 35);

  PingStabilizerCubit(
    this._start,
    this._stop,
    this._observe,
    this._benchmarkDns,
    this._applyDns,
    this._baseline,
    this._repository,
    this._settings,
    this._latestCheck,
  ) : super(
        PingStabilizerState.initial().copyWith(
          autoSwitchDns: _settings.autoSwitchDns,
          jitterThresholdMs: _settings.jitterThresholdMs,
        ),
      ) {
    // Always-on listener for native-driven teardown (notification "Stop"
    // action, system VPN revoke). The stream is broadcast and replays no
    // events, so this is safe to wire up immediately.
    _stoppedSub = _repository.observeTunnelStopped().listen(_onNativeStopped);
  }

  /// The tunnel going up or down changes which resolver the phone asks, so
  /// what the last check measured about DNS no longer describes it.
  @override
  void onChange(Change<PingStabilizerState> change) {
    super.onChange(change);
    bool on(PingStabilizerState s) => s.status == StabilizerStatus.active;
    if (on(change.currentState) != on(change.nextState)) {
      _latestCheck.dnsChanged();
    }
  }

  void _onNativeStopped([StabilizerStopReason? reason]) {
    if (isClosed) return;
    _healthCheckTimer?.cancel();
    _healthCheckTimer = null;
    _statsSub?.cancel();
    _statsSub = null;
    _dismissed.clear();
    final explain = reason != null && reason != StabilizerStopReason.user;
    emit(
      state.copyWith(
        status: StabilizerStatus.idle,
        stats: LiveStats.empty(),
        recommendations: const [],
        clearSession: true,
        stopReason: explain ? reason : null,
        clearStopReason: !explain,
      ),
    );
  }

  /// Idempotent. Called from every UI surface that mounts a
  /// PingStabilizerCubit consumer; subsequent calls are no-ops because the
  /// cubit is a singleton and the bootstrap pings should only run once.
  Future<void> bootstrap() async {
    if (_bootstrapped || isClosed) return;
    _bootstrapped = true;

    emit(state.copyWith(dnsCandidates: DnsCandidate.defaults));

    // A tunnel the user never stopped is gone (process killed, reboot):
    // say so instead of silently showing "off".
    final diedQuietly = await _repository.consumeUnexpectedStop();
    if (isClosed) return;
    if (diedQuietly) emit(state.copyWith(unexpectedStop: true));

    // The tunnel is a foreground service and can outlive the isolate that
    // started it (app swiped from recents). Without this the screen said
    // "off" over a running tunnel and never showed its live samples.
    if (await _repository.isTunnelRunning()) {
      if (isClosed) return;
      _attachToTunnel(
        StabilizationSession(
          id: 'reattached-${DateTime.now().millisecondsSinceEpoch}',
          startedAt: DateTime.now(),
        ),
      );
      // A baseline measured through the running tunnel would not be a
      // "before" figure; skip it and only refresh the DNS ranking.
    } else {
      await _measureBaseline();
    }
    if (isClosed) return;

    await _measureDns();
  }

  /// A play session sets the tunnel aside and brings it back natively;
  /// this picks it up again.
  Future<void> reattachIfRunning() async {
    if (isClosed || state.status == StabilizerStatus.active) return;
    if (!await _repository.isTunnelRunning() || isClosed) return;
    _attachToTunnel(
      StabilizationSession(
        id: 'reattached-${DateTime.now().millisecondsSinceEpoch}',
        startedAt: DateTime.now(),
      ),
    );
  }

  /// Measures the public candidates and, as the reference, the network's
  /// own resolver; ranks them and derives the [DnsVerdict].
  Future<void> _measureDns() async {
    if (isClosed) return;
    emit(state.copyWith(benchmarking: true));
    final systemIps = await _repository.systemDnsServers();
    if (isClosed) return;
    final system =
        systemIps.isEmpty
            ? null
            : DnsCandidate(ip: systemIps.first, label: systemIps.first);
    final benched = await _benchmarkDns(
      candidates: [...DnsCandidate.defaults, if (system != null) system],
    );
    if (isClosed) return;
    benched.fold((_) => emit(state.copyWith(benchmarking: false)), (list) {
      final measuredSystem =
          system == null
              ? null
              : list.where((c) => c.ip == system.ip).firstOrNull;
      final public = list.where((c) => c.ip != system?.ip).toList();
      final ranked = BenchmarkDnsUseCase.rank(public);
      // A re-attached tunnel already forwards to some resolver; samples
      // report which, so don't overwrite it with a guess.
      final keepActive =
          state.status == StabilizerStatus.active && state.activeDns != null;
      emit(
        state.copyWith(
          dnsCandidates: ranked,
          systemDns: measuredSystem,
          dnsVerdict: DnsVerdict.evaluate(ranked, system: measuredSystem),
          benchmarking: false,
          activeDns:
              keepActive
                  ? state.activeDns
                  : (ranked.isNotEmpty && ranked.first.lastRttMs != null
                      ? ranked.first
                      : state.activeDns),
        ),
      );
    });
  }

  /// "Measure again" on the DNS card.
  Future<void> remeasureDns() async {
    if (state.benchmarking) return;
    await _measureDns();
    // The tunnel follows a new winner right away when auto mode is on.
    final best = state.dnsCandidates.firstOrNull;
    if (state.status == StabilizerStatus.active &&
        state.autoSwitchDns &&
        best?.lastRttMs != null &&
        best!.ip != state.activeDns?.ip) {
      await selectDns(best);
    }
  }

  /// Brings [PingStabilizerState.dnsVerdict] up to date and returns once it
  /// is. Measures nothing over a running tunnel, whose own DNS would be the
  /// answer.
  Future<void> refreshDnsVerdict() async {
    final known = state.dnsVerdict.kind != DnsVerdictKind.unknown;
    await bootstrap();
    if (isClosed || state.status == StabilizerStatus.active) return;
    if (state.benchmarking) {
      await stream.firstWhere((s) => !s.benchmarking);
    } else if (known || state.dnsVerdict.kind == DnsVerdictKind.unknown) {
      await _measureDns();
    }
  }

  /// Everything the user must know before the tunnel goes up. The UI shows
  /// the matching dialog; [StabilizerStartCheck.blocked] means "don't".
  Future<StabilizerStartCheck> checkBeforeStart() async {
    final pre = await _repository.preflight();
    if (pre.privateDnsName != null) {
      return StabilizerStartCheck(privateDnsName: pre.privateDnsName);
    }
    // Starting on a network where no public resolver answers would leave
    // every app without names, so the verdict must be current.
    if (state.dnsVerdict.kind == DnsVerdictKind.unknown ||
        state.dnsVerdict.blocksStart) {
      await _measureDns();
    }
    final verdict = state.dnsVerdict;
    if (verdict.blocksStart) {
      return const StabilizerStartCheck(dnsUnreachable: true);
    }
    return StabilizerStartCheck(
      otherVpnActive: pre.otherVpnActive,
      dnsWarning: verdict.warnsBeforeStart ? verdict : null,
    );
  }

  /// The VPN disclosure is shown once, then remembered.
  bool get disclosureAccepted => _settings.disclosureAccepted;

  Future<void> acceptDisclosure() => _settings.setDisclosureAccepted();

  void dismissStopNotice() {
    emit(state.copyWith(clearStopReason: true, unexpectedStop: false));
  }

  /// Pre-tunnel baseline so the user sees a "before/after" delta on start.
  Future<void> _measureBaseline() async {
    final baseline = await _baseline();
    if (isClosed) return;
    baseline.fold(
      (_) {},
      (rttMs) => emit(state.copyWith(baselineLatencyMs: rttMs)),
    );
  }

  /// Marks the tunnel active and follows its live samples, with the
  /// silence watchdog armed.
  void _attachToTunnel(StabilizationSession session) {
    emit(
      state.copyWith(
        status: StabilizerStatus.active,
        session: session,
        stats: LiveStats.empty(),
      ),
    );
    _statsSub?.cancel();
    _statsSub = _observe().listen(_onSample);

    // Watchdog: tunnelStopped event'i gelmezse sample sessizliğinden anla.
    _lastSampleTime = DateTime.now();
    _healthCheckTimer?.cancel();
    _healthCheckTimer = Timer.periodic(_healthCheckInterval, (_) {
      if (isClosed) return;
      final silent = DateTime.now().difference(_lastSampleTime);
      if (silent > _silenceThreshold) {
        AppLogger.w(
          'PingStabilizer: native sample timeout '
          '(${silent.inSeconds}s) — assuming tunnel down',
        );
        _onNativeStopped();
      }
    });
  }

  Future<void> startStabilizer() async {
    emit(
      state.copyWith(
        status: StabilizerStatus.starting,
        clearError: true,
        clearStopReason: true,
        unexpectedStop: false,
      ),
    );

    // Android 13+ requires POST_NOTIFICATIONS at runtime; without it the
    // foreground HUD won't render even though the foreground service is up.
    // We ask once on first start; user can deny — VPN still works, just
    // without the in-shade ping HUD.
    if (Platform.isAndroid) {
      var status = await Permission.notification.status;
      if (status.isDenied) {
        status = await Permission.notification.request();
      }
      if (isClosed) return;
      // Granted normally; denied → user can still run the tunnel but won't
      // see the live HUD. permanentlyDenied → must use system settings.
      // MIUI sometimes reports `granted` while sub-toggles (lock-screen,
      // floating, banner) are off — we surface a banner regardless when
      // the user reports they cannot see the HUD.
      emit(state.copyWith(notificationsBlocked: !status.isGranted));
    }

    final result = await _start();
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: StabilizerStatus.failure,
          errorMessage: failure.message,
          errorKey: failure.messageKey ?? 'failureStabilizerStart',
        ),
      ),
      (session) {
        _attachToTunnel(session);

        // Push the resolved active DNS down to the native tunnel so its
        // interceptor uses the fastest one immediately.
        final dns = state.activeDns;
        if (dns != null) {
          unawaited(_applyDns(dns));
        }

        // Arm the native alert engine: thresholds, candidate resolvers and
        // localized notification strings. From here on the native service
        // evaluates jitter/loss/DNS rules and posts alerts itself, so they
        // keep working after this isolate is killed.
        unawaited(_pushNativeConfig());
      },
    );
  }

  /// Ships current settings + localized notification templates to the
  /// native alert engine. `{jitter}`, `{threshold}`, `{dns}`, `{delta}` and
  /// `{loss}` placeholders are substituted natively at fire time.
  Future<void> _pushNativeConfig() async {
    Map<String, String> strings;
    try {
      final l10n = lookupAppLocalizations(getIt<LocaleCubit>().state);
      strings = {
        'jitterTitle': l10n.stabilizerJitterSpikeTitle,
        'jitterBody': l10n.stabilizerNativeJitterBody(
          '{jitter}',
          '{threshold}',
        ),
        'dnsTitle': l10n.stabilizerFasterDnsTitle,
        'dnsBody': l10n.stabilizerFasterDnsBody('{dns}'),
        'dnsSwitchedTitle': l10n.stabilizerDnsSwitchedTitle,
        'dnsSwitchedBody': l10n.stabilizerDnsSwitchedBody('{dns}', '{delta}'),
        'lossTitle': l10n.stabilizerPacketLossTitle,
        'lossBody': l10n.stabilizerPacketLossBody('{loss}'),
        'latencyTitle': l10n.stabilizerLatencyRiseTitle,
        'latencyBody': l10n.stabilizerLatencyRiseBody(
          '{latency}',
          '{baseline}',
        ),
        'stoppedTitle': l10n.stabilizerStoppedTitle,
        'stoppedPrivateDnsBody': l10n.stabilizerStoppedPrivateDnsBody,
        'stoppedRevokedBody': l10n.stabilizerStoppedRevokedBody,
        'hudOffline': l10n.stabilizerHudOffline,
        'hudNoResponse': l10n.stabilizerHudNoResponse,
        'alertChannelName': l10n.stabilizerAlertChannelName,
        'alertChannelDesc': l10n.stabilizerAlertChannelDesc,
        'hudChannelName': l10n.pingStabilizerTitle,
        'hudChannelDesc': l10n.stabilizerHudChannelDesc,
        'hudMeasuring': l10n.stabilizerHudMeasuring,
        'hudBody': l10n.stabilizerHudBody('{dns}'),
        'actionStop': l10n.stabilizerActionStop,
      };
    } catch (_) {
      // DI/locale unavailable (unit tests, early boot edge). The native
      // engine has built-in English fallbacks for every key.
      strings = const {};
    }
    try {
      await _repository.pushNativeConfig(
        jitterThresholdMs: state.jitterThresholdMs,
        autoSwitchDns: state.autoSwitchDns,
        candidates:
            state.dnsCandidates.isNotEmpty
                ? state.dnsCandidates
                : DnsCandidate.defaults,
        notificationStrings: strings,
      );
    } catch (e) {
      AppLogger.d('PingStabilizer: native config push failed: $e');
    }
  }

  Future<void> stopStabilizer() async {
    emit(state.copyWith(status: StabilizerStatus.stopping));
    _healthCheckTimer?.cancel();
    _healthCheckTimer = null;
    await _statsSub?.cancel();
    _statsSub = null;
    await _stop();
    _dismissed.clear();
    emit(
      state.copyWith(
        status: StabilizerStatus.idle,
        stats: LiveStats.empty(),
        recommendations: const [],
        clearSession: true,
        clearStopReason: true,
      ),
    );
  }

  /// Opens the OS notification settings page for this app. On MIUI this is
  /// the right entry point because Xiaomi exposes per-toggle controls
  /// (lock screen, floating, banner) that the standard runtime permission
  /// prompt does not surface.
  Future<void> openNotificationSettings() async {
    await openAppSettings();
  }

  Future<void> selectDns(DnsCandidate candidate) async {
    emit(state.copyWith(activeDns: candidate));
    await _applyDns(candidate);
  }

  void setAutoSwitchDns(bool enabled) {
    emit(state.copyWith(autoSwitchDns: enabled));
    unawaited(_settings.setAutoSwitchDns(enabled));
    unawaited(_pushNativeConfig());
  }

  void setJitterThreshold(double ms) {
    emit(state.copyWith(jitterThresholdMs: ms));
    unawaited(_settings.setJitterThresholdMs(ms));
    unawaited(_pushNativeConfig());
  }

  void dismissRecommendation(StabilizerRecommendation rec) {
    _dismissed.add(rec.type);
    final next =
        state.recommendations.where((r) => r.type != rec.type).toList();
    emit(state.copyWith(recommendations: next));
  }

  Future<void> acceptRecommendation(StabilizerRecommendation rec) async {
    switch (rec.type) {
      case RecommendationType.switchDns:
        final ip = rec.payload['ip'] as String?;
        if (ip == null) break;
        final candidate = state.dnsCandidates.firstWhere(
          (c) => c.ip == ip,
          orElse: () => DnsCandidate(ip: ip, label: ip),
        );
        await selectDns(candidate);
      case RecommendationType.jitterSpike:
      case RecommendationType.packetLoss:
      case RecommendationType.latencyRise:
        // Informational: the path causing it is outside this device's
        // control, so "applying" only acknowledges the card.
        break;
    }
    dismissRecommendation(rec);
  }

  void _onSample(JitterSample sample) {
    _lastSampleTime = DateTime.now();

    // Mirror DNS switches made by the native alert engine (auto-switch runs
    // natively so it survives process death; the UI just follows along).
    var activeDns = state.activeDns;
    final nativeIp = sample.activeDnsIp;
    if (nativeIp != null && nativeIp.isNotEmpty && nativeIp != activeDns?.ip) {
      activeDns = state.dnsCandidates.firstWhere(
        (c) => c.ip == nativeIp,
        orElse: () => DnsCandidate(ip: nativeIp, label: nativeIp),
      );
    }

    final updated = state.stats.add(sample, activeDns: activeDns);
    // System notifications for these recommendations are posted by the
    // native StabilizerAlertEngine (it outlives this isolate); here we only
    // maintain the in-app recommendation cards.
    final recs = _evaluateRecommendations(updated);
    emit(
      state.copyWith(
        stats: updated,
        recommendations: recs,
        activeDns: activeDns,
      ),
    );
  }

  /// In-app cards. Jitter, loss and latency follow the native engine's
  /// episodes (the same verdict as its notifications, cleared when it
  /// clears); the DNS suggestion comes from the in-app measurement and only
  /// shows when auto mode is off.
  List<StabilizerRecommendation> _evaluateRecommendations(LiveStats s) {
    final l10n = lookupAppLocalizations(getIt<LocaleCubit>().state);
    final active = s.activeAlerts;
    // A dismissed alert card returns only with a new episode.
    _dismissed.removeWhere(
      (t) => switch (t) {
        RecommendationType.jitterSpike =>
          !active.contains(StabilizerAlertKind.jitter),
        RecommendationType.packetLoss =>
          !active.contains(StabilizerAlertKind.loss),
        RecommendationType.latencyRise =>
          !active.contains(StabilizerAlertKind.latency),
        RecommendationType.switchDns => false,
      },
    );
    final recs = <StabilizerRecommendation>[];

    if (active.contains(StabilizerAlertKind.latency)) {
      final base = s.baselineMs;
      recs.add(
        StabilizerRecommendation(
          type: RecommendationType.latencyRise,
          severity: RecommendationSeverity.warning,
          message: l10n.stabilizerLatencyRiseBody(
            s.ewmaLatencyMs.toStringAsFixed(0),
            base?.toStringAsFixed(0) ?? '—',
          ),
        ),
      );
    }

    if (active.contains(StabilizerAlertKind.jitter)) {
      recs.add(
        StabilizerRecommendation(
          type: RecommendationType.jitterSpike,
          severity: RecommendationSeverity.warning,
          message: l10n.stabilizerNativeJitterBody(
            s.jitterMs.toStringAsFixed(0),
            state.jitterThresholdMs.toStringAsFixed(0),
          ),
        ),
      );
    }

    if (active.contains(StabilizerAlertKind.loss)) {
      recs.add(
        StabilizerRecommendation(
          type: RecommendationType.packetLoss,
          severity: RecommendationSeverity.warning,
          message: l10n.stabilizerPacketLossBody(s.lossPct.toStringAsFixed(0)),
        ),
      );
    }

    final activeDns = s.activeDns;
    final ranked = BenchmarkDnsUseCase.rank(state.dnsCandidates);
    if (!state.autoSwitchDns && activeDns != null && ranked.isNotEmpty) {
      final best = ranked.first;
      final activeRtt =
          ranked.where((c) => c.ip == activeDns.ip).firstOrNull?.lastRttMs ??
          double.infinity;
      final bestRtt = best.lastRttMs ?? double.infinity;
      if (best.ip != activeDns.ip &&
          bestRtt * 1.5 < activeRtt &&
          activeRtt - bestRtt >= 15) {
        recs.add(
          StabilizerRecommendation(
            type: RecommendationType.switchDns,
            severity: RecommendationSeverity.info,
            message: l10n.stabilizerFasterDnsBody(best.label),
            payload: {'ip': best.ip},
          ),
        );
      }
    }
    return recs.where((r) => !_dismissed.contains(r.type)).toList();
  }

  @override
  Future<void> close() async {
    _healthCheckTimer?.cancel();
    await _statsSub?.cancel();
    await _stoppedSub?.cancel();
    return super.close();
  }
}
