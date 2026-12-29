import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/core/network/network_context_type.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_evidence.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_inputs.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_result.dart';
import 'package:torcav/features/diagnostics/domain/entities/root_cause_category.dart';
import 'package:torcav/features/diagnostics/presentation/bloc/diagnostics_bloc.dart';
import 'package:torcav/features/diagnostics/presentation/bloc/diagnostics_event.dart';
import 'package:torcav/features/diagnostics/presentation/bloc/diagnostics_state.dart';
import 'package:torcav/features/diagnostics/presentation/pages/fix_guide_page.dart';
import 'package:torcav/features/diagnostics/presentation/widgets/plan_bars.dart';
import 'package:torcav/features/performance/domain/entities/measured_on.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_result.dart';
import 'package:torcav/features/performance/domain/services/home_line_samples.dart';
import 'package:torcav/features/performance/domain/services/measurement_context_service.dart';

import '../../../../helpers/test_harness.dart';
import '../../../../helpers/widget_pump.dart';

class _MockLine extends Mock implements MeasurementContextService {}

class _MockSamples extends Mock implements HomeLineSamples {}

class _MockDiagnosticsBloc extends MockBloc<DiagnosticsEvent, DiagnosticsState>
    implements DiagnosticsBloc {}

DiagnosisResult _run(
  RootCauseCategory primary,
  double severity, {
  required double download,
  double? planMbps,
}) => DiagnosisResult(
  timestamp: DateTime(2026, 11, 3),
  primaryCause: primary,
  allEvidence: [
    DiagnosisEvidence(
      category: RootCauseCategory.crowdedChannel,
      severity: severity,
      metricKey: 'sdMetricChannel',
      metricParams: {'channel': 6, 'score': severity > 0.5 ? '2.1' : '8.4'},
    ),
  ],
  inputs: DiagnosisInputs(
    connectedNetwork: null,
    visibleNetworks: const [],
    speedTest: SpeedTestResult(
      recordedAt: DateTime(2026, 11, 3),
      latencyMs: 20,
      jitterMs: 2,
      downloadMbps: download,
      uploadMbps: 10,
    ),
    gatewayPingMs: null,
    dnsBenchmark: null,
    context: NetworkContextType.home,
    planMbps: planMbps,
  ),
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
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    registerFallbackValue(const DiagnosticsStarted());
  });

  late _MockDiagnosticsBloc bloc;
  late AppLocalizations l10n;
  final before = _run(RootCauseCategory.crowdedChannel, 0.9, download: 41);
  final after = _run(RootCauseCategory.healthy, 0.1, download: 86);

  setUp(() async {
    await setupHarness();
    bloc = _MockDiagnosticsBloc();
    whenListen(
      bloc,
      const Stream<DiagnosticsState>.empty(),
      initialState: const DiagnosticsState(),
    );
    replaceSingleton<DiagnosticsBloc>(bloc);
    // Re-measuring first asks which link it would run over.
    final line = _MockLine();
    when(
      line.current,
    ).thenAnswer((_) async => const MeasuredOn(link: MeasuredLink.wifi));
    replaceSingleton<MeasurementContextService>(line);
    l10n = await AppLocalizations.delegate.load(const Locale('en'));
  });

  tearDown(tearDownHarness);

  Future<void> pump(
    WidgetTester tester, {
    Locale locale = const Locale('en'),
  }) async {
    await pumpAppWidget(
      tester,
      FixGuidePage(
        category: RootCauseCategory.crowdedChannel,
        before: before,
        gateway: '192.168.1.1',
        recommendedChannel: 11,
      ),
      locale: locale,
      surfaceSize: const Size(360, 780),
    );
    // Kurdish localizations land a frame later; pump until the page is drawn.
    await tester.pump();
    await tester.pump();
  }

  testWidgets('explains, recommends a channel and lists checkable steps', (
    tester,
  ) async {
    await pump(tester);

    // What was found, on the field, instead of a page name.
    expect(find.text(l10n.statusTitleCrowdedChannel), findsOneWidget);
    expect(find.text(l10n.fixRecommendedChannel(11)), findsOneWidget);
    expect(find.text(l10n.sdCrowdedChannelHowToFix1), findsOneWidget);
    expect(find.text(l10n.fixOpenRouterPage), findsOneWidget);
    expect(find.byIcon(Icons.check_rounded), findsNothing);

    await tester.tap(find.text(l10n.sdCrowdedChannelHowToFix1));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byIcon(Icons.check_rounded), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text(l10n.fixHandsOffNote),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text(l10n.fixHandsOffNote), findsOneWidget);
    // "Measure again" stays in reach however far the steps scroll.
    expect(find.text(l10n.fixRecheckCta), findsOneWidget);
  });

  testWidgets('"done — measure again" starts a new diagnosis', (tester) async {
    await pump(tester);
    await tester.tap(find.text(l10n.fixRecheckCta));
    await tester.pump();
    verify(() => bloc.add(const DiagnosticsStarted())).called(1);
  });

  testWidgets('a finished run shows the outcome with before and after', (
    tester,
  ) async {
    whenListen(
      bloc,
      const Stream<DiagnosticsState>.empty(),
      initialState: DiagnosticsState(
        status: DiagnosticsStatus.ready,
        result: after,
      ),
    );
    await pump(tester);

    expect(find.text(l10n.fixResultFixed), findsOneWidget);
    expect(find.text(l10n.fixBefore), findsOneWidget);
    expect(find.text(l10n.fixAfter), findsOneWidget);
    // It worked: no list of further things to try.
    expect(find.text(l10n.guideStepsTitle), findsNothing);
    expect(find.textContaining('41 Mbps'), findsOneWidget);
    expect(find.textContaining('86 Mbps'), findsOneWidget);
    expect(find.text(l10n.fixBackToStatus), findsOneWidget);
  });

  testWidgets('a slow line argues with several results, not one', (
    tester,
  ) async {
    final samples = _MockSamples();
    when(() => samples.recent(limit: any(named: 'limit'))).thenAnswer(
      (_) async => [
        for (final d in [66.0, 71.0, 62.0, 74.0, 59.0])
          SpeedTestResult(
            recordedAt: DateTime(2026, 11, 3),
            latencyMs: 20,
            jitterMs: 2,
            downloadMbps: d,
            uploadMbps: 10,
          ),
      ],
    );
    replaceSingleton<HomeLineSamples>(samples);
    await pumpAppWidget(
      tester,
      FixGuidePage(
        category: RootCauseCategory.ispSlow,
        before: _run(
          RootCauseCategory.ispSlow,
          0.9,
          download: 66,
          planMbps: 100,
        ),
      ),
      surfaceSize: const Size(360, 780),
    );
    await tester.pump();
    await tester.pump();

    expect(find.text(l10n.guidePatternAll(5)), findsOneWidget);
    expect(find.text(l10n.guidePatternBody('74', '66')), findsOneWidget);
    expect(find.byType(PlanBars), findsOneWidget);
    expectNoOverflow(tester);
  });

  for (final locale in AppLocalizations.supportedLocales) {
    testWidgets('fits 360x780 in ${locale.languageCode}, before and after', (
      tester,
    ) async {
      await pump(tester, locale: locale);
      expect(find.byType(ListView), findsOneWidget);
      expectNoOverflow(tester);

      whenListen(
        bloc,
        const Stream<DiagnosticsState>.empty(),
        initialState: DiagnosticsState(
          status: DiagnosticsStatus.ready,
          result: after,
        ),
      );
      await pumpAppWidget(tester, const SizedBox.shrink());
      await pump(tester, locale: locale);
      expectNoOverflow(tester);
    });
  }
}
