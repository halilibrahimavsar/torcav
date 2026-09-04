import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/core/theme/backgrounds/ambient_animation.dart';

class _Ambient extends StatefulWidget {
  const _Ambient();

  @override
  State<_Ambient> createState() => _AmbientState();
}

class _AmbientState extends State<_Ambient>
    with SingleTickerProviderStateMixin, AmbientAnimation {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 4),
  );

  @override
  AnimationController get ambientController => _controller;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => const SizedBox();
}

_AmbientState _stateOf(WidgetTester tester) =>
    tester.state<_AmbientState>(find.byType(_Ambient));

Future<void> _pumpWithMotion(WidgetTester tester, {required bool muted}) async {
  await tester.pumpWidget(
    MediaQuery(
      data: MediaQueryData(disableAnimations: muted),
      child: const Directionality(
        textDirection: TextDirection.ltr,
        child: _Ambient(),
      ),
    ),
  );
}

void main() {
  testWidgets('loops by default', (tester) async {
    await _pumpWithMotion(tester, muted: false);

    expect(_stateOf(tester).ambientController.isAnimating, isTrue);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('never starts when the user has muted motion', (tester) async {
    await _pumpWithMotion(tester, muted: true);

    expect(_stateOf(tester).ambientController.isAnimating, isFalse);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('stops when the preference is turned on mid-life', (
    tester,
  ) async {
    await _pumpWithMotion(tester, muted: false);
    expect(_stateOf(tester).ambientController.isAnimating, isTrue);

    await tester.pump(const Duration(seconds: 1));
    final frozenAt = _stateOf(tester).ambientController.value;

    await _pumpWithMotion(tester, muted: true);

    final controller = _stateOf(tester).ambientController;
    expect(controller.isAnimating, isFalse);
    // Held where it stood: resetting to zero would itself be a visible jump,
    // which is motion from a setting that asked for none.
    expect(controller.value, frozenAt);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('resumes when the preference is turned back off', (tester) async {
    await _pumpWithMotion(tester, muted: true);
    expect(_stateOf(tester).ambientController.isAnimating, isFalse);

    await _pumpWithMotion(tester, muted: false);
    expect(_stateOf(tester).ambientController.isAnimating, isTrue);

    await tester.pumpWidget(const SizedBox());
  });

  test('every looping background routes through the mixin', () {
    // The point of the mixin is that no background can quietly opt out: a new
    // one that calls repeat() itself would ignore the motion preference the
    // same way all nine used to.
    final offenders = <String>[];
    for (final dir in [
      Directory('lib/core/theme/backgrounds'),
      Directory('lib/features/splash/presentation/widgets'),
    ]) {
      for (final entity in dir.listSync()) {
        if (entity is! File || !entity.path.endsWith('.dart')) continue;
        if (entity.path.endsWith('ambient_animation.dart')) continue;
        final source = entity.readAsStringSync();
        if (source.contains('.repeat()') &&
            !source.contains('AmbientAnimation')) {
          offenders.add(entity.path);
        }
      }
    }
    expect(
      offenders,
      isEmpty,
      reason:
          'these loop forever without asking about MediaQuery.disableAnimations '
          '— mix in AmbientAnimation and expose ambientController',
    );
  });

  group('repaint throttling', () {
    test('a step apart is worth redrawing, a fraction of one is not', () {
      // 28-second loop at 10 fps = 280 steps; anything finer than 1/280 of
      // the loop is invisible and the paint is skipped.
      const loop = Duration(seconds: 28);
      const step = 1 / 280;

      expect(ambientProgressAdvanced(0, step, loop), isTrue);
      expect(ambientProgressAdvanced(0, step / 4, loop), isFalse);
      expect(ambientProgressAdvanced(0.5, 0.5 + step, loop), isTrue);
    });

    test('an unchanged value never repaints', () {
      expect(
        ambientProgressAdvanced(0.42, 0.42, const Duration(seconds: 20)),
        isFalse,
      );
    });

    test('the threshold is wall-clock time, not raw progress', () {
      // Progress runs 0..1 over the loop, so the same delta means different
      // amounts of time on different loops: 1/200 of a 10-second loop is
      // 50 ms (below the 100 ms ambient frame, skip) while 1/200 of a
      // 60-second loop is 300 ms (three frames' worth, draw).
      const delta = 1 / 200;

      expect(
        ambientProgressAdvanced(0, delta, const Duration(seconds: 10)),
        isFalse,
      );
      expect(
        ambientProgressAdvanced(0, delta, const Duration(seconds: 60)),
        isTrue,
      );
    });

    test('one ambient frame of movement always draws, on any loop', () {
      for (final seconds in [10, 20, 28, 60]) {
        final loop = Duration(seconds: seconds);
        final oneFrame = 1 / (seconds * kAmbientFramesPerSecond);
        expect(
          ambientProgressAdvanced(0, oneFrame, loop),
          isTrue,
          reason: 'a ${seconds}s loop must redraw once per ambient frame',
        );
      }
    });

    test('a zero-length loop falls back to plain inequality', () {
      expect(ambientProgressAdvanced(0, 0.1, Duration.zero), isTrue);
      expect(ambientProgressAdvanced(0.1, 0.1, Duration.zero), isFalse);
    });

    test('the ambient rate is well below the display rate', () {
      // The whole point: a movement that takes half a minute does not need
      // sixty frames a second.
      expect(kAmbientFramesPerSecond, lessThan(30));
      expect(kAmbientFramesPerSecond, greaterThan(0));
    });

    test('every ambient painter throttles rather than always repainting', () {
      final offenders = <String>[];
      for (final entity in Directory('lib/core/theme/backgrounds').listSync()) {
        if (entity is! File || !entity.path.endsWith('_background.dart')) {
          continue;
        }
        final source = entity.readAsStringSync();
        if (!source.contains('CustomPainter')) continue;
        if (!source.contains('ambientProgressAdvanced')) {
          offenders.add(entity.path);
        }
      }
      expect(
        offenders,
        isEmpty,
        reason:
            'these repaint on every frame — call ambientProgressAdvanced from '
            'shouldRepaint with the loop duration',
      );
    });
  });
}
