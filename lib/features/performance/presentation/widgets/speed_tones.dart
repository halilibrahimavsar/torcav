import '../../../../core/theme/semantic_colors.dart';
import '../../domain/entities/plan_comparison.dart';

// ── Verdict thresholds ──────────────────────────────────────────────────────
//
// Pure and top-level: the running view and the interpretation cards both read
// them, and a tone carries no colour of its own — the active theme resolves it
// through `context.semantic`, so the same verdict is legible on either ground.

SemanticTone speedLatencyTone(double ms) {
  if (ms <= 20) return SemanticTone.good;
  if (ms <= 50) return SemanticTone.info;
  if (ms <= 100) return SemanticTone.warning;
  return SemanticTone.critical;
}

SemanticTone speedJitterTone(double ms) {
  if (ms <= 5) return SemanticTone.good;
  if (ms <= 15) return SemanticTone.info;
  if (ms <= 30) return SemanticTone.warning;
  return SemanticTone.critical;
}

/// Tone of a download against the plan, on the plan card's own bands.
SemanticTone? speedPlanTone(double mbps, double? plan) {
  if (plan == null || plan <= 0) return null;
  final ratio = mbps / plan;
  if (ratio >= PlanComparison.deliveringRatio) return SemanticTone.good;
  if (ratio >= PlanComparison.acceptableRatio) return SemanticTone.warning;
  return SemanticTone.critical;
}

SemanticTone speedDownloadTone(double mbps) {
  if (mbps >= 100) return SemanticTone.good;
  if (mbps >= 25) return SemanticTone.info;
  if (mbps >= 5) return SemanticTone.warning;
  return SemanticTone.critical;
}

SemanticTone speedUploadTone(double mbps) {
  if (mbps >= 20) return SemanticTone.good;
  if (mbps >= 5) return SemanticTone.info;
  if (mbps >= 1) return SemanticTone.warning;
  return SemanticTone.critical;
}

SemanticTone speedPacketLossTone(double percent) {
  if (percent == 0) return SemanticTone.good;
  if (percent <= 1) return SemanticTone.info;
  if (percent <= 2) return SemanticTone.warning;
  return SemanticTone.critical;
}

SemanticTone speedLoadedLatencyTone(double loaded, double idle) {
  final diff = loaded - idle;
  if (diff <= 10) return SemanticTone.good;
  if (diff <= 50) return SemanticTone.info;
  if (diff <= 150) return SemanticTone.warning;
  return SemanticTone.critical;
}
