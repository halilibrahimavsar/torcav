/// Median and jitter of round-trip samples, in arrival order.
class LatencyStats {
  const LatencyStats._();

  static double median(List<double> samples) {
    if (samples.isEmpty) return 0;
    final sorted = [...samples]..sort();
    return sorted[sorted.length ~/ 2];
  }

  /// Mean difference between *consecutive* samples.
  ///
  /// Order matters: sorted samples sit next to their closest neighbours, so
  /// computing this after a sort reports a jumpy line as a steady one.
  static double jitter(List<double> samples) {
    if (samples.length < 2) return 0;
    var sum = 0.0;
    for (var i = 1; i < samples.length; i++) {
      sum += (samples[i] - samples[i - 1]).abs();
    }
    return sum / (samples.length - 1);
  }
}
