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

  testWidgets('clears a taller bar when the text is enlarged', (tester) async {
    Future<double> at(double scale) async {
      late double inset;
      await tester.pumpWidget(
        MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(scale)),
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

    final normal = await at(1);
    expect(await at(1.3), greaterThan(normal));
    // Labels stop growing, so the bar does too.
    expect(await at(3), await at(TabScrollInset.maxLabelScale));
  });

  test('the bar extent matches what the shell actually draws', () {
    // _BottomBar: docked, 56 content + 8 + 8 padding, no margin.
    expect(TabScrollInset.barExtent, 72);
  });

  // The shell's scaffold hands its body the bar's height as padding and
  // zeroes the view padding; the last row used to end up behind the bar on
  // phones with three system buttons.
  testWidgets('clears the bar inside the shell on a phone with buttons', (
    tester,
  ) async {
    late double inset;
    const buttons = EdgeInsets.only(bottom: 48);
    const bar = TabScrollInset.barHeight + 48;
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(360, 760),
          padding: buttons,
          viewPadding: buttons,
        ),
        child: MaterialApp(
          home: Scaffold(
            extendBody: true,
            bottomNavigationBar: const SizedBox(height: bar),
            body: Builder(
              builder: (context) {
                inset = TabScrollInset.of(context);
                return const SizedBox();
              },
            ),
          ),
        ),
      ),
    );
    expect(inset, greaterThan(bar));
  });
}
