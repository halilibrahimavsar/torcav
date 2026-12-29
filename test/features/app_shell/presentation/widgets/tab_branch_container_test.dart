import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:torcav/core/motion/layer_page_transitions.dart';
import 'package:torcav/core/motion/layer_spec.dart';
import 'package:torcav/features/app_shell/presentation/widgets/tab_branch_container.dart';

import '../../../../helpers/back_gesture.dart';

/// The app shell's wiring in miniature: three tabs, each with a detail
/// page, and the PopScope rule "Back on another tab goes to the first".
GoRouter _router() {
  GoRoute tab(String name) => GoRoute(
    path: '/$name',
    builder: (_, _) => Center(child: Text('tab $name')),
    routes: [
      GoRoute(
        path: 'detail',
        builder: (_, _) => Center(child: Text('$name detail')),
      ),
    ],
  );
  return GoRouter(
    initialLocation: '/a',
    routes: [
      StatefulShellRoute(
        builder:
            (context, state, shell) => PopScope(
              canPop: shell.currentIndex == TabBranchContainer.homeIndex,
              onPopInvokedWithResult: (didPop, _) {
                if (!didPop) shell.goBranch(TabBranchContainer.homeIndex);
              },
              child: Scaffold(
                body: shell,
                bottomNavigationBar: Row(
                  children: [
                    for (final (i, name) in ['a', 'b', 'c'].indexed)
                      TextButton(
                        onPressed: () => shell.goBranch(i),
                        child: Text('go $name'),
                      ),
                  ],
                ),
              ),
            ),
        navigatorContainerBuilder:
            (context, shell, children) =>
                TabBranchContainer(navigationShell: shell, children: children),
        branches: [
          StatefulShellBranch(routes: [tab('a')]),
          StatefulShellBranch(routes: [tab('b')]),
          StatefulShellBranch(routes: [tab('c')]),
        ],
      ),
    ],
  );
}

Future<GoRouter> _pumpShell(
  WidgetTester tester, {
  bool reduceMotion = false,
}) async {
  final router = _router();
  await tester.pumpWidget(
    MaterialApp.router(
      routerConfig: router,
      builder:
          (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(disableAnimations: reduceMotion),
            child: child!,
          ),
      theme: ThemeData(
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {TargetPlatform.android: LayerPageTransitionsBuilder()},
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return router;
}

LayerSpec _tabPose(WidgetTester tester, int index) =>
    tester
        .widget<LayerFrame>(find.byKey(ValueKey<String>('tab-layer-$index')))
        .spec;

Future<void> _goTab(WidgetTester tester, String name) async {
  await tester.tap(find.text('go $name'));
  await tester.pumpAndSettle();
  expect(find.text('tab $name'), findsOneWidget);
}

void main() {
  testWidgets('switching tabs fades through instead of snapping', (
    tester,
  ) async {
    await _pumpShell(tester);
    await tester.tap(find.text('go b'));
    // The router applies the new location a frame later.
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    expect(find.text('tab a'), findsOneWidget, reason: 'still fading out');
    expect(_tabPose(tester, 0).opacity, lessThan(1));

    await tester.pumpAndSettle();
    expect(find.text('tab a'), findsNothing);
    expect(find.text('tab b'), findsOneWidget);
    expect(_tabPose(tester, 1), LayerSpec.identity);
  });

  group('back on another tab', () {
    testWidgets('previews the first tab and goes there on commit', (
      tester,
    ) async {
      await _pumpShell(tester);
      await _goTab(tester, 'b');
      final gesture = BackGesture(tester);

      await gesture.start();
      await gesture.update(0.5);
      expect(find.text('tab a'), findsOneWidget, reason: 'revealed below');
      expect(_tabPose(tester, 1).scale, closeTo(0.95, 0.001));
      expect(_tabPose(tester, 1).radius, LayerSpec.cardRadius);
      expect(_tabPose(tester, 0).dim, closeTo(0.5, 0.01));

      await gesture.commit();
      await tester.pumpAndSettle();
      expect(find.text('tab a'), findsOneWidget);
      expect(find.text('tab b'), findsNothing);
      expect(_tabPose(tester, 0), LayerSpec.identity);
    });

    testWidgets('stays when the finger lets go early', (tester) async {
      await _pumpShell(tester);
      await _goTab(tester, 'c');
      final gesture = BackGesture(tester);

      await gesture.start();
      await gesture.update(0.3);
      await gesture.cancel();
      await tester.pumpAndSettle();
      expect(find.text('tab c'), findsOneWidget);
      expect(find.text('tab a'), findsNothing);
      expect(_tabPose(tester, 2), LayerSpec.identity);
    });

    testWidgets('pops the tab\'s own page first', (tester) async {
      final router = await _pumpShell(tester);
      await _goTab(tester, 'b');
      router.go('/b/detail');
      await tester.pumpAndSettle();
      expect(find.text('b detail'), findsOneWidget);
      final gesture = BackGesture(tester);

      await gesture.start();
      await gesture.update(0.5);
      expect(
        _tabPose(tester, 1).scale,
        1,
        reason: 'the page lifts, not the tab',
      );
      await gesture.commit();
      await tester.pumpAndSettle();

      expect(find.text('tab b'), findsOneWidget);
      expect(find.text('b detail'), findsNothing);
    });

    testWidgets('with animations removed, goes on release without a preview', (
      tester,
    ) async {
      await _pumpShell(tester, reduceMotion: true);
      await _goTab(tester, 'b');
      final gesture = BackGesture(tester);

      await gesture.start();
      await gesture.update(0.5);
      expect(find.text('tab a'), findsNothing);
      expect(_tabPose(tester, 1), LayerSpec.identity);

      await gesture.commit();
      await tester.pumpAndSettle();
      expect(find.text('tab a'), findsOneWidget);
      expect(find.text('tab b'), findsNothing);
    });

    testWidgets('a back press goes to the first tab', (tester) async {
      await _pumpShell(tester);
      await _goTab(tester, 'c');

      final handled = await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(handled, isTrue);
      expect(find.text('tab a'), findsOneWidget);
    });

    testWidgets('tells Android the app handles Back while off the first tab', (
      tester,
    ) async {
      final reported = <Object?>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'SystemNavigator.setFrameworkHandlesBack') {
            reported.add(call.arguments);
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

      // The app only reports to Android once it is running.
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await _pumpShell(tester);
      await _goTab(tester, 'b');
      expect(reported.last, isTrue);

      await _goTab(tester, 'a');
      expect(reported.last, isFalse, reason: 'Back on the first tab leaves');
    });
  });

  testWidgets('back on the first tab is left to Android', (tester) async {
    await _pumpShell(tester);
    final gesture = BackGesture(tester);

    await gesture.start();
    await gesture.update(0.5);
    expect(_tabPose(tester, 0), LayerSpec.identity);
    await gesture.cancel();
    await tester.pumpAndSettle();
    expect(find.text('tab a'), findsOneWidget);
  });
}
