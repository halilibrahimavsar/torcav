import 'package:torcav/core/network/network_context_type.dart';

import '../../../cellular/domain/entities/cellular_status.dart';
import '../../../diagnostics/domain/entities/diagnosis_evidence.dart';
import '../../../diagnostics/domain/entities/diagnosis_result.dart';
import '../../../diagnostics/domain/entities/root_cause_category.dart';
import '../../../diagnostics/domain/usecases/thresholds.dart';
import '../../../performance/domain/entities/plan_comparison.dart';
import '../../../performance/domain/entities/speed_test_result.dart';
import '../../../security/domain/entities/security_assessment.dart';
import '../entities/status_summary.dart';

/// Turns the dashboard's raw readings into the Status screen's verdicts.
///
/// Pure: same inputs, same words. The thresholds come from the diagnosis
/// and plan-comparison rules rather than new ones, so the hero, the tiles and
/// the Speed Doctor cannot disagree about what "slow" means.
class StatusSummaryBuilder {
  const StatusSummaryBuilder();

  /// A primary cause at or above this severity is a problem, below it a
  /// warning. Weak signal crosses it at about −69 dBm — where the signal tile
  /// also turns "weak".
  static const problemSeverity = 0.7;

  /// Signal tile bands (dBm). Looser than the diagnosis' "healthy" line on
  /// purpose: −58 dBm is a strong signal to a person even if the diagnosis
  /// would still find a little headroom.
  static const strongRssi = -60;
  static const fairRssi = -70;

  StatusSummary build({
    required bool isConnected,
    DiagnosisResult? diagnosis,
    int? rssi,
    int? signalQualityPct,
    SpeedTestResult? lastSpeedTest,
    double? planMbps,
    SecurityAssessment? connectedAssessment,
    int unreadAlerts = 0,
    CellularStatus? mobile,
    NetworkContextType? context,
  }) {
    final signal = _signal(rssi, signalQualityPct);
    // The plan is the home line's; a café's Wi-Fi is not measured against it.
    final onSomeoneElsesNetwork =
        context == NetworkContextType.public ||
        context == NetworkContextType.guest;
    // Nor is a result measured anywhere but the home line (mobile data,
    // or a result saved before the link was recorded).
    final planApplies =
        !onSomeoneElsesNetwork &&
        (lastSpeedTest == null ||
            lastSpeedTest.measuredOn.countsForPlan(contextOverride: context));
    final speed = _speed(lastSpeedTest, planApplies ? planMbps : null);
    final security = _security(connectedAssessment, unreadAlerts);

    // Online over mobile data: the operator network is the one in use, so
    // the verdict is about its signal — not "no connection".
    if (!isConnected && mobile != null && mobile.mobileDataActive) {
      final mobileSignal = _cellSignal(mobile);
      return StatusSummary(
        isConnected: false,
        mobile: mobile,
        overall: mobileSignal.level,
        cause: RootCauseCategory.healthy,
        signal: mobileSignal,
        speed: speed,
        security: const SecurityReading(level: StatusLevel.unknown),
      );
    }

    if (!isConnected) {
      return StatusSummary(
        isConnected: false,
        overall: StatusLevel.problem,
        cause: RootCauseCategory.healthy,
        signal: const SignalReading(level: StatusLevel.unknown),
        speed: speed,
        security: security,
      );
    }

    final cause = diagnosis?.primaryCause ?? RootCauseCategory.healthy;
    final evidence =
        cause == RootCauseCategory.healthy
            ? null
            : _evidenceFor(diagnosis!, cause);

    // The connection's own cause leads; a security finding only takes the
    // headline when the connection is otherwise healthy.
    final concern =
        cause == RootCauseCategory.healthy
            ? _concern(connectedAssessment, context)
            : null;

    final needsLook =
        cause == RootCauseCategory.healthy &&
        concern == null &&
        [
          signal.level,
          speed.level,
          security.level,
        ].any((l) => l == StatusLevel.attention || l == StatusLevel.problem);

    // "No problem found" is only "good" once something was measured.
    final notMeasured =
        cause == RootCauseCategory.healthy &&
        concern == null &&
        speed.level == StatusLevel.unknown;

    final StatusLevel overall;
    if (cause != RootCauseCategory.healthy) {
      overall =
          (evidence?.severity ?? 0) >= problemSeverity
              ? StatusLevel.problem
              : StatusLevel.attention;
    } else if (concern != null) {
      overall =
          concern == SecurityConcern.publicNetwork
              ? StatusLevel.attention
              : security.level;
    } else if (notMeasured) {
      overall = needsLook ? StatusLevel.attention : StatusLevel.unknown;
    } else {
      overall = StatusLevel.good;
    }

    return StatusSummary(
      isConnected: true,
      overall: overall,
      cause: cause,
      causeEvidence: evidence,
      otherIssues: _otherIssues(diagnosis, cause),
      signal: signal,
      speed: speed,
      security:
          concern == null
              ? security
              : SecurityReading(
                level: security.level,
                unreadAlerts: security.unreadAlerts,
                status: security.status,
                concern: concern,
              ),
      securityConcern: concern,
      needsLook: needsLook,
      notMeasured: notMeasured,
    );
  }

