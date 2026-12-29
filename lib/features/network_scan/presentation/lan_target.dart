import 'package:network_info_plus/network_info_plus.dart';

import '../../../core/di/injection.dart';
import '../../../core/network/local_link.dart';

/// The /24 the phone is on right now, as a scan target.
abstract final class LanTarget {
  static const fallback = '192.168.1.0/24';

  /// Null when the phone is not on a local network, or its address cannot be
  /// read. Off Wi-Fi the scan itself says why it cannot run; the plugin's
  /// "Wi-Fi IP" would be the operator's address there.
  static Future<String?> detect() async {
    try {
      final local = await getIt<LocalLink>().read();
      if (local.isOffLan) return null;
      final info = getIt<NetworkInfo>();
      final ip =
          local.ip ?? await info.getWifiIP() ?? await info.getWifiGatewayIP();
      if (ip == null || !ip.contains('.')) return null;
      return '${ip.substring(0, ip.lastIndexOf('.'))}.0/24';
    } catch (_) {
      return null;
    }
  }
}
