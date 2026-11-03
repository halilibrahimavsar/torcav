import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/features/dashboard/domain/services/status_summary_builder.dart';
import 'package:torcav/features/dashboard/presentation/widgets/status_tiles.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_result.dart';
import 'package:torcav/features/security/domain/entities/security_assessment.dart';

import '../../../../helpers/widget_pump.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  const builder = StatusSummaryBuilder();
  late AppLocalizations l10n;

  setUp(() async {
    l10n = await AppLocalizations.delegate.load(const Locale('en'));
  });

  final summary = builder.build(
    isConnected: true,
    rssi: -58,
    lastSpeedTest: SpeedTestResult(
      recordedAt: DateTime(2026, 11, 3),
      latencyMs: 20,
      jitterMs: 2,
      downloadMbps: 41,
      uploadMbps: 9,
    ),
    planMbps: 100,
    connectedAssessment: const SecurityAssessment(
      score: 90,
      status: SecurityStatus.secure,
      evidenceFindings: [],
      riskFactors: [],
    ),
  );

  Future<void> pump(
    WidgetTester tester, {
    bool expert = false,
    Locale locale = const Locale('en'),
    VoidCallback? onTapSpeed,
  }) => pumpAppWidget(
    tester,
    Padding(
      padding: const EdgeInsets.all(20),
      child: StatusTiles(
        summary: summary,
        expert: expert,
        onTapSignal: () {},
        onTapSpeed: onTapSpeed ?? () {},
        onTapSecurity: () {},
      ),
    ),
    locale: locale,
    surfaceSize: const Size(360, 780),
  );

  testWidgets('a newcomer reads words and the plan share', (tester) async {
    await pump(tester);
    expect(find.text(l10n.signalStrong), findsOneWidget);
    expect(find.text(l10n.signalCaptionStrong), findsOneWidget);
    expect(find.text(l10n.speedVeryLow), findsOneWidget);
    expect(find.text(l10n.speedCaptionVsPlan(41)), findsOneWidget);
    expect(find.text(l10n.securityCaptionNoAlerts), findsOneWidget);
    expect(find.text('-58 dBm'), findsNothing);
  });

  testWidgets('the expert view swaps captions for raw values', (tester) async {
    await pump(tester, expert: true);
    expect(find.text('-58 dBm'), findsOneWidget);
    expect(find.text('41 Mbps / 100'), findsOneWidget);
    expect(find.text(l10n.signalCaptionStrong), findsNothing);
  });

  testWidgets('a tile is a button', (tester) async {
    var taps = 0;
    await pump(tester, onTapSpeed: () => taps++);
    await tester.tap(find.text(l10n.speedVeryLow));
    expect(taps, 1);
  });

  for (final locale in AppLocalizations.supportedLocales) {
    testWidgets('three tiles fit 360 wide in ${locale.languageCode}', (
      tester,
    ) async {
      await pump(tester, locale: locale);
      // Kurdish localizations land a frame later; check the drawn tiles.
      await tester.pump();
      expect(find.byType(StatusTiles), findsOneWidget);
      final error = tester.takeException();
      expect(
        error?.toString().contains('overflowed') ?? false,
        isFalse,
        reason: '$error',
      );
    });
  }
}
