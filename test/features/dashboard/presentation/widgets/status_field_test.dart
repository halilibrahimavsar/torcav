import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/core/network/network_context_type.dart';
import 'package:torcav/core/theme/state_field_palette.dart';
import 'package:torcav/features/cellular/domain/entities/cellular_status.dart';
import 'package:torcav/features/dashboard/domain/entities/status_summary.dart';
import 'package:torcav/features/dashboard/domain/services/status_summary_builder.dart';
import 'package:torcav/features/dashboard/presentation/status_wording.dart';
import 'package:torcav/features/dashboard/presentation/widgets/status_field.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_evidence.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_inputs.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_result.dart';
import 'package:torcav/features/diagnostics/domain/entities/root_cause_category.dart';
import 'package:torcav/features/diagnostics/domain/repositories/diagnostics_repository.dart';
import 'package:torcav/features/diagnostics/presentation/bloc/diagnostics_state.dart';
import 'package:torcav/features/diagnostics/presentation/extensions/root_cause_labels.dart';
import 'package:torcav/features/performance/domain/entities/measured_on.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_result.dart';
import 'package:torcav/features/security/domain/entities/security_assessment.dart';

import '../../../../helpers/status_field.dart';
import '../../../../helpers/widget_pump.dart';

DiagnosisResult _diagnosis(RootCauseCategory primary) => DiagnosisResult(
  timestamp: DateTime(2026, 11, 3),
  primaryCause: primary,
  allEvidence: [
    if (primary != RootCauseCategory.healthy)
      DiagnosisEvidence(category: primary, severity: 0.9),
  ],
  inputs: const DiagnosisInputs(
    connectedNetwork: null,
    visibleNetworks: [],
    speedTest: null,
    gatewayPingMs: null,
    dnsBenchmark: null,
    context: NetworkContextType.home,
  ),
);