  static DiagnosisEvidence? _evidenceFor(
    DiagnosisResult diagnosis,
    RootCauseCategory category,
  ) {
    for (final e in diagnosis.allEvidence) {
      if (e.category == category) return e;
    }
    return null;
  }

  static List<RootCauseCategory> _otherIssues(
    DiagnosisResult? diagnosis,
    RootCauseCategory primary,
  ) {
    if (diagnosis == null) return const [];
    final seen = <RootCauseCategory>{};
    final ranked =
        diagnosis.allEvidence
            .where(
              (e) =>
                  e.category != primary &&
                  e.category != RootCauseCategory.healthy &&
                  e.severity >= DiagnosticThresholds.primaryCauseSeverityFloor,
            )
            .toList()
          ..sort((a, b) => b.severity.compareTo(a.severity));
    return [
      for (final e in ranked)
        if (seen.add(e.category)) e.category,
    ].take(3).toList();
  }

  static SignalReading _signal(int? rssi, int? qualityPct) {
    if (rssi != null) {
      final level =
          rssi >= strongRssi
              ? StatusLevel.good
              : rssi >= fairRssi
              ? StatusLevel.attention
              : StatusLevel.problem;
      return SignalReading(level: level, rssi: rssi, qualityPct: qualityPct);
    }
    if (qualityPct != null) {
      final level =
          qualityPct >= 70
              ? StatusLevel.good
              : qualityPct >= 45
              ? StatusLevel.attention
              : StatusLevel.problem;
      return SignalReading(level: level, qualityPct: qualityPct);
    }
    return const SignalReading(level: StatusLevel.unknown);
  }

  /// Android's own 0–4 bucket: 3–4 good, 2 fair, 0–1 weak. Unknown when
  /// the radio was not read (no location permission, no SIM).
  static SignalReading _cellSignal(CellularStatus mobile) {
    final bars = mobile.level;
    final level = switch (bars) {
      null => StatusLevel.unknown,
      >= 3 => StatusLevel.good,
      2 => StatusLevel.attention,
      _ => StatusLevel.problem,
    };
    return SignalReading(level: level, rssi: mobile.dbm);
  }

  static SpeedReading _speed(SpeedTestResult? last, double? planMbps) {
    if (last == null) {
      return SpeedReading(level: StatusLevel.unknown, planMbps: planMbps);
    }
    final download = last.downloadMbps;
    if (planMbps != null && planMbps > 0) {
      final comparison = PlanComparison(
        planMbps: planMbps,
        avgDownloadMbps: download,
        bestDownloadMbps: download,
        sampleCount: 1,
        lastSampleAt: last.recordedAt,
      );
      final level = switch (comparison.verdict) {
        PlanVerdict.delivering => StatusLevel.good,
        PlanVerdict.acceptable => StatusLevel.attention,
        PlanVerdict.underDelivering => StatusLevel.problem,
        PlanVerdict.noData => StatusLevel.unknown,
      };
      return SpeedReading(
        level: level,
        downloadMbps: download,
        planMbps: planMbps,
        deliveredPct: (comparison.deliveredRatio * 100).round(),
        measuredAt: last.recordedAt,
      );
    }
    // Without a plan there is nothing to fall short of, so the worst this
    // can honestly say is "slower than a typical home line".
    return SpeedReading(
      level:
          download >= DiagnosticThresholds.ispSlowAbsoluteMbps
              ? StatusLevel.good
              : StatusLevel.attention,
      downloadMbps: download,
      measuredAt: last.recordedAt,
      overMobile: last.measuredOn.isMobile,
    );
  }

  /// Which security finding the hero names, if the connected network's
  /// assessment is bad enough to lead. Alerts alone never lead: they are
  /// events to read, not a state of the network.
  static SecurityConcern? _concern(
    SecurityAssessment? assessment,
    NetworkContextType? context,
  ) {
    if (assessment == null) return null;
    if (assessment.status != SecurityStatus.atRisk &&
        assessment.status != SecurityStatus.critical) {
      return null;
    }
    if (context == NetworkContextType.public ||
        context == NetworkContextType.guest) {
      return SecurityConcern.publicNetwork;
    }
    final keys = {for (final r in assessment.riskFactors) r.key};
    if (keys.contains('riskFactorNoEncryption')) {
      return SecurityConcern.openNetwork;
    }
    if (keys.contains('riskFactorDeprecatedEncryption') ||
        keys.contains('riskFactorLegacyWpa')) {
      return SecurityConcern.outdatedEncryption;
    }
    return SecurityConcern.routerRisk;
  }

  static SecurityReading _security(
    SecurityAssessment? assessment,
    int unreadAlerts,
  ) {
    var level = switch (assessment?.status) {
      SecurityStatus.secure => StatusLevel.good,
      SecurityStatus.moderate => StatusLevel.attention,
      SecurityStatus.atRisk || SecurityStatus.critical => StatusLevel.problem,
      null => StatusLevel.unknown,
    };
    if (unreadAlerts > 0 &&
        (level == StatusLevel.good || level == StatusLevel.unknown)) {
      level = StatusLevel.attention;
    }
    return SecurityReading(
      level: level,
      unreadAlerts: unreadAlerts,
      status: assessment?.status,
    );
  }
}
