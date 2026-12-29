import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/features/app_shell/presentation/pages/solve_page.dart';

import '../../../../helpers/test_harness.dart';
import '../../../../helpers/widget_pump.dart';

void main() {
  setUp(() async => setupHarness());
  tearDown(tearDownHarness);

  testWidgets('asks what happened; instruments stay folded until asked', (
    tester,
  ) async {
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    await pumpAppWidget(
      tester,
      const SolvePage(),
      surfaceSize: const Size(360, 1600),
    );
    await tester.pump();

    expect(find.text(l10n.solveTitle), findsOneWidget);
    for (final problem in [
      l10n.solveSlowTitle,
      l10n.solveRoomTitle,
      l10n.solveLagTitle,
      l10n.solveStrangerTitle,
      l10n.solveProviderTitle,
      l10n.solveGuestTitle,
    ]) {
      expect(find.text(problem), findsOneWidget);
    }
    expect(find.text(l10n.toolRawData), findsNothing);

    await tester.tap(find.byKey(const ValueKey('solve-tools')));
    await tester.pump(const Duration(milliseconds: 600));
    for (final tool in [
      l10n.toolSpeedHistory,
      l10n.toolChannels,
      l10n.toolSignalGraph,
      l10n.toolDnsTest,
      l10n.toolNetworkMap,
      l10n.toolRawData,
    ]) {
      expect(find.text(tool), findsOneWidget);
    }
  });

  for (final locale in AppLocalizations.supportedLocales) {
    testWidgets('fits 360 wide at 2x text in ${locale.languageCode}', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        Builder(
          builder:
              (context) => MediaQuery(
                data: MediaQuery.of(
                  context,
                ).copyWith(textScaler: const TextScaler.linear(2)),
                child: const SolvePage(),
              ),
        ),
        locale: locale,
        surfaceSize: const Size(360, 780),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byType(SolvePage), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
