import 'package:flutter/material.dart';

import '../../../core/di/injection.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/notifications/app_notifier.dart';
import '../../../core/services/notification_service.dart';
import '../../../core/settings/app_settings_store.dart';
import '../domain/services/background_monitor.dart';

/// Turns the closed-app watch on or off, with everything "on" needs: the
/// notification permission, and an honest undo when the platform refuses to
/// schedule it.
///
/// One place for it, so the Settings switch and the Status screen's offer
/// cannot drift apart — a second copy that skipped the permission would show
/// "on" over a watch that never notifies.
class BackgroundWatchEnabler {
  const BackgroundWatchEnabler._();

  /// Returns whether the watch ended up running.
  static Future<bool> setEnabled(BuildContext context, bool value) async {
    final l10n = AppLocalizations.of(context)!;
    final store = getIt<AppSettingsStore>();
    final monitor = getIt<BackgroundMonitor>();
    store.update(store.value.copyWith(backgroundMonitoringEnabled: value));
    if (!value) {
      await monitor.stop();
      return false;
    }
    final notifWarning = l10n.backgroundMonitoringNotifWarning;
    final startFailed = l10n.bgStartFailed;
    final granted =
        await getIt<NotificationService>()
            .requestAndroidNotificationPermission();
    if (!granted) AppNotifier.warning(notifWarning);
    // A switch that reads "on" over a watch that was never scheduled is the
    // worst outcome; undo it and say so.
    if (!await monitor.start()) {
      store.update(store.value.copyWith(backgroundMonitoringEnabled: false));
      AppNotifier.warning(startFailed);
      return false;
    }
    return true;
  }
}
