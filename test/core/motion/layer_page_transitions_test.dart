import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/core/motion/layer_page_transitions.dart';
import 'package:torcav/core/motion/layer_spec.dart';

import '../../helpers/back_gesture.dart';

ThemeData _theme() => ThemeData(
  pageTransitionsTheme: const PageTransitionsTheme(
    builders: {TargetPlatform.android: LayerPageTransitionsBuilder()},
  ),
);

Widget _app({bool reduceMotion = false}) => MaterialApp(
  theme: _theme(),
  builder:
      (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: reduceMotion),
        child: child!,
      ),
  home: Builder(
    builder:
        (context) => Scaffold(
          body: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('page a'),
                TextButton(
                  onPressed:
                      () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder:
                              (_) => const Scaffold(
                                body: Center(child: Text('page b')),
                              ),
                        ),
                      ),
                  child: const Text('open b'),
                ),
              ],
            ),
          ),
        ),
  ),
);

/// The pose of the page showing [text].
LayerSpec _poseOf(WidgetTester tester, String text) =>
    tester
        .widget<LayerFrame>(
          find
              .ancestor(of: find.text(text), matching: find.byType(LayerFrame))
              .first,
        )
        .spec;

Future<void> _openB(WidgetTester tester) async {
  await tester.tap(find.text('open b'));
  await tester.pumpAndSettle();
  expect(find.text('page b'), findsOneWidget);
  expect(find.text('page a'), findsNothing);
}

void main() {
  testWidgets('push lays the new page on top of the one it covers', (
    tester,
  ) async {
    await tester.pumpWidget(_app());
    await tester.tap(find.text('open b'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    final arriving = _poseOf(tester, 'page b');
    expect(arriving.offset.dx, greaterThan(0), reason: 'comes from the right');
    expect(arriving.opacity, lessThan(1));
    final covered = _poseOf(tester, 'page a');
    expect(covered.scale, lessThan(1), reason: 'settles back');
    expect(covered.dim, greaterThan(0));

    await tester.pumpAndSettle();
    expect(_poseOf(tester, 'page b'), LayerSpec.identity);
  });

  testWidgets('every page paints the ground, so moving pages never overlap '
      'see-through', (tester) async {
    await tester.pumpWidget(_app());
    await tester.tap(find.text('open b'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    final grounds = find.descendant(
      of: find.ancestor(
        of: find.text('page b'),
        matching: find.byType(LayerFrame),
      ),
      matching: find.byType(ColoredBox),
    );
    expect(grounds, findsWidgets);
  });

  group('predictive back', () {
    testWidgets('lifts the page as a card and brings the one below forward', (
      tester,
    ) async {
      await tester.pumpWidget(_app());
      await _openB(tester);
      final gesture = BackGesture(tester);

      await gesture.start();
      await gesture.update(0.5, y: 340);

      final card = _poseOf(tester, 'page b');
      expect(card.scale, closeTo(0.95, 0.001));
      expect(card.radius, LayerSpec.cardRadius);
      expect(card.shadow, 1);
      expect(card.offset.dx, greaterThan(0), reason: 'drifts with the finger');
      expect(card.offset.dy, greaterThan(0), reason: 'follows it down');

      expect(find.text('page a'), findsOneWidget, reason: 'revealed');
      final below = _poseOf(tester, 'page a');
      expect(below.dim, closeTo(0.5, 0.01));

      await gesture.commit();
      await tester.pump(const Duration(milliseconds: 16));
      // Flutter restarts the leaving route's animation on commit; the page
      // underneath must carry on from where it was, not snap back.
      expect(_poseOf(tester, 'page a').dim, lessThanOrEqualTo(0.5));

      await tester.pumpAndSettle();
      expect(find.text('page b'), findsNothing);
      expect(_poseOf(tester, 'page a'), LayerSpec.identity);
    });

    testWidgets('a swipe from the right edge drifts the card left', (
      tester,
    ) async {
      await tester.pumpWidget(_app());
      await _openB(tester);
      final gesture = BackGesture(tester);

      await gesture.start(edge: BackGesture.rightEdge);
      await gesture.update(0.4, edge: BackGesture.rightEdge);
      expect(_poseOf(tester, 'page b').offset.dx, lessThan(0));
      await gesture.cancel();
      await tester.pumpAndSettle();
    });

    testWidgets('letting go early settles the page back in place', (
      tester,
    ) async {
      await tester.pumpWidget(_app());
      await _openB(tester);
      final gesture = BackGesture(tester);

      await gesture.start();
      await gesture.update(0.3, y: 400);
      await gesture.cancel();
      await tester.pump(const Duration(milliseconds: 40));
      expect(_poseOf(tester, 'page b').scale, lessThan(1), reason: 'eases');

      await tester.pumpAndSettle();
      expect(find.text('page b'), findsOneWidget);
      expect(_poseOf(tester, 'page b'), LayerSpec.identity);
      expect(find.text('page a'), findsNothing);
    });

    testWidgets('with animations removed, shows no preview and goes back on '
        'release', (tester) async {
      await tester.pumpWidget(_app(reduceMotion: true));
      await _openB(tester);
      final gesture = BackGesture(tester);

      await gesture.start();
      await gesture.update(0.5);
      expect(_poseOf(tester, 'page b'), LayerSpec.identity);
      expect(find.text('page a'), findsNothing);

      await gesture.commit();
      await tester.pumpAndSettle();
      expect(find.text('page b'), findsNothing);
      expect(find.text('page a'), findsOneWidget);
    });

    testWidgets('a page in a hidden navigator does not take the gesture', (
      tester,
    ) async {
      // A hidden tab's top page is still "current" in its own navigator.
      // Only the visible one may be popped by the swipe.
      final hidden = GlobalKey<NavigatorState>();
      final shown = GlobalKey<NavigatorState>();
      Widget nested(GlobalKey<NavigatorState> key, String name) => Navigator(
        key: key,
        onGenerateInitialRoutes:
            (_, _) => [
              MaterialPageRoute<void>(builder: (_) => Text('$name root')),
              MaterialPageRoute<void>(builder: (_) => Text('$name top')),
            ],
      );
      await tester.pumpWidget(
        MaterialApp(
          theme: _theme(),
          home: Stack(
            children: [
              Offstage(
                child: TickerMode(enabled: false, child: nested(hidden, 'h')),
              ),
              nested(shown, 's'),
            ],
          ),
        ),
      );
      await tester.pumpAndSettle();
      final gesture = BackGesture(tester);

      await gesture.start();
      await gesture.update(0.6);
      await gesture.commit();
      await tester.pumpAndSettle();

      expect(shown.currentState!.canPop(), isFalse);
      expect(hidden.currentState!.canPop(), isTrue);
    });

    testWidgets('a page under a dialog does not take the gesture', (
      tester,
    ) async {
      await tester.pumpWidget(_app());
      await _openB(tester);
      unawaited(
        showDialog<void>(
          context: tester.element(find.text('page b')),
          builder: (_) => const AlertDialog(content: Text('dialog')),
        ),
      );
      await tester.pumpAndSettle();
      final gesture = BackGesture(tester);

      await gesture.start();
      await gesture.update(0.5);
      expect(_poseOf(tester, 'page b').scale, 1);
      await gesture.cancel();
      await tester.pumpAndSettle();
      expect(find.text('dialog'), findsOneWidget);
    });
  });
}
