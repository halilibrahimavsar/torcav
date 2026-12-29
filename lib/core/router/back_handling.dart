import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

/// Tells Android whether Back is the app's to handle (predictive back).
///
/// Flutter's default takes the word of whichever navigator reported last.
/// When a page on the root navigator closed, that forgot the guide still
/// open in the tab underneath, and the next Back left the app. The router is
/// asked as well: it looks through the tab's own navigator.
NotificationListenerCallback<NavigationNotification> backHandlingFor(
  GoRouter router,
) {
  return (notification) {
    final state = WidgetsBinding.instance.lifecycleState;
    if (state == AppLifecycleState.detached) return true;
    SystemNavigator.setFrameworkHandlesBack(
      notification.canHandlePop || router.canPop(),
    );
    return true;
  };
}
