import 'package:equatable/equatable.dart';

import '../../../cellular/domain/entities/cellular_status.dart';
import '../../../diagnostics/domain/entities/diagnosis_evidence.dart';
import '../../../diagnostics/domain/entities/root_cause_category.dart';
import '../../../security/domain/entities/security_assessment.dart';

/// The one-word answer the Status screen gives for each question.
///
/// Words, not a 0–100 number: a score asks the reader to know where "good"
/// starts, a word does not.
enum StatusLevel { good, attention, problem, unknown }

/// A security finding serious enough to lead the Status screen when the
/// connection itself is healthy — otherwise "All good" would sit above a
/// red security tile.
enum SecurityConcern {
  /// Own network with no password.
  openNetwork,

  /// Own network on WEP / WPA(1) — easy to break.
  outdatedEncryption,

  /// A café/hotel/guest network: nothing to fix, something to know.
  publicNetwork,

  /// Another router-side finding (WPS, known vulnerable model …).
  routerRisk,
}

/// "Is my Wi-Fi signal OK?"
class SignalReading extends Equatable {
  final StatusLevel level;

  /// Connected-network RSSI in dBm, when the platform reports it.
  final int? rssi;

  /// 0–100 signal quality, the fallback when [rssi] is unknown.
  final int? qualityPct;

  const SignalReading({required this.level, this.rssi, this.qualityPct});

  @override
  List<Object?> get props => [level, rssi, qualityPct];
}

/// "Am I getting the speed I pay for?"
class SpeedReading extends Equatable {
  final StatusLevel level;
  final double? downloadMbps;

  /// The user's declared plan speed, when they have entered one.
  final double? planMbps;

  /// Last download as a share of [planMbps], 0–100+, when both are known.
  final int? deliveredPct;

  final DateTime? measuredAt;

  /// Measured over mobile data: a reading of the operator's network, never
  /// compared with the home plan.
  final bool overMobile;

  const SpeedReading({
    required this.level,
    this.downloadMbps,
    this.planMbps,
    this.deliveredPct,
    this.measuredAt,
    this.overMobile = false,
  });

  @override
  List<Object?> get props => [
    level,
    downloadMbps,
    planMbps,
    deliveredPct,
    measuredAt,
    overMobile,
  ];
}

/// "Is my network safe?" — about the network the user is on, never the
/// neighbours'.
class SecurityReading extends Equatable {
  final StatusLevel level;
  final int unreadAlerts;

  /// The connected network's assessed status, when it was assessed.
  final SecurityStatus? status;

  /// What the Status screen leads with when this reading is the headline;
  /// null when the connection's own cause leads, or nothing is wrong.
  final SecurityConcern? concern;

  const SecurityReading({
    required this.level,
    this.unreadAlerts = 0,
    this.status,
    this.concern,
  });

  @override
  List<Object?> get props => [level, unreadAlerts, status, concern];
}

/// Everything the Status screen says, decided in one place.
class StatusSummary extends Equatable {
  final bool isConnected;

  /// Overall verdict for the hero card.
  final StatusLevel overall;

  /// The single cause the hero names; [RootCauseCategory.healthy] when none.
  final RootCauseCategory cause;

  /// Evidence behind [cause], when there is a cause.
  final DiagnosisEvidence? causeEvidence;

  /// Further causes worth fixing, most severe first, at most three.
  final List<RootCauseCategory> otherIssues;

  final SignalReading signal;
  final SpeedReading speed;
  final SecurityReading security;

  /// The mobile link, when the phone is online over mobile data instead of
  /// Wi-Fi. [signal] then describes the mobile signal.
  final CellularStatus? mobile;

  /// Set when the connection is healthy but a security finding leads the
  /// hero instead of "All good".
  final SecurityConcern? securityConcern;

  /// The connection is healthy and nothing leads, yet a tile below is not
  /// good — the hero then says so instead of a flat "All good".
  final bool needsLook;

  /// Connected with no cause and no finding, but the speed was never
  /// measured on this connection: there is nothing to call good yet.
  final bool notMeasured;

  const StatusSummary({
    required this.isConnected,
    required this.overall,
    required this.cause,
    required this.signal,
    required this.speed,
    required this.security,
    this.causeEvidence,
    this.otherIssues = const [],
    this.mobile,
    this.securityConcern,
    this.needsLook = false,
    this.notMeasured = false,
  });

  bool get onMobileData => !isConnected && (mobile?.mobileDataActive ?? false);

  @override
  List<Object?> get props => [
    mobile,
    isConnected,
    overall,
    cause,
    causeEvidence,
    otherIssues,
    signal,
    speed,
    security,
    securityConcern,
    needsLook,
    notMeasured,
  ];
}
