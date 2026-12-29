import '../../../../core/settings/app_settings.dart';
import '../../../diagnostics/domain/entities/diagnosis_result.dart';
import '../../../diagnostics/domain/entities/root_cause_category.dart';
import '../../../diagnostics/domain/usecases/thresholds.dart';
import '../../../ping_stabilizer/domain/services/dns_verdict.dart';
import '../entities/improvement.dart';

/// Decides what the one button does.
///
/// Pure: the same diagnosis, measurements and settings give the same plan.
/// An improvement is only offered when something measured says it helps, or
/// when it adds something the user does not have yet — never to fill a list.
class OneTapPlanner {
  const OneTapPlanner();

  List<Improvement> plan({
    required DiagnosisResult diagnosis,
    required DnsVerdict dns,
    required bool dnsActive,
    required AppSettings settings,
  }) {
    // Without internet there is nothing to speed up or to sample.
    if (diagnosis.primaryCause == RootCauseCategory.noInternet) return const [];
    return [
      if (!dnsActive) ...?_fasterDns(dns),
      if (_belowPlan(diagnosis) && !settings.scheduledSpeedTestEnabled)
        Improvement(
          ImprovementKind.evidenceProbe,
          preselected: !settings.probeOfferDismissed,
        ),
      if (!settings.backgroundMonitoringEnabled)
        Improvement(
          ImprovementKind.backgroundWatch,
          preselected: !settings.watchOfferDismissed,
        ),
    ];
  }

  /// Only against a measured reading of the DNS in use: without one, "faster"
  /// would be a guess.
  static List<Improvement>? _fasterDns(DnsVerdict dns) {
    final now = dns.system?.lastRttMs;
    final best = dns.bestPublic?.lastRttMs;
    if (dns.kind != DnsVerdictKind.ok || now == null || best == null) {
      return null;
    }
    if (!DiagnosticThresholds.dnsWorthSwitching(
      currentMs: now,
      candidateMs: best,
    )) {
      return null;
    }
    return [
      Improvement(
        ImprovementKind.fasterDns,
        beforeMs: now.round(),
        afterMs: best.round(),
      ),
    ];
  }

  static bool _belowPlan(DiagnosisResult diagnosis) =>
      (diagnosis.inputs.planMbps ?? 0) > 0 &&
      diagnosis.allEvidence.any(
        (e) =>
            e.category == RootCauseCategory.ispSlow &&
            e.severity >= DiagnosticThresholds.primaryCauseSeverityFloor,
      );

  /// The improvements that work on [cause] itself, for its fix guide.
  static Set<ImprovementKind> helping(RootCauseCategory cause) =>
      switch (cause) {
        RootCauseCategory.slowDns => const {ImprovementKind.fasterDns},
        RootCauseCategory.ispSlow => const {ImprovementKind.evidenceProbe},
        _ => const {},
      };
}
