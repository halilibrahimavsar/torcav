import 'package:equatable/equatable.dart';

import '../entities/diagnosis_evidence.dart';
import '../entities/diagnosis_result.dart';
import '../entities/root_cause_category.dart';
import '../usecases/thresholds.dart';

/// What a re-measurement says about a fix the user just applied.
enum FixOutcome {
  /// The cause no longer reaches the threshold that would name it.
  fixed,

  /// Still there, but clearly smaller than before.
  improved,

  /// No meaningful change — or worse.
  unchanged,
}

/// Before/after view of one root cause across two diagnoses.
class FixComparison extends Equatable {
  final RootCauseCategory target;
  final FixOutcome outcome;

  /// Severity of [target] before and after (0 when it was not observed).
  final double severityBefore;
  final double severityAfter;

  /// The evidence lines to show side by side; either may be missing when a
  /// run could not measure that category (e.g. no speed test yet).
  final DiagnosisEvidence? evidenceBefore;
  final DiagnosisEvidence? evidenceAfter;

  /// Download speed of each run's speed test, when it ran one.
  final double? downloadBeforeMbps;
  final double? downloadAfterMbps;

  /// What the new run names as the leading cause — the next thing to fix.
  final RootCauseCategory primaryAfter;

  const FixComparison({
    required this.target,
    required this.outcome,
    required this.severityBefore,
    required this.severityAfter,
    required this.primaryAfter,
    this.evidenceBefore,
    this.evidenceAfter,
    this.downloadBeforeMbps,
    this.downloadAfterMbps,
  });

  @override
  List<Object?> get props => [
    target,
    outcome,
    severityBefore,
    severityAfter,
    evidenceBefore,
    evidenceAfter,
    downloadBeforeMbps,
    downloadAfterMbps,
    primaryAfter,
  ];
}

/// Compares [target]'s severity in [before] and [after].
///
/// "Fixed" uses the same floor the diagnosis uses to name a cause at all, so
/// the guide never says "fixed" about something the Status screen would still
/// raise. "Improved" needs a drop larger than run-to-run noise.
class FixOutcomeEvaluator {
  const FixOutcomeEvaluator();

  /// Severity drop that counts as a real improvement.
  static const improvementMargin = 0.15;

  FixComparison compare({
    required RootCauseCategory target,
    required DiagnosisResult before,
    required DiagnosisResult after,
  }) {
    final evBefore = _evidence(before, target);
    final evAfter = _evidence(after, target);
    final sevBefore = evBefore?.severity ?? 0;
    final sevAfter = evAfter?.severity ?? 0;

    final FixOutcome outcome;
    if (sevAfter < DiagnosticThresholds.primaryCauseSeverityFloor) {
      outcome = FixOutcome.fixed;
    } else if (sevAfter <= sevBefore - improvementMargin) {
      outcome = FixOutcome.improved;
    } else {
      outcome = FixOutcome.unchanged;
    }

    return FixComparison(
      target: target,
      outcome: outcome,
      severityBefore: sevBefore,
      severityAfter: sevAfter,
      evidenceBefore: evBefore,
      evidenceAfter: evAfter,
      downloadBeforeMbps: before.inputs.speedTest?.downloadMbps,
      downloadAfterMbps: after.inputs.speedTest?.downloadMbps,
      primaryAfter: after.primaryCause,
    );
  }

  static DiagnosisEvidence? _evidence(
    DiagnosisResult result,
    RootCauseCategory category,
  ) {
    for (final e in result.allEvidence) {
      if (e.category == category) return e;
    }
    return null;
  }
}
