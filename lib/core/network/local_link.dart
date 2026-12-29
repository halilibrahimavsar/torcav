import 'package:equatable/equatable.dart';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';

/// The phone's address on its Wi-Fi or cable network — the only network
/// Torcav ever scans.
class LocalAddress extends Equatable {
  const LocalAddress.at(String this.ip) : known = true;

  /// Neither Wi-Fi nor cable: mobile data, or nothing.
  const LocalAddress.none() : ip = null, known = true;

  /// The platform cannot say (no native side).
  const LocalAddress.unknown() : ip = null, known = false;

  final String? ip;
  final bool known;

  bool get isOffLan => known && ip == null;

  @override
  List<Object?> get props => [ip, known];
}

/// Reads [LocalAddress] from Android. `network_info_plus` is not enough here:
/// on Android 12+ it reports the operator's address as the "Wi-Fi IP" while
/// on mobile data.
@lazySingleton
class LocalLink {
  static const _channel = MethodChannel('torcav/local_link');

  Future<LocalAddress> read() async {
    try {
      final ip = await _channel.invokeMethod<String>('ipv4');
      return ip == null ? const LocalAddress.none() : LocalAddress.at(ip);
    } on MissingPluginException {
      return const LocalAddress.unknown();
    } on PlatformException {
      return const LocalAddress.unknown();
    }
  }
}
