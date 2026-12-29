import '../entities/measured_on.dart';
import '../entities/speed_test_result.dart';

/// The newest result in [recent] (newest first) that speaks about the
/// connection the phone is on now.
///
/// On Wi-Fi: a result measured on this same network — a 4G test, or one on
/// the office Wi-Fi, says nothing about it. When Android hides which network
/// this is (no location access), any Wi-Fi result stands in. Over mobile
/// data: the newest mobile result. Results whose link was never recorded
/// match neither.
SpeedTestResult? latestOnCurrentLink(
  List<SpeedTestResult> recent, {
  required bool onWifi,
  String? bssid,
  String? ssid,
}) {
  for (final result in recent) {
    // Failed tests used to be stored as 0 Mbps; they measured nothing.
    if (result.downloadMbps <= 0) continue;
    final on = result.measuredOn;
    if (onWifi) {
      final known = bssid != null || ssid != null;
      final matches =
          known
              ? on.isSameWifi(bssid: bssid, ssid: ssid)
              : on.link == MeasuredLink.wifi;
      if (matches) return result;
    } else if (on.isMobile) {
      return result;
    }
  }
  return null;
}
