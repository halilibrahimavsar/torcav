import '../../../performance/domain/entities/plan_comparison.dart';
import '../../../performance/domain/entities/speed_test_result.dart';

/// Several home-line results held against the plan: the evidence that a slow
/// line is a pattern and not one bad evening.
class PlanPattern {
  const PlanPattern._({
    required this.downloads,
    required this.planMbps,
    required this.short,
    required this.best,
    required this.median,
  });

  /// Fewer results than this are shown as the single finding they are.
  static const minSamples = 3;
  static const maxSamples = 9;

  /// Null when there is no plan to compare with or too little to call a
  /// pattern. [newestFirst] is how the history returns results.
  static PlanPattern? of(List<SpeedTestResult> newestFirst, double? planMbps) {
    return fromOldest([
      for (final r in newestFirst.take(maxSamples).toList().reversed)
        r.downloadMbps,
    ], planMbps);
  }

  /// The same from bare download speeds, oldest first.
  static PlanPattern? fromOldest(List<double> oldestFirst, double? planMbps) {
    if (planMbps == null || planMbps <= 0) return null;
    final measured = [
      for (final d in oldestFirst)
        if (d > 0) d,
    ];
    if (measured.length < minSamples) return null;
    final downloads =
        measured.length > maxSamples
            ? measured.sublist(measured.length - maxSamples)
            : measured;
    final sorted = [...downloads]..sort();
    final mid = sorted.length ~/ 2;
    return PlanPattern._(
      downloads: List.unmodifiable(downloads),
      planMbps: planMbps,
      short:
          downloads
              .where((d) => d < planMbps * PlanComparison.deliveringRatio)
              .length,
      best: sorted.last,
      median:
          sorted.length.isOdd
              ? sorted[mid]
              : (sorted[mid - 1] + sorted[mid]) / 2,
    );
  }

  /// Oldest first, the way they are drawn.
  final List<double> downloads;
  final double planMbps;

  /// How many fell clearly below the plan.
  final int short;
  final double best;
  final double median;

  int get count => downloads.length;
  bool get allShort => short == count;
}
