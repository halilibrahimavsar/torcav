import 'package:injectable/injectable.dart';

import 'package:torcav/core/platform/wifi_extended_channel.dart';
import 'package:torcav/core/network/connected_signal.dart';

abstract class ConnectedSignalService {
  /// The connected access point's signal; null when the BSSID is unknown
  /// (no location access) because callers track that one access point.
  Future<ConnectedSignal?> getConnectedSignal();

  /// The Wi-Fi link's signal even when Android hides which access point it
  /// is — RSSI needs no location access. `bssid` may be empty.
  Future<ConnectedSignal?> getLinkSignal();
}

@LazySingleton(as: ConnectedSignalService)
class ConnectedSignalServiceImpl implements ConnectedSignalService {
  @override
  Future<ConnectedSignal?> getConnectedSignal() async {
    return WifiExtendedChannel.getConnectedSignal();
  }

  @override
  Future<ConnectedSignal?> getLinkSignal() async {
    return WifiExtendedChannel.getConnectedSignal(requireIdentity: false);
  }
}
