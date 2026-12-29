import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';

import 'routes.dart';

/// Routes requested from outside the app — Android launcher shortcuts
/// (`res/xml/shortcuts.xml`) — delivered once the shell can navigate.
///
/// The launching activity is exported, so any app could send an arbitrary
/// `route` extra; only the routes the shortcuts actually use are followed.
@lazySingleton
class LaunchRoutes {
  static const _channel = MethodChannel('torcav/launch');

  /// Not [AppRoutes.oneTapNow]: another app must not be able to make this
  /// phone move a few hundred megabytes. The user presses the button.
  static const diagnose = AppRoutes.oneTap;
  static const devices = '${AppRoutes.discovery}?view=lan';

  static const allowed = {
    AppRoutes.speedHub,
    diagnose,
    devices,
    AppRoutes.wifiShare,
  };

  void Function(String route)? _navigate;
  String? _queued;

  /// Call before `runApp` so a shortcut tapped while the app is still
  /// starting is queued rather than dropped.
  void start() {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'open') _deliver(call.arguments as String?);
    });
  }

  /// Called once the shell is mounted; flushes the route the app was
  /// launched with, then navigates immediately for later ones.
  Future<void> attach(void Function(String route) navigate) async {
    _navigate = navigate;
    String? initial;
    try {
      initial = await _channel.invokeMethod<String>('takePendingRoute');
    } on MissingPluginException {
      // Not on Android.
    } on PlatformException {
      // Nothing pending.
    }
    final route = initial ?? _queued;
    _queued = null;
    _deliver(route);
  }

  void detach() => _navigate = null;

  void _deliver(String? route) {
    if (route == null || !allowed.contains(route)) return;
    final navigate = _navigate;
    if (navigate == null) {
      _queued = route;
    } else {
      navigate(route);
    }
  }
}
