import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/core/theme/widgets/system_buttons_ground.dart';

void main() {
  Future<void> pump(WidgetTester tester, double inset) => tester.pumpWidget(
    MaterialApp(
      theme: ThemeData.light(),
      home: MediaQuery(
        data: MediaQueryData(viewPadding: EdgeInsets.only(bottom: inset)),
        child: const SystemButtonsGround(child: SizedBox.expand()),
      ),
    ),
  );

  final strip = find.descendant(
    of: find.byType(SystemButtonsGround),
    matching: find.byType(ColoredBox),
  );

  testWidgets('three buttons get a ground in the app\'s own theme', (
    tester,
  ) async {
    await pump(tester, 48);
    expect(strip, findsOneWidget);
    expect(tester.getSize(strip).height, 48);
  });

  testWidgets('the gesture bar is left alone', (tester) async {
    await pump(tester, 24);
    expect(strip, findsNothing);
  });
}
