import 'package:injectable/injectable.dart';

import '../entities/host_scan_result.dart';
import '../entities/host_trust_assessment.dart';
import '../entities/vulnerability_finding.dart';

/// Maps a [HostScanResult] (raw exposureScore + finding list + service
/// fingerprints) into a user-facing safe / caution / risky verdict and a
/// short reason list explaining why.
///
/// The UI shows [HostTrustAssessment.level] as a coloured badge and
/// surfaces [HostTrustAssessment.reasons] as a "Why is this risky?" panel.
@lazySingleton
class HostTrustClassifier {
  const HostTrustClassifier();

  HostTrustAssessment classify(HostScanResult host) {
    final reasons = <HostTrustReason>[];
    // "Safe" needs someone to have looked. A fast sweep only pings.
    var level =
        host.portsChecked ? HostTrustLevel.safe : HostTrustLevel.unchecked;

    void escalateTo(HostTrustLevel candidate) {
      if (candidate.index > level.index) level = candidate;
    }

    // 1. Roll up the exposure findings.
    for (final finding in host.exposureFindings) {
      reasons.add(
        HostTrustReason(
          summary: finding.summary,
          remediation: finding.remediation,
        ),
      );
      switch (finding.risk) {
        case VulnerabilityRisk.critical:
        case VulnerabilityRisk.high:
          escalateTo(HostTrustLevel.risky);
        case VulnerabilityRisk.medium:
          escalateTo(HostTrustLevel.caution);
        case VulnerabilityRisk.low:
        case VulnerabilityRisk.info:
          // Doesn't move the dial alone.
          break;
      }
    }

    // 2. exposureScore is an aggregate — anything above 60 is concerning
    //    even without an individual finding pinning the cause.
    if (host.exposureScore >= 80) {
      escalateTo(HostTrustLevel.risky);
      reasons.add(
        HostTrustReason(
          kind: HostTrustReasonKind.highExposure,
          score: host.exposureScore,
        ),
      );
    } else if (host.exposureScore >= 60) {
      escalateTo(HostTrustLevel.caution);
    }

    // 3. Suspicious flag (set by AI/heuristics during scan).
    if (host.isSuspicious) {
      escalateTo(HostTrustLevel.caution);
      reasons.add(
        const HostTrustReason(kind: HostTrustReasonKind.unfamiliarDevice),
      );
    }

    return HostTrustAssessment(
      level: level,
      headline: _headlineFor(host, level, reasons),
      reasons: List.unmodifiable(reasons),
    );
  }

  HostTrustHeadline _headlineFor(
    HostScanResult host,
    HostTrustLevel level,
    List<HostTrustReason> reasons,
  ) {
    final hasFinding =
        reasons.isNotEmpty && reasons.first.kind == HostTrustReasonKind.finding;
    switch (level) {
      case HostTrustLevel.risky:
        return hasFinding
            ? HostTrustHeadline.finding
            : HostTrustHeadline.multipleIssues;
      case HostTrustLevel.caution:
        if (host.isSuspicious) return HostTrustHeadline.unfamiliar;
        return hasFinding
            ? HostTrustHeadline.finding
            : HostTrustHeadline.someWeakSignals;
      case HostTrustLevel.safe:
        return host.isGateway
            ? HostTrustHeadline.routerClean
            : HostTrustHeadline.noRiskyPorts;
      case HostTrustLevel.unchecked:
        return host.isGateway
            ? HostTrustHeadline.routerUnchecked
            : HostTrustHeadline.portsUnchecked;
    }
  }
}
