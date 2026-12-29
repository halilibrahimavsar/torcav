import 'package:flutter/services.dart';

/// Keeps the screen lit while something is measured that needs the user's
/// feet, not their fingers.
class ScreenAwake {
  const ScreenAwake._();

  static const _channel = MethodChannel('torcav/screen');

  static Future<void> keepOn(bool on) async {
    try {
      await _channel.invokeMethod<void>('keepOn', on);
    } on MissingPluginException {
      // No native side (tests, other platforms).
    } on PlatformException {
      // The screen follows the phone's own timeout.
    }
  }
}
