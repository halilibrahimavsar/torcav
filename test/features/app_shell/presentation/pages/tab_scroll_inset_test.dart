import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/features/app_shell/presentation/pages/tab_scroll_inset.dart';

Future<double> _insetUnder(WidgetTester tester, EdgeInsets viewPadding) async {
  late double inset;
  await tester.pumpWidget(
    MediaQuery(
      data: MediaQueryData(viewPadding: viewPadding, padding: viewPadding),
      child: Builder(
        builder: (context) {
          inset = TabScrollInset.of(context);
          return const SizedBox();
        },
      ),
    ),
  );
  return inset;
}

void main() {
  testWidgets('clears the bar even with no system inset', (tester) async {
    final inset = await _insetUnder(tester, EdgeInsets.zero);

    expect(
      inset,
      greaterThan(TabScrollInset.barExtent),
      reason: 'the last row must not sit flush against the bar',
    );
  });

  testWidgets('adds the gesture inset on top of the bar', (tester) async {
    // The old hard-coded 100 was below the old floating bar's 84 plus a
    // gesture bar,
    // so the last row hid underneath on exactly these devices.
    const gestureBar = EdgeInsets.only(bottom: 48);

    final withGesture = await _insetUnder(tester, gestureBar);
    final without = await _insetUnder(tester, EdgeInsets.zero);

    expect(withGesture - without, 48);
    expect(withGesture, greaterThan(100));
  });

  test('the bar extent matches what the shell actually draws', () {
    // _NeonBottomBar: docked, 56 content + 8 + 8 padding, no margin.
    expect(TabScrollInset.barExtent, 72);
  });
}
