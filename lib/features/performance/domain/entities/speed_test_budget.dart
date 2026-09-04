/// How long each leg of the speed test runs, and what that costs in data.
///
/// The transfers are time-boxed, not size-boxed: a faster link simply moves
/// more bytes in the same ten seconds. So any figure quoted to the user has to
/// be derived from these budgets and their own measured speed — a fixed "~300
/// MB" is wrong by an order of magnitude across the range of links the app
/// actually runs on (≈31 MB at 25 Mbps, ≈1.25 GB at 1 Gbps for the download
/// leg alone).
class SpeedTestBudget {
  const SpeedTestBudget._();

  static const download = Duration(seconds: 10);
  static const upload = Duration(seconds: 10);

  /// Link speed the illustrative figure is quoted at, for users with no
  /// measurement of their own yet.
  static const referenceMbps = 100.0;

  /// Megabytes a full run moves on a link of the given speeds.
  static double megabytesAt({
    required double downloadMbps,
    required double uploadMbps,
  }) => _leg(downloadMbps, download) + _leg(uploadMbps, upload);

  /// Megabytes quoted for [referenceMbps] symmetric, used before the user has
  /// run anything we could base a real estimate on.
  static double get referenceMegabytes =>
      megabytesAt(downloadMbps: referenceMbps, uploadMbps: referenceMbps);

  static double _leg(double mbps, Duration budget) {
    if (mbps <= 0) return 0;
    // Mbit/s → MB: ×seconds ÷ 8.
    return mbps * budget.inMilliseconds / 1000 / 8;
  }
}
