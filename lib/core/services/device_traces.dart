import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';

/// What Torcav leaves outside its own database: the background services'
/// queues and the files it wrote to be shared.
@lazySingleton
class DeviceTraces {
  static const _channel = MethodChannel('torcav/background_monitor');

  /// Best effort: a trace that cannot be removed must not stop the rest of
  /// "delete all my data".
  Future<void> wipe() async {
    try {
      await _channel.invokeMethod<void>('wipeData');
    } on MissingPluginException {
      // No native side (tests, other platforms): nothing was queued there.
    } on PlatformException {
      // The database is still wiped.
    }
    try {
      final cache = await getTemporaryDirectory();
      await for (final entry in cache.list()) {
        try {
          await entry.delete(recursive: true);
        } catch (_) {}
      }
    } catch (_) {}
  }
}
