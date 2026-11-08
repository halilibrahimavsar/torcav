import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/core/network/network_context_type.dart';
import 'package:torcav/features/cellular/domain/entities/cellular_status.dart';
import 'package:torcav/features/dashboard/domain/services/status_summary_builder.dart';
import 'package:torcav/features/dashboard/presentation/widgets/status_hero_card.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_evidence.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_inputs.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_result.dart';
import 'package:torcav/features/diagnostics/domain/entities/root_cause_category.dart';

import '../../../../helpers/widget_pump.dart';

DiagnosisResult _diagnosis(
  RootCauseCategory primary,
  List<DiagnosisEvidence> evidence,
) => DiagnosisResult(
  timestamp: DateTime(2026, 11, 3),
  primaryCause: primary,
  allEvidence: evidence,
  inputs: const DiagnosisInputs(
    connectedNetwork: null,
    visibleNetworks: [],
    speedTest: null,
    gatewayPingMs: null,
    dnsBenchmark: null,
    context: NetworkContextType.home,
  ),
);

const _crowded = DiagnosisEvidence(
  category: RootCauseCategory.crowdedChannel,
  severity: 0.9,
  metricKey: 'sdMetricChannel',
  metricParams: {'channel': 6, 'score': '2.1'},
);
const _dns = DiagnosisEvidence(
  category: RootCauseCategory.slowDns,
  severity: 0.5,
);