SpeedTestResult _speed(double download) => SpeedTestResult(
  recordedAt: DateTime(2026, 11, 3),
  latencyMs: 20,
  jitterMs: 2,
  downloadMbps: download,
  uploadMbps: 20,
  measuredOn: const MeasuredOn(link: MeasuredLink.wifi),
);

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  const builder = StatusSummaryBuilder();
  late AppLocalizations l10n;

  setUp(() async {
    l10n = await AppLocalizations.delegate.load(const Locale('en'));
  });

  group('the words and the colour', () {
    StatusWording of(StatusSummary s) => StatusWording.of(l10n, s);

    test('never measured is grey and offers to measure, not "good"', () {
      final w = of(builder.build(isConnected: true));
      expect(w.tone, FieldTone.none);
      expect(w.title, l10n.statusTitleNotMeasured);
      expect(w.action, StatusAction.measure);
    });

    test('the plan arriving is green and says how much of it', () {
      final w = of(
        builder.build(
          isConnected: true,
          lastSpeedTest: _speed(94),
          planMbps: 100,
        ),
      );
      expect(w.tone, FieldTone.good);
      expect(w.body, l10n.statusCauseHealthyPlan(94));
    });

    test('a slow line is amber, names the share, opens the guide', () {
      final w = of(
        builder.build(
          isConnected: true,
          diagnosis: _diagnosis(RootCauseCategory.ispSlow),
          lastSpeedTest: _speed(68),
          planMbps: 100,
        ),
      );
      expect(w.tone, FieldTone.slow);
      expect(w.title, l10n.statusTitleIspSlow);
      expect(w.body, l10n.statusCauseIspSlowPlan(68));
      expect(w.action, StatusAction.fixCause);
    });

    test('no internet is the red field', () {
      final w = of(
        builder.build(
          isConnected: true,
          diagnosis: _diagnosis(RootCauseCategory.noInternet),
        ),
      );
      expect(w.tone, FieldTone.off);
    });

    test('an open network leads with its own fix, never green', () {
      final w = of(
        builder.build(
          isConnected: true,
          diagnosis: _diagnosis(RootCauseCategory.healthy),
          connectedAssessment: const SecurityAssessment(
            score: 20,
            status: SecurityStatus.critical,
            evidenceFindings: [],
            riskFactors: [RiskFactor('riskFactorNoEncryption')],
          ),
          context: NetworkContextType.home,
        ),
      );
      expect(w.tone, isNot(FieldTone.good));
      expect(w.title, l10n.statusTitleOpenNetwork);
      expect(w.action, StatusAction.fixSecurity);
    });

    test('off every network there is no button', () {
      final w = of(builder.build(isConnected: false));
      expect(w.title, l10n.statusTitleDisconnected);
      expect(w.action, isNull);
    });

    test('on mobile data it names the operator', () {
      final w = of(
        builder.build(
          isConnected: false,
          mobile: const CellularStatus(
            operatorName: 'Turkcell',
            generation: '4G',
            level: 3,
            mobileDataActive: true,
          ),
        ),
      );
      expect(w.body, contains('Turkcell 4G'));
      expect(w.action, StatusAction.measure);
    });

    test('every cause is amber or red and has something to do', () {
      for (final cause in RootCauseCategory.values) {
        if (cause == RootCauseCategory.healthy) continue;
        final w = of(
          builder.build(isConnected: true, diagnosis: _diagnosis(cause)),
        );
        expect(w.tone, anyOf(FieldTone.slow, FieldTone.off), reason: '$cause');
        expect(w.title, cause.statusTitle(l10n));
        expect(w.action, StatusAction.fixCause);
      }
    });
  });

  testWidgets('the one button does what the wording says', (tester) async {
    StatusAction? done;
    await pumpAppWidget(
      tester,
      SingleChildScrollView(
        child: statusFieldFor(
          builder.build(
            isConnected: true,
            diagnosis: _diagnosis(RootCauseCategory.crowdedChannel),
          ),
          onAction: (a) => done = a,
        ),
      ),
    );
    expect(find.text(l10n.statusTitleCrowdedChannel), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('status-action')));
    expect(done, StatusAction.fixCause);
  });

  testWidgets('tapping half the path opens its numbers, and closes them', (
    tester,
  ) async {
    await pumpAppWidget(
      tester,
      SingleChildScrollView(
        child: statusFieldFor(builder.build(isConnected: true)),
      ),
    );
    expect(find.text('-55 dBm'), findsNothing);
    await tester.tap(find.byKey(const ValueKey('status-leg-radio')));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('-55 dBm'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('status-leg-radio')));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('-55 dBm'), findsNothing);
  });

  testWidgets('while measuring there is no verdict, only a way to stop', (
    tester,
  ) async {
    var stopped = 0;
    await pumpAppWidget(
      tester,
      SingleChildScrollView(
        child: statusFieldFor(
          builder.build(isConnected: true, lastSpeedTest: _speed(94)),
          measuring: true,
          onStop: () => stopped++,
          check: const DiagnosticsState(
            status: DiagnosticsStatus.running,
            currentStep: DiagnosticsStep.signal,
            progress: 0.1,
          ),
        ),
      ),
    );
    expect(find.text(l10n.statusTitleHealthy), findsNothing);
    expect(find.text(l10n.statusRunWifi), findsOneWidget);
    expect(find.byKey(const ValueKey('status-action')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('status-stop')));
    expect(stopped, 1);
  });

  testWidgets('says how old the readings behind the verdict are', (
    tester,
  ) async {
    await pumpAppWidget(
      tester,
      SingleChildScrollView(
        child: statusFieldFor(
          builder.build(isConnected: true),
          asOf: DateTime.now().subtract(const Duration(minutes: 12)),
        ),
      ),
    );
    expect(
      find.text(l10n.statusUpdatedAgo(l10n.timeAgoMinutes(12))),
      findsOneWidget,
    );
  });

  for (final locale in AppLocalizations.supportedLocales) {
    for (final scale in [1.0, 2.0]) {
      testWidgets('fits 360x780 in ${locale.languageCode} at ${scale}x', (
        tester,
      ) async {
        for (final cause in RootCauseCategory.values) {
          await pumpAppWidget(
            tester,
            Builder(
              builder:
                  (context) => MediaQuery(
                    data: MediaQuery.of(
                      context,
                    ).copyWith(textScaler: TextScaler.linear(scale)),
                    child: SingleChildScrollView(
                      child: statusFieldFor(
                        builder.build(
                          isConnected: true,
                          diagnosis: _diagnosis(cause),
                          lastSpeedTest: _speed(68),
                          planMbps: 100,
                        ),
                        asOf: DateTime.now(),
                      ),
                    ),
                  ),
            ),
            locale: locale,
            surfaceSize: const Size(360, 780),
          );
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 600));
          expect(find.byType(StatusField), findsOneWidget);
          expect(tester.takeException(), isNull, reason: '$cause');
        }
      });
    }
  }
}
