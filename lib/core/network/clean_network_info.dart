import 'package:network_info_plus/network_info_plus.dart';

/// `network_info_plus` hands Android's "you may not know" answers through as
/// if they were values: the name `<unknown ssid>` and the access point
/// `02:00:00:00:00:00`, both given without location access. Read as real,
/// they name a network and an access point that do not exist. Here they are
/// null, the same as any other value that is not available.
class CleanNetworkInfo implements NetworkInfo {
  const CleanNetworkInfo(this._platform);

  final NetworkInfo _platform;

  static const _hiddenBssids = {'02:00:00:00:00:00', '00:00:00:00:00:00'};

  @override
  Future<String?> getWifiName() async {
    final name = await _platform.getWifiName();
    return name?.replaceAll('"', '') == '<unknown ssid>' ? null : name;
  }

  @override
  Future<String?> getWifiBSSID() async {
    final bssid = await _platform.getWifiBSSID();
    return _hiddenBssids.contains(bssid) ? null : bssid;
  }

  @override
  Future<String?> getWifiIP() => _platform.getWifiIP();

  @override
  Future<String?> getWifiIPv6() => _platform.getWifiIPv6();

  @override
  Future<String?> getWifiSubmask() => _platform.getWifiSubmask();

  @override
  Future<String?> getWifiGatewayIP() => _platform.getWifiGatewayIP();

  @override
  Future<String?> getWifiBroadcast() => _platform.getWifiBroadcast();
}
