import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/core/theme/widgets/plain_row.dart';

import '../../helpers/widget_pump.dart';

void main() {
  testWidgets('a long answer beside a short title is not cut mid-word', (
    tester,
  ) async {
    await pumpAppWidget(
      tester,
      const PlainRow(
        title: 'DNSSEC',
        value: 'Doğrulamıyor',
        trailing: SizedBox(width: 48, height: 48),
      ),
      surfaceSize: const Size(312, 200),
    );

    final oneLine = tester.getSize(find.text('Doğrulamıyor')).height;
    expect(oneLine, lessThan(36));
  });

  testWidgets('a disabled switch row does not react', (tester) async {
    await pumpAppWidget(
      tester,
      const PlainSwitchRow(
        title: 'Hide names',
        subtitle: 'Nothing to hide here',
        value: true,
        onChanged: null,
      ),
      surfaceSize: const Size(312, 200),
    );
    expect(tester.widget<Switch>(find.byType(Switch)).onChanged, isNull);
    await tester.tap(find.text('Hide names'));
    expect(tester.takeException(), isNull);
  });
}
