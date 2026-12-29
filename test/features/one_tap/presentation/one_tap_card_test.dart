import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/di/injection.dart';
import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/core/network/network_context_type.dart';
import 'package:torcav/core/settings/app_settings.dart';
import 'package:torcav/core/settings/app_settings_store.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_evidence.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_inputs.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_result.dart';
import 'package:torcav/features/diagnostics/domain/entities/root_cause_category.dart';
import 'package:torcav/features/one_tap/domain/entities/improvement.dart';
import 'package:torcav/features/one_tap/presentation/bloc/one_tap_cubit.dart';
import 'package:torcav/features/one_tap/presentation/bloc/one_tap_state.dart';
import 'package:torcav/features/one_tap/presentation/widgets/one_tap_card.dart';
import 'package:torcav/features/performance/domain/services/scheduled_speed_probe.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/dns_candidate.dart';
import 'package:torcav/features/ping_stabilizer/domain/services/dns_verdict.dart';
import 'package:torcav/features/ping_stabilizer/presentation/bloc/ping_stabilizer_cubit.dart';
import 'package:torcav/features/ping_stabilizer/presentation/bloc/ping_stabilizer_state.dart';

import '../../../helpers/widget_pump.dart';

class _MockStabilizer extends MockCubit<PingStabilizerState>
    implements PingStabilizerCubit {}

class _MockSettings extends Mock implements AppSettingsStore {}

class _MockProbe extends Mock implements ScheduledSpeedProbe {}

DiagnosisResult _diagnosis(RootCauseCategory cause, {double? plan}) =>
    DiagnosisResult(
      timestamp: DateTime(2026, 12, 22),
      primaryCause: cause,
      allEvidence: [
        if (cause != RootCauseCategory.healthy)
          DiagnosisEvidence(category: cause, severity: 0.8),
      ],
      inputs: DiagnosisInputs(
        connectedNetwork: null,
        visibleNetworks: const [],
        speedTest: null,
        gatewayPingMs: null,
        dnsBenchmark: null,
        context: NetworkContextType.home,
        planMbps: plan,
      ),
    );

