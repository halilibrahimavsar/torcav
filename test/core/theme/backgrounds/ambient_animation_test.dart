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
}
