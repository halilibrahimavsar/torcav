import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/di/injection.dart';
import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/core/settings/app_settings.dart';
import 'package:torcav/core/settings/app_settings_store.dart';
import 'package:torcav/features/cellular/data/services/connection_snapshot_service.dart';
import 'package:torcav/features/cellular/domain/entities/cellular_status.dart';
import 'package:torcav/features/cellular/presentation/bloc/connection_compare_cubit.dart';
import 'package:torcav/features/performance/domain/entities/measured_on.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_failure.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_progress.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_result.dart';
import 'package:torcav/features/performance/domain/repositories/speed_test_history_repository.dart';
import 'package:torcav/features/performance/domain/services/measurement_context_service.dart';
import 'package:torcav/features/performance/domain/usecases/run_speed_test_usecase.dart';
import 'package:torcav/features/performance/presentation/bloc/performance_bloc.dart';
import 'package:torcav/features/performance/presentation/pages/performance_page.dart';

import '../../../../helpers/widget_pump.dart';

class _MockRun extends Mock implements RunSpeedTestUseCase {}

class _MockHistory extends Mock implements SpeedTestHistoryRepository {}

class _MockContext extends Mock implements MeasurementContextService {}

class _MockLinks extends Mock implements ConnectionSnapshotService {}

class _MockSettings extends Mock implements AppSettingsStore {}

class _FakeResult extends Fake implements SpeedTestResult {}

const _done = SpeedTestProgress(
  phase: SpeedTestPhase.done,
  latencyMs: 18,
  jitterMs: 3,
  downloadMbps: 82.4,
  uploadMbps: 17.6,
  loadedLatencyMs: 45,
  phaseProgress: 1,
);

void main() {
  late _MockRun run;
  late _MockHistory history;
  late _MockContext line;
  late AppSettings settings;

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    registerFallbackValue(_FakeResult());
  });

  setUp(() async {
    await getIt.reset();
    run = _MockRun();
    history = _MockHistory();
    line = _MockContext();
    final store = _MockSettings();
    settings = const AppSettings();
    when(() => store.value).thenAnswer((_) => settings);
    when(() => store.changes).thenAnswer((_) => const Stream.empty());
    when(() => history.save(any())).thenAnswer((_) async {});
    when(
      () => history.getRecent(limit: any(named: 'limit')),
    ).thenAnswer((_) async => []);
    when(() => line.current()).thenAnswer(
      (_) async => const MeasuredOn(link: MeasuredLink.wifi, ssid: 'Home'),
    );
    final links = _MockLinks();
    when(links.cellular).thenAnswer((_) async => CellularStatus.unavailable);
    when(links.wifi).thenAnswer((_) async => null);
    getIt
      ..registerFactory(() => ConnectionCompareCubit(links))
      ..registerSingleton<AppSettingsStore>(store)
      ..registerSingleton<SpeedTestHistoryRepository>(history)
      ..registerSingleton<MeasurementContextService>(line)
      ..registerFactory(() => PerformanceBloc(run, history, line));
  });

  tearDown(getIt.reset);

  Future<void> open(WidgetTester tester, {Locale? locale, Size? size}) =>
      pumpAppWidget(
        tester,
        const PerformancePage(showAppBar: false),
        locale: locale ?? const Locale('en'),
        surfaceSize: size ?? const Size(412, 2400),
      );

  /// Lets a finished stream's `cancel()` complete: its future lives outside
  /// the test's fake clock.
  Future<void> letCancel(WidgetTester tester) => tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 20)),
  );

  testWidgets('one tap measures; the result says what it is enough for', (
    tester,
  ) async {
    when(() => run()).thenAnswer((_) => Stream.value(_done));
    await open(tester);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start'));
    await tester.pumpAndSettle();

    expect(find.text('82.4'), findsOneWidget);
    expect(find.text('What is this enough for?'), findsOneWidget);
    expect(find.byKey(const ValueKey('speed-find-cause')), findsOneWidget);
    // No plan yet, and this is the home line: offered here, where it counts.
    expect(find.byKey(const ValueKey('speed-enter-plan')), findsOneWidget);
  });

  testWidgets('with a plan the verdict is against it', (tester) async {
    settings = const AppSettings(planDownloadMbps: 100);
    when(() => run()).thenAnswer((_) => Stream.value(_done));
    await open(tester);
    await tester.tap(find.text('Start'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('speed-plan-verdict')), findsOneWidget);
    expect(find.byKey(const ValueKey('speed-enter-plan')), findsNothing);
  });

  testWidgets('no internet says so, saves nothing and can be retried', (
    tester,
  ) async {
    when(() => run()).thenAnswer(
      (_) =>
          Stream.error(const SpeedTestFailure(SpeedTestFailureReason.offline)),
    );
    await open(tester);
    await tester.tap(find.text('Start'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('speed-failure-offline')), findsOneWidget);
    verifyNever(() => history.save(any()));

    when(() => run()).thenAnswer((_) => Stream.value(_done));
    await tester.tap(find.text('Retry'));
    await tester.pump();
    await letCancel(tester);
    await tester.pumpAndSettle();
    expect(find.text('82.4'), findsOneWidget);
  });

  testWidgets('a running test can be stopped', (tester) async {
    final running = StreamController<SpeedTestProgress>();
    addTearDown(running.close);
    when(() => run()).thenAnswer((_) => running.stream);
    await open(tester);
    await tester.tap(find.text('Start'));
    await tester.pump();
    running.add(
      const SpeedTestProgress(
        phase: SpeedTestPhase.download,
        liveMbps: 40,
        phaseProgress: 0.2,
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.byKey(const ValueKey('speed-stop')));
    await tester.pump();
    await letCancel(tester);
    await tester.pumpAndSettle();
    expect(find.text('Start'), findsOneWidget);
  });

  testWidgets('mobile data is asked about first', (tester) async {
    when(
      () => line.current(),
    ).thenAnswer((_) async => const MeasuredOn(link: MeasuredLink.mobile));
    await open(tester);
    await tester.tap(find.text('Start'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    verifyNever(() => run());
  });

  testWidgets('the result fits a small phone in every language', (
    tester,
  ) async {
    when(() => run()).thenAnswer((_) => Stream.value(_done));
    for (final locale in AppLocalizations.supportedLocales) {
      await tester.pumpWidget(const SizedBox());
      await open(tester, locale: locale, size: const Size(320, 640));
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.play_arrow_rounded));
      await tester.pumpAndSettle();
      expect(find.text('82.4'), findsOneWidget);
      expect(tester.takeException(), isNull, reason: '$locale');
    }
  });
}