void main() {
  late _MockStabilizer stabilizer;
  late _MockSettings store;
  late _MockProbe probe;
  late AppSettings settings;

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    registerFallbackValue(const AppSettings());
  });

  void dns({required double system}) {
    when(() => stabilizer.state).thenReturn(
      PingStabilizerState.initial().copyWith(
        dnsVerdict: DnsVerdict.evaluate(const [
          DnsCandidate(ip: '1.1.1.1', label: 'x', lastRttMs: 12),
        ], system: DnsCandidate(ip: '10.0.0.1', label: 'y', lastRttMs: system)),
      ),
    );
  }

  setUp(() async {
    await getIt.reset();
    stabilizer = _MockStabilizer();
    when(() => stabilizer.refreshDnsVerdict()).thenAnswer((_) async {});
    dns(system: 14);
    settings = const AppSettings(backgroundMonitoringEnabled: true);
    store = _MockSettings();
    when(() => store.value).thenAnswer((_) => settings);
    when(
      () => store.update(any()),
    ).thenAnswer((i) => settings = i.positionalArguments.first as AppSettings);
    probe = _MockProbe();
    when(() => probe.start()).thenAnswer((_) async => true);
    when(() => probe.stop()).thenAnswer((_) async => true);
    getIt
      ..registerSingleton<AppSettingsStore>(store)
      ..registerSingleton<ScheduledSpeedProbe>(probe)
      ..registerSingleton<PingStabilizerCubit>(stabilizer)
      ..registerFactory(() => OneTapCubit(stabilizer, store));
  });

  tearDown(getIt.reset);

  testWidgets('one button does it, says so, and can take it back', (
    tester,
  ) async {
    await pumpAppWidget(
      tester,
      OneTapCard(
        diagnosis: _diagnosis(RootCauseCategory.ispSlow, plan: 100),
        onOpenGuide: (_) {},
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('What Torcav will do'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('one-tap-apply')));
    await tester.pumpAndSettle();
    expect(settings.scheduledSpeedTestEnabled, isTrue);
    expect(find.text('Done'), findsOneWidget);
    expect(find.byKey(const ValueKey('one-tap-apply')), findsNothing);
    // The provider still has to be told; that step stays the user's.
    expect(find.byKey(const ValueKey('one-tap-left-to-you')), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(settings.scheduledSpeedTestEnabled, isFalse);
    expect(find.byKey(const ValueKey('one-tap-apply')), findsOneWidget);
  });

  testWidgets('a refused improvement says so and leaves the button', (
    tester,
  ) async {
    when(() => probe.start()).thenAnswer((_) async => false);
    await pumpAppWidget(
      tester,
      OneTapCard(diagnosis: _diagnosis(RootCauseCategory.ispSlow, plan: 100)),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('one-tap-apply')));
    await tester.pumpAndSettle();
    expect(settings.scheduledSpeedTestEnabled, isFalse);
    expect(find.textContaining('Could not be turned on'), findsOneWidget);
    expect(find.byKey(const ValueKey('one-tap-apply')), findsOneWidget);
  });

  testWidgets('nothing selected: the button has nothing to do', (tester) async {
    await pumpAppWidget(
      tester,
      OneTapCard(diagnosis: _diagnosis(RootCauseCategory.ispSlow, plan: 100)),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();
    final button = tester.widget<ButtonStyleButton>(
      find.byKey(const ValueKey('one-tap-apply')),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('a healthy line with everything on is told so', (tester) async {
    await pumpAppWidget(
      tester,
      OneTapCard(
        diagnosis: _diagnosis(RootCauseCategory.healthy),
        onOpenGuide: (_) => fail('there is no step left'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('nothing left to do'), findsOneWidget);
    expect(find.byKey(const ValueKey('one-tap-left-to-you')), findsNothing);
  });

  testWidgets('slow DNS is not handed back when the phone can fix it', (
    tester,
  ) async {
    dns(system: 90);
    await pumpAppWidget(
      tester,
      OneTapCard(
        diagnosis: _diagnosis(RootCauseCategory.slowDns),
        onOpenGuide: (_) {},
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('90 ms'), findsOneWidget);
    expect(find.byKey(const ValueKey('one-tap-left-to-you')), findsNothing);
    // From what it is to what it will be, never the other way round.
    expect(find.textContaining('in 12 ms instead of 90 ms'), findsOneWidget);
  });

  testWidgets('in a guide it only shows what works on that cause', (
    tester,
  ) async {
    settings = const AppSettings();
    dns(system: 90);
    await pumpAppWidget(
      tester,
      OneTapCard.forCause(
        diagnosis: _diagnosis(RootCauseCategory.crowdedChannel),
        cause: RootCauseCategory.crowdedChannel,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('one-tap-plan')), findsNothing);
    verifyNever(() => stabilizer.refreshDnsVerdict());
  });

  testWidgets('fits a small phone in every language', (tester) async {
    settings = const AppSettings();
    dns(system: 90);
    for (final locale in AppLocalizations.supportedLocales) {
      await pumpAppWidget(
        tester,
        SingleChildScrollView(
          child: OneTapCard(
            key: ValueKey(locale),
            diagnosis: _diagnosis(RootCauseCategory.ispSlow, plan: 100),
            onOpenGuide: (_) {},
          ),
        ),
        locale: locale,
        surfaceSize: const Size(320, 640),
      );
      await tester.pumpAndSettle();
      expect(find.byType(Checkbox), findsNWidgets(3));
      expect(tester.takeException(), isNull, reason: '$locale');
    }
  });

  group('OneTapCubit', () {
    test('one failure does not stop the rest', () async {
      settings = const AppSettings();
      dns(system: 90);
      final cubit = OneTapCubit(stabilizer, store);
      await cubit.prepare(_diagnosis(RootCauseCategory.ispSlow, plan: 100));
      await cubit.apply((kind) async {
        if (kind == ImprovementKind.fasterDns) throw StateError('no vpn');
        return true;
      });
      expect(
        {for (final i in cubit.state.items) i.kind: i.status},
        {
          ImprovementKind.fasterDns: ImprovementStatus.failed,
          ImprovementKind.evidenceProbe: ImprovementStatus.applied,
          ImprovementKind.backgroundWatch: ImprovementStatus.applied,
        },
      );
      await cubit.close();
    });
  });
}
