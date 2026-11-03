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
import 'package:torcav/features/performance/domain/entities/speed_test_result.dart';

import '../../../../helpers/test_harness.dart';
import '../../../../helpers/widget_pump.dart';

class _MockDiagnosticsBloc extends MockBloc<DiagnosticsEvent, DiagnosticsState>
    implements DiagnosticsBloc {}

DiagnosisResult _run(
  RootCauseCategory primary,
  double severity, {
  required double download,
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

    expect(find.text(l10n.fixGuideTitleCrowdedChannel), findsOneWidget);
    expect(find.text(l10n.fixWhatHappened), findsOneWidget);
    expect(find.text(l10n.fixRecommendedChannel(11)), findsOneWidget);
    expect(find.text(l10n.sdCrowdedChannelHowToFix1), findsOneWidget);
    expect(find.text(l10n.fixOpenRouterPage), findsOneWidget);
    expect(find.text(l10n.fixStepsProgress(0, 4)), findsOneWidget);

    await tester.tap(find.text(l10n.sdCrowdedChannelHowToFix1));
    await tester.pump();
    expect(find.text(l10n.fixStepsProgress(1, 4)), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text(l10n.fixHandsOffNote),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text(l10n.fixHandsOffNote), findsOneWidget);
  });

  testWidgets('"done — measure again" starts a new diagnosis', (tester) async {
    await pump(tester);
    await tester.tap(find.text(l10n.fixRecheckCta));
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
    expect(find.textContaining('41 Mbps'), findsOneWidget);
    expect(find.textContaining('86 Mbps'), findsOneWidget);
    expect(find.text(l10n.fixBackToStatus), findsOneWidget);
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
