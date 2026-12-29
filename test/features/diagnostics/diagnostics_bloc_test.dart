import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/features/diagnostics/domain/services/latest_check.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnostic_findings.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_inputs.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_record.dart';
import 'package:torcav/features/diagnostics/domain/repositories/diagnosis_history_repository.dart';
import 'package:torcav/features/diagnostics/domain/entities/root_cause_category.dart';
import 'package:torcav/features/diagnostics/domain/repositories/diagnostics_repository.dart';
import 'package:torcav/features/diagnostics/domain/services/diagnosis_explainer.dart';
import 'package:torcav/features/diagnostics/domain/usecases/diagnose_usecase.dart';
import 'package:torcav/features/diagnostics/presentation/bloc/diagnostics_bloc.dart';
import 'package:torcav/features/diagnostics/presentation/bloc/diagnostics_event.dart';
import 'package:torcav/features/diagnostics/presentation/bloc/diagnostics_state.dart';
import 'package:torcav/core/network/network_context_type.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_progress.dart';
import 'package:torcav/features/wifi_scan/domain/services/channel_rating_engine.dart';

class _FakeDiagnosticsRepo extends Mock implements DiagnosticsRepository {}

class _MockHistory extends Mock implements DiagnosisHistoryRepository {}

class _FakeDiagnosisRecord extends Fake implements DiagnosisRecord {}

