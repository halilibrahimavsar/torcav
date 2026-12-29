import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/core/theme/state_field_palette.dart';
import 'package:torcav/core/theme/widgets/guide_layout.dart';

import '../../../helpers/widget_pump.dart';

void main() {
  const size = Size(360, 760);

  Future<double> buttonBottom(
    WidgetTester tester, {
    required double padding,
    required double viewPadding,
  }) async {
    await pumpAppWidget(
      tester,
      MediaQuery(
        data: MediaQueryData(
          size: size,
          padding: EdgeInsets.only(bottom: padding),
          viewPadding: EdgeInsets.only(bottom: viewPadding),
        ),
        child: GuideLayout(
          tone: FieldTone.values.first,
          title: 'Slow line',
          body: 'Your Wi-Fi is fine.',
          footer: FilledButton(onPressed: () {}, child: const Text('Done')),
          children: const [],
        ),
      ),
      surfaceSize: size,
    );
    return tester.getBottomLeft(find.byType(FilledButton)).dy;
  }

  testWidgets('inside a tab the button sits above the tab bar', (tester) async {
    final bottom = await buttonBottom(tester, padding: 120, viewPadding: 48);
    expect(bottom, lessThanOrEqualTo(size.height - 120));
  });

  testWidgets('while a keyboard closes it stays above the system buttons', (
    tester,
  ) async {
    final bottom = await buttonBottom(tester, padding: 0, viewPadding: 48);
    expect(bottom, lessThanOrEqualTo(size.height - 48));
  });
}
