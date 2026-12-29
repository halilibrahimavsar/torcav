import 'package:flutter/services.dart';

/// Android's Private DNS state for the network in use.
class PrivateDnsState {
  const PrivateDnsState._();

  static const _channel = MethodChannel('torcav/ping_stabilizer');

  /// True when lookups are encrypted, false when they are not, null when the
  /// platform cannot say.
  static Future<bool?> isActive() async {
    try {
      return await _channel.invokeMethod<bool>('privateDnsActive');
    } on PlatformException {
      return null;
    } on MissingPluginException {
      return null;
    }
  }
}
