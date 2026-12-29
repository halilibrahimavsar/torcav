import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:torcav/core/router/back_handling.dart';

void main() {
  testWidgets('a page open in a tab keeps Back after a root page closes', (
    tester,
  ) async {
    final handled = <bool>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'SystemNavigator.setFrameworkHandlesBack') {
          handled.add(call.arguments as bool);
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );

    // The app's shape: tabs with their own navigators, reports on the root.
    final root = GlobalKey<NavigatorState>();
    late BuildContext tab;
    final router = GoRouter(
      navigatorKey: root,
      initialLocation: '/',
      routes: [
        StatefulShellRoute.indexedStack(
          builder: (_, _, shell) => shell,
          branches: [
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/',
                  builder:
                      (_, _) => Builder(
                        builder: (context) {
                          tab = context;
                          return const Text('status');
                        },
                      ),
                ),
              ],
            ),
          ],
        ),
        GoRoute(
          path: '/report',
          parentNavigatorKey: root,
          builder: (_, _) => const Text('report'),
        ),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        onNavigationNotification: backHandlingFor(router),
      ),
    );
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);

    // The fix guide, pushed inside the tab; then the report on the root.
    unawaited(
      Navigator.of(
        tab,
      ).push(MaterialPageRoute<void>(builder: (_) => const Text('guide'))),
    );
    await tester.pumpAndSettle();
    unawaited(router.push('/report'));
    await tester.pumpAndSettle();
    router.pop();
    await tester.pumpAndSettle();

    expect(find.text('guide'), findsOneWidget);
    expect(handled.last, isTrue);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('status'), findsOneWidget);
    expect(handled.last, isFalse);
  });
}
