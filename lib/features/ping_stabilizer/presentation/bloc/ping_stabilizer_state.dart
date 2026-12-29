import 'package:equatable/equatable.dart';

import '../../domain/entities/dns_candidate.dart';
import '../../domain/entities/live_stats.dart';
import '../../domain/entities/stabilization_session.dart';
import '../../domain/entities/stabilizer_preflight.dart';
import '../../domain/entities/stabilizer_recommendation.dart';
import '../../domain/services/dns_verdict.dart';

enum StabilizerStatus {
  idle,
  requestingPermission,
  starting,
  active,
  stopping,
  failure,
}

class PingStabilizerState extends Equatable {
  final StabilizerStatus status;
  final StabilizationSession? session;
  final LiveStats stats;
  final List<DnsCandidate> dnsCandidates;
  final DnsCandidate? activeDns;
  final List<StabilizerRecommendation> recommendations;
  final bool autoSwitchDns;
  final double jitterThresholdMs;
  final int? baselineLatencyMs;

  /// Technical detail of the last start failure, for logs only.
  final String? errorMessage;

  /// Localization key of the last start failure; render it with
  /// `FailureLabels.forKey`, never [errorMessage].
  final String? errorKey;
  final bool notificationsBlocked;

  /// The network's own resolver, measured like the candidates. Reference
  /// only — the tunnel cannot forward to it.
  final DnsCandidate? systemDns;

  /// Whether a public resolver can help on this network.
  final DnsVerdict dnsVerdict;
  final bool benchmarking;

  /// Why the tunnel last stopped on its own (null after a user stop).
  final StabilizerStopReason? stopReason;

  /// The tunnel was found dead without the user stopping it.
  final bool unexpectedStop;

  const PingStabilizerState({
    this.status = StabilizerStatus.idle,
    this.session,
    required this.stats,
    this.dnsCandidates = const [],
    this.activeDns,
    this.recommendations = const [],
    this.autoSwitchDns = true,
    this.jitterThresholdMs = 30,
    this.baselineLatencyMs,
    this.errorMessage,
    this.errorKey,
    this.notificationsBlocked = false,
    this.systemDns,
    this.dnsVerdict = DnsVerdict.unknown,
    this.benchmarking = false,
    this.stopReason,
    this.unexpectedStop = false,
  });

  factory PingStabilizerState.initial() =>
      PingStabilizerState(stats: LiveStats.empty());

  PingStabilizerState copyWith({
    StabilizerStatus? status,
    StabilizationSession? session,
    LiveStats? stats,
    List<DnsCandidate>? dnsCandidates,
    DnsCandidate? activeDns,
    List<StabilizerRecommendation>? recommendations,
    bool? autoSwitchDns,
    double? jitterThresholdMs,
    int? baselineLatencyMs,
    String? errorMessage,
    String? errorKey,
    bool? notificationsBlocked,
    DnsCandidate? systemDns,
    DnsVerdict? dnsVerdict,
    bool? benchmarking,
    StabilizerStopReason? stopReason,
    bool? unexpectedStop,
    bool clearError = false,
    bool clearSession = false,
    bool clearStopReason = false,
  }) {
    return PingStabilizerState(
      status: status ?? this.status,
      session: clearSession ? null : (session ?? this.session),
      stats: stats ?? this.stats,
      dnsCandidates: dnsCandidates ?? this.dnsCandidates,
      activeDns: activeDns ?? this.activeDns,
      recommendations: recommendations ?? this.recommendations,
      autoSwitchDns: autoSwitchDns ?? this.autoSwitchDns,
      jitterThresholdMs: jitterThresholdMs ?? this.jitterThresholdMs,
      baselineLatencyMs: baselineLatencyMs ?? this.baselineLatencyMs,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      errorKey: clearError ? null : (errorKey ?? this.errorKey),
      notificationsBlocked: notificationsBlocked ?? this.notificationsBlocked,
      systemDns: systemDns ?? this.systemDns,
      dnsVerdict: dnsVerdict ?? this.dnsVerdict,
      benchmarking: benchmarking ?? this.benchmarking,
      stopReason: clearStopReason ? null : (stopReason ?? this.stopReason),
      unexpectedStop: unexpectedStop ?? this.unexpectedStop,
    );
  }

  @override
  List<Object?> get props => [
    status,
    session,
    stats,
    dnsCandidates,
    activeDns,
    recommendations,
    autoSwitchDns,
    jitterThresholdMs,
    baselineLatencyMs,
    errorMessage,
    errorKey,
    notificationsBlocked,
    systemDns,
    dnsVerdict,
    benchmarking,
    stopReason,
    unexpectedStop,
  ];
}
