import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/features/dashboard/presentation/widgets/background_watch_line.dart';
import 'package:torcav/features/monitoring/domain/entities/background_finding.dart';

import '../../../../helpers/widget_pump.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  late AppLocalizations l10n;

  setUp(() async {
    l10n = await AppLocalizations.delegate.load(const Locale('en'));
  });

  final night = [
    BackgroundFinding(
      kind: BackgroundFindingKind.internetDown,
      at: DateTime(2026, 11, 9, 2),
    ),
    BackgroundFinding(
      kind: BackgroundFindingKind.internetRestored,
      at: DateTime(2026, 11, 9, 3),
      since: DateTime(2026, 11, 9, 2),
    ),
    BackgroundFinding(
      kind: BackgroundFindingKind.weakSignal,
      at: DateTime(2026, 11, 9, 4),
      rssi: -81,
    ),
  ];

  testWidgets('a quiet night says nothing', (tester) async {
    await pumpAppWidget(tester, const BackgroundWatchLine(findings: []));
    expect(find.text(l10n.bgWatchTitle), findsNothing);
  });

  testWidgets('summarises the night and lists it on tap', (tester) async {
    await pumpAppWidget(
      tester,
      Scaffold(body: BackgroundWatchLine(findings: night)),
    );

    expect(find.text(l10n.bgWatchTitle), findsOneWidget);
    expect(
      find.text('${l10n.bgWatchOutages(1)} · ${l10n.bgWatchWeakSignal(1)}'),
      findsOneWidget,
    );

    await tester.tap(find.text(l10n.bgWatchTitle));
    await tester.pumpAndSettle();
    expect(find.text(l10n.bgWatchSheetTitle), findsOneWidget);
    expect(find.text(l10n.bgFindingInternetDown), findsOneWidget);
    expect(find.text(l10n.bgFindingWeakSignal(-81)), findsOneWidget);
    expect(find.text(l10n.bgWatchCheckNote), findsOneWidget);
  });

  for (final locale in AppLocalizations.supportedLocales) {
    testWidgets('fits 360x780 in ${locale.languageCode}', (tester) async {
      await pumpAppWidget(
        tester,
        Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: BackgroundWatchLine(
              findings: [
                ...night,
                BackgroundFinding(
                  kind: BackgroundFindingKind.dnsFailure,
                  at: DateTime(2026, 11, 9, 5),
                ),
                BackgroundFinding(
                  kind: BackgroundFindingKind.unfamiliarAccessPoint,
                  at: DateTime(2026, 11, 9, 6),
                ),
              ],
            ),
          ),
        ),
        locale: locale,
        surfaceSize: const Size(360, 780),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
    });
  }
}
