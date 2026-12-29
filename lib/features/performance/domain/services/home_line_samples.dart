import 'package:injectable/injectable.dart';

import '../../../../core/network/network_context_type.dart';
import '../../../security/data/stores/network_context_override_store.dart';
import '../entities/measured_on.dart';
import '../entities/speed_test_result.dart';
import '../repositories/speed_test_history_repository.dart';

/// The speed results that speak about the home line — the one the declared
/// plan is for.
///
/// Mobile-data results, results on a public or guest Wi-Fi, and results
/// whose link was never recorded (saved before the app kept it) are left
/// out. The plan card, the Status screen's verdict and the ISP evidence
/// report all read through here, so none of them can hold a 4G test against
/// the home plan.
@lazySingleton
class HomeLineSamples {
  HomeLineSamples(this._history, this._overrides);

  final SpeedTestHistoryRepository _history;
  final NetworkContextOverrideStore _overrides;

  /// How far back to look for [limit] home-line results; mobile and other
  /// results in between are skipped.
  static const _window = 200;

  /// Up to [limit] home-line results, newest first.
  Future<List<SpeedTestResult>> recent({int limit = 20}) async {
    final all = await _history.getRecent(limit: _window);
    final overrides = <String, NetworkContextType?>{};
    final picked = <SpeedTestResult>[];
    for (final result in all) {
      // Failed tests used to be stored as 0 Mbps; they measured nothing.
      if (result.downloadMbps <= 0) continue;
      final on = result.measuredOn;
      // Background samples stored before the app recorded where they ran:
      // nothing says they came from the home line.
      if (on.link == MeasuredLink.wifi &&
          on.ssid == null &&
          on.bssid == null &&
          on.rssi == null &&
          on.context == null) {
        continue;
      }
      final bssid = on.bssid;
      NetworkContextType? override;
      if (bssid != null) {
        override =
            overrides.containsKey(bssid)
                ? overrides[bssid]
                : overrides[bssid] = await _overrides.get(bssid);
      }
      if (!result.measuredOn.countsForPlan(contextOverride: override)) {
        continue;
      }
      picked.add(result);
      if (picked.length >= limit) break;
    }
    return picked;
  }
}