void expectNoOverflow(WidgetTester tester) {
  final error = tester.takeException();
  if (error == null) return;
  expect(
    error.toString().contains('overflowed'),
    isFalse,
    reason: 'layout overflowed:\n$error',
  );
}

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  const builder = StatusSummaryBuilder();
  late AppLocalizations l10n;

  setUp(() async {
    l10n = await AppLocalizations.delegate.load(const Locale('en'));
  });

  testWidgets('healthy: says so in words and offers a speed test', (
    tester,
  ) async {
    var tested = 0;
    await pumpAppWidget(
      tester,
      StatusHeroCard(
        summary: builder.build(isConnected: true),
        onFix: (_) => fail('a healthy network has nothing to fix'),
        onSpeedTest: () => tested++,
      ),
    );

    expect(find.text(l10n.statusTitleHealthy), findsOneWidget);
    expect(find.text(l10n.statusLevelGood), findsOneWidget);
    await tester.tap(find.text(l10n.statusSpeedTestCta));
    expect(tested, 1);
    expect(find.textContaining('/100'), findsNothing);
  });

  testWidgets('a cause: plain title, evidence, and one action to its guide', (
    tester,
  ) async {
    RootCauseCategory? opened;
    await pumpAppWidget(
      tester,
      StatusHeroCard(
        summary: builder.build(
          isConnected: true,
          diagnosis: _diagnosis(RootCauseCategory.crowdedChannel, [_crowded]),
        ),
        onFix: (c) => opened = c,
        onSpeedTest: () {},
      ),
    );

    expect(find.text(l10n.statusTitleCrowdedChannel), findsOneWidget);
    expect(find.text(l10n.statusLevelProblem), findsOneWidget);
    expect(
      find.text(l10n.statusMeasured(l10n.sdMetricChannel(6, '2.1'))),
      findsOneWidget,
    );
    await tester.tap(find.text(l10n.statusFixCta));
    expect(opened, RootCauseCategory.crowdedChannel);
  });

  testWidgets('minor issues stay folded until asked for, then open a guide', (
    tester,
  ) async {
    RootCauseCategory? opened;
    await pumpAppWidget(
      tester,
      StatusHeroCard(
        summary: builder.build(
          isConnected: true,
          diagnosis: _diagnosis(RootCauseCategory.crowdedChannel, [
            _crowded,
            _dns,
          ]),
        ),
        onFix: (c) => opened = c,
        onSpeedTest: () {},
      ),
    );

    expect(find.text(l10n.statusTitleSlowDns), findsNothing);
    await tester.tap(find.text(l10n.statusOtherIssues(1)));
    await tester.pump();
    expect(find.text(l10n.statusTitleSlowDns), findsOneWidget);
    await tester.tap(find.text(l10n.statusTitleSlowDns));
    expect(opened, RootCauseCategory.slowDns);
  });

  testWidgets('disconnected: no action to take, and says why', (tester) async {
    await pumpAppWidget(
      tester,
      StatusHeroCard(
        summary: builder.build(isConnected: false),
        onFix: (_) {},
        onSpeedTest: () {},
      ),
    );

    expect(find.text(l10n.statusTitleDisconnected), findsOneWidget);
    expect(find.text(l10n.statusFixCta), findsNothing);
    expect(find.text(l10n.statusSpeedTestCta), findsNothing);
  });

  testWidgets('the score appears only when the expert view passes it', (
    tester,
  ) async {
    await pumpAppWidget(
      tester,
      StatusHeroCard(
        summary: builder.build(isConnected: true),
        healthScore: 72,
        onFix: (_) {},
        onSpeedTest: () {},
      ),
    );
    expect(find.text(l10n.statusHealthScore(72)), findsOneWidget);
  });

  testWidgets('on mobile data: names the operator, offers nothing to fix', (
    tester,
  ) async {
    await pumpAppWidget(
      tester,
      StatusHeroCard(
        summary: builder.build(
          isConnected: false,
          mobile: const CellularStatus(
            operatorName: 'Turkcell',
            generation: '4G',
            level: 3,
            mobileDataActive: true,
          ),
        ),
        onFix: (_) => fail('nothing to fix on mobile'),
        onSpeedTest: () {},
      ),
    );

    expect(find.text(l10n.statusTitleMobile), findsOneWidget);
    expect(find.text(l10n.statusBodyMobile('Turkcell · 4G')), findsOneWidget);
    expect(find.text(l10n.statusTitleDisconnected), findsNothing);
    expect(find.text(l10n.statusFixCta), findsNothing);
  });

  testWidgets('says how old the readings behind the verdict are', (
    tester,
  ) async {
    await pumpAppWidget(
      tester,
      StatusHeroCard(
        summary: builder.build(isConnected: true),
        onFix: (_) {},
        onSpeedTest: () {},
        asOf: DateTime.now().subtract(const Duration(minutes: 12)),
      ),
    );
    expect(
      find.text(l10n.statusUpdatedAgo(l10n.timeAgoMinutes(12))),
      findsOneWidget,
    );
  });

  test('a reading under a minute old is "just now"', () {
    final now = DateTime(2026, 11, 9, 12);
    expect(
      StatusHeroCard.agoText(
        l10n,
        now.subtract(const Duration(seconds: 5)),
        now: now,
      ),
      l10n.justNow,
    );
  });

  for (final locale in AppLocalizations.supportedLocales) {
    testWidgets('fits 360x780 in ${locale.languageCode}, issues expanded', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: StatusHeroCard(
            summary: builder.build(
              isConnected: true,
              diagnosis: _diagnosis(RootCauseCategory.ispSlow, [
                const DiagnosisEvidence(
                  category: RootCauseCategory.ispSlow,
                  severity: 0.95,
                  metricKey: 'sdMetricIsp',
                  metricParams: {'download': '12.4', 'phy': '866'},
                ),
                const DiagnosisEvidence(
                  category: RootCauseCategory.bufferbloat,
                  severity: 0.8,
                ),
                const DiagnosisEvidence(
                  category: RootCauseCategory.weakSignal,
                  severity: 0.6,
                ),
                _dns,
              ]),
            ),
            healthScore: 41,
            onFix: (_) {},
            onSpeedTest: () {},
          ),
        ),
        locale: locale,
        surfaceSize: const Size(360, 780),
      );
      // Kurdish has no bundled Material localizations; its fallback loads a
      // frame later, so without this pump the check would see a blank screen.
      await tester.pump();
      expect(find.byType(StatusHeroCard), findsOneWidget);
      expectNoOverflow(tester);
      await tester.tap(find.byType(TextButton).first);
      await tester.pump();
      expectNoOverflow(tester);
    });
  }
}