void main() {
  late _FakeDiagnosticsRepo repo;
  late DiagnoseUseCase diagnose;
  late DiagnosisExplainer explainer;
  late _MockHistory history;

  setUpAll(() {
    registerFallbackValue(_FakeDiagnosisRecord());
  });

  setUp(() {
    repo = _FakeDiagnosticsRepo();
    diagnose = DiagnoseUseCase(ChannelRatingEngine());
    explainer = const DiagnosisExplainer();
    history = _MockHistory();
    when(() => history.save(any())).thenAnswer((_) async {});
    when(() => history.latest()).thenAnswer((_) async => null);
  });

  blocTest<DiagnosticsBloc, DiagnosticsState>(
    'walks through running steps and lands on ready',
    build:
        () =>
            DiagnosticsBloc(repo, diagnose, explainer, history, LatestCheck()),
    setUp: () {
      const finalInputs = DiagnosisInputs(
        connectedNetwork: null,
        visibleNetworks: [],
        speedTest: null,
        gatewayPingMs: null,
        dnsBenchmark: null,
        context: NetworkContextType.unknown,
      );
      when(
        () => repo.collectInputs(
          reuseSpeedTestWithin: any(named: 'reuseSpeedTestWithin'),
        ),
      ).thenAnswer(
        (_) => Stream<DiagnosticsProgress>.fromIterable([
          const DiagnosticsProgress(
            step: DiagnosticsStep.signal,
            progress: 0.05,
          ),
          const DiagnosticsProgress(
            step: DiagnosticsStep.speedTest,
            progress: 0.5,
          ),
          const DiagnosticsProgress(
            step: DiagnosticsStep.finalize,
            progress: 1,
            partialInputs: finalInputs,
          ),
        ]),
      );
    },
    act: (bloc) => bloc.add(const DiagnosticsStarted()),
    verify: (bloc) {
      expect(bloc.state.status, DiagnosticsStatus.ready);
      expect(bloc.state.progress, 1);
      expect(bloc.state.result, isNotNull);
      // No probes succeeded → primary cause is healthy fallback.
      expect(bloc.state.result!.primaryCause, RootCauseCategory.healthy);
    },
  );

  blocTest<DiagnosticsBloc, DiagnosticsState>(
    'transitions to failure when repository throws',
    build:
        () =>
            DiagnosticsBloc(repo, diagnose, explainer, history, LatestCheck()),
    setUp: () {
      when(
        () => repo.collectInputs(
          reuseSpeedTestWithin: any(named: 'reuseSpeedTestWithin'),
        ),
      ).thenAnswer(
        (_) => Stream<DiagnosticsProgress>.error(StateError('network down')),
      );
    },
    act: (bloc) => bloc.add(const DiagnosticsStarted()),
    verify: (bloc) {
      expect(bloc.state.status, DiagnosticsStatus.failure);
      expect(bloc.state.errorMessage, contains('network down'));
    },
  );

  blocTest<DiagnosticsBloc, DiagnosticsState>(
    'reset returns the bloc to idle',
    build:
        () =>
            DiagnosticsBloc(repo, diagnose, explainer, history, LatestCheck()),
    seed:
        () => const DiagnosticsState(
          status: DiagnosticsStatus.failure,
          errorMessage: 'boom',
        ),
    act: (bloc) => bloc.add(const DiagnosticsReset()),
    expect: () => [const DiagnosticsState()],
  );

  blocTest<DiagnosticsBloc, DiagnosticsState>(
    'surfaces step findings and the live speed sample while running',
    build:
        () =>
            DiagnosticsBloc(repo, diagnose, explainer, history, LatestCheck()),
    setUp: () {
      when(
        () => repo.collectInputs(
          reuseSpeedTestWithin: any(named: 'reuseSpeedTestWithin'),
        ),
      ).thenAnswer(
        (_) => Stream<DiagnosticsProgress>.fromIterable([
          const DiagnosticsProgress(
            step: DiagnosticsStep.channel,
            progress: 0.15,
            findings: DiagnosticFindings(
              ssid: 'Lab AP',
              rssi: -58,
              channel: 11,
              neighbourCount: 7,
              channelDataAvailable: true,
            ),
          ),
          const DiagnosticsProgress(
            step: DiagnosticsStep.speedTest,
            progress: 0.5,
            findings: DiagnosticFindings(rssi: -58),
            speedSample: SpeedTestProgress(
              phase: SpeedTestPhase.download,
              downloadMbps: 42.8,
              loadedLatencyMs: 68,
            ),
          ),
        ]),
      );
    },
    act: (bloc) => bloc.add(const DiagnosticsStarted()),
    wait: const Duration(milliseconds: 20),
    verify: (bloc) {
      expect(bloc.state.findings.rssi, -58);
      expect(bloc.state.speedSample?.downloadMbps, 42.8);
      expect(bloc.state.speedSample?.loadedLatencyMs, 68);
    },
  );

  blocTest<DiagnosticsBloc, DiagnosticsState>(
    'stopping a run cancels the stream and returns to idle',
    build:
        () =>
            DiagnosticsBloc(repo, diagnose, explainer, history, LatestCheck()),
    setUp: () {
      // Never completes on its own — only the stop event ends this run.
      final controller = StreamController<DiagnosticsProgress>();
      addTearDown(controller.close);
      when(
        () => repo.collectInputs(
          reuseSpeedTestWithin: any(named: 'reuseSpeedTestWithin'),
        ),
      ).thenAnswer((_) => controller.stream);
    },
    act: (bloc) async {
      bloc.add(const DiagnosticsStarted());
      await Future<void>.delayed(const Duration(milliseconds: 10));
      bloc.add(const DiagnosticsStopped());
    },
    wait: const Duration(milliseconds: 20),
    verify: (bloc) {
      expect(bloc.state.status, DiagnosticsStatus.idle);
      expect(bloc.state.progress, 0);
      expect(bloc.state.currentStep, isNull);
    },
  );

  blocTest<DiagnosticsBloc, DiagnosticsState>(
    'persists the finished run so it survives leaving the page',
    build:
        () =>
            DiagnosticsBloc(repo, diagnose, explainer, history, LatestCheck()),
    setUp: () {
      const finalInputs = DiagnosisInputs(
        connectedNetwork: null,
        visibleNetworks: [],
        speedTest: null,
        gatewayPingMs: null,
        dnsBenchmark: null,
        context: NetworkContextType.unknown,
      );
      when(
        () => repo.collectInputs(
          reuseSpeedTestWithin: any(named: 'reuseSpeedTestWithin'),
        ),
      ).thenAnswer(
        (_) => Stream<DiagnosticsProgress>.fromIterable([
          const DiagnosticsProgress(
            step: DiagnosticsStep.finalize,
            progress: 1,
            findings: DiagnosticFindings(ssid: 'Lab AP', rssi: -58),
            partialInputs: finalInputs,
          ),
        ]),
      );
    },
    act: (bloc) => bloc.add(const DiagnosticsStarted()),
    wait: const Duration(milliseconds: 20),
    verify: (bloc) {
      final saved =
          verify(() => history.save(captureAny())).captured.single
              as DiagnosisRecord;
      expect(saved.primaryCause, RootCauseCategory.healthy);
      expect(saved.ssid, 'Lab AP');
      expect(saved.rssi, -58);
      expect(bloc.state.lastRecord, isNotNull);
    },
  );

  blocTest<DiagnosticsBloc, DiagnosticsState>(
    'a storage failure still leaves the verdict on screen',
    build:
        () =>
            DiagnosticsBloc(repo, diagnose, explainer, history, LatestCheck()),
    setUp: () {
      when(() => history.save(any())).thenThrow(StateError('disk full'));
      const finalInputs = DiagnosisInputs(
        connectedNetwork: null,
        visibleNetworks: [],
        speedTest: null,
        gatewayPingMs: null,
        dnsBenchmark: null,
        context: NetworkContextType.unknown,
      );
      when(
        () => repo.collectInputs(
          reuseSpeedTestWithin: any(named: 'reuseSpeedTestWithin'),
        ),
      ).thenAnswer(
        (_) => Stream<DiagnosticsProgress>.fromIterable([
          const DiagnosticsProgress(
            step: DiagnosticsStep.finalize,
            progress: 1,
            partialInputs: finalInputs,
          ),
        ]),
      );
    },
    act: (bloc) => bloc.add(const DiagnosticsStarted()),
    wait: const Duration(milliseconds: 20),
    verify: (bloc) {
      expect(bloc.state.status, DiagnosticsStatus.ready);
      expect(bloc.state.result, isNotNull);
    },
  );

  blocTest<DiagnosticsBloc, DiagnosticsState>(
    'loads the previous run when the page opens',
    build:
        () =>
            DiagnosticsBloc(repo, diagnose, explainer, history, LatestCheck()),
    setUp: () {
      when(() => history.latest()).thenAnswer(
        (_) async => DiagnosisRecord(
          recordedAt: DateTime(2026, 9, 4, 10),
          primaryCause: RootCauseCategory.crowdedChannel,
          primarySeverity: 0.72,
          evidence: const [],
          channel: 11,
        ),
      );
    },
    act: (bloc) => bloc.add(const DiagnosticsHistoryRequested()),
    wait: const Duration(milliseconds: 20),
    verify: (bloc) {
      expect(bloc.state.status, DiagnosticsStatus.idle);
      expect(
        bloc.state.lastRecord?.primaryCause,
        RootCauseCategory.crowdedChannel,
      );
    },
  );

  blocTest<DiagnosticsBloc, DiagnosticsState>(
    'stopping a run keeps the previously stored one',
    build:
        () =>
            DiagnosticsBloc(repo, diagnose, explainer, history, LatestCheck()),
    setUp: () {
      when(() => history.latest()).thenAnswer(
        (_) async => DiagnosisRecord(
          recordedAt: DateTime(2026, 9, 4, 10),
          primaryCause: RootCauseCategory.slowDns,
          primarySeverity: 0.4,
          evidence: const [],
        ),
      );
      final controller = StreamController<DiagnosticsProgress>();
      addTearDown(controller.close);
      when(
        () => repo.collectInputs(
          reuseSpeedTestWithin: any(named: 'reuseSpeedTestWithin'),
        ),
      ).thenAnswer((_) => controller.stream);
    },
    act: (bloc) async {
      bloc.add(const DiagnosticsHistoryRequested());
      await Future<void>.delayed(const Duration(milliseconds: 10));
      bloc.add(const DiagnosticsStarted());
      await Future<void>.delayed(const Duration(milliseconds: 10));
      bloc.add(const DiagnosticsStopped());
    },
    wait: const Duration(milliseconds: 30),
    verify: (bloc) {
      expect(bloc.state.status, DiagnosticsStatus.idle);
      expect(bloc.state.lastRecord?.primaryCause, RootCauseCategory.slowDns);
    },
  );
}
