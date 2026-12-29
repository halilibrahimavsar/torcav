import 'package:torcav/core/utils/local_number.dart';

/// Maps Mbps onto the dial.
///
/// Fixed, unevenly spaced marks instead of a range that rescales during the
/// test: 5 and 500 Mbps are both readable on one dial, and the pointer only
/// ever moves because the speed changed.
class SpeedScale {
  const SpeedScale._(this.marks);

  static const home = SpeedScale._([0, 5, 10, 25, 50, 100, 250, 500, 1000]);
  static const multiGigabit = SpeedScale._([
    0,
    50,
    100,
    250,
    500,
    1000,
    2500,
    5000,
    10000,
  ]);

  /// The scale that has room for [peakMbps].
  factory SpeedScale.covering(double peakMbps) =>
      peakMbps > home.marks.last ? multiGigabit : home;

  final List<double> marks;

  /// Position of [mbps] along the dial, 0..1. Marks sit at equal distances;
  /// between two of them the scale is linear.
  double fractionOf(double mbps) {
    if (mbps.isNaN || mbps <= marks.first) return 0;
    for (var i = 1; i < marks.length; i++) {
      if (mbps <= marks[i]) {
        final within = (mbps - marks[i - 1]) / (marks[i] - marks[i - 1]);
        return (i - 1 + within) / (marks.length - 1);
      }
    }
    return 1;
  }

  static String label(double mark) =>
      mark >= 1000
          ? '${(mark / 1000).fixed(mark % 1000 == 0 ? 0 : 1)}G'
          : mark.toStringAsFixed(0);
}
