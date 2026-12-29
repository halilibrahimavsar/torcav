import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/category_explanation.dart';
import '../../domain/entities/diagnosis_record.dart';
import '../../domain/entities/root_cause_category.dart';
import '../../domain/repositories/diagnosis_history_repository.dart';
import '../../domain/repositories/diagnostics_repository.dart';
import '../../domain/services/diagnosis_explainer.dart';
import '../../domain/services/latest_check.dart';
import '../../domain/usecases/diagnose_usecase.dart';
import 'diagnostics_event.dart';
import 'diagnostics_state.dart';

@injectable
class DiagnosticsBloc extends Bloc<DiagnosticsEvent, DiagnosticsState> {
  final DiagnosticsRepository _repository;
  final DiagnoseUseCase _diagnose;
  final DiagnosisExplainer _explainer;
  final DiagnosisHistoryRepository _history;
  final LatestCheck _latest;

  StreamSubscription<DiagnosticsProgress>? _subscription;

  DiagnosticsBloc(
    this._repository,
    this._diagnose,
    this._explainer,
    this._history,
    this._latest,
  ) : super(const DiagnosticsState()) {
    on<DiagnosticsStarted>(_onStarted);
    on<DiagnosticsHistoryRequested>(_onHistoryRequested);
    on<DiagnosticsStopped>(_onStopped);
    on<DiagnosticsProgressed>(_onProgressed);
    on<DiagnosticsFailed>(_onFailed);
    on<DiagnosticsReset>(
      (event, emit) => emit(DiagnosticsState(lastRecord: state.lastRecord)),
    );
  }

  Future<void> _onHistoryRequested(
    DiagnosticsHistoryRequested event,
    Emitter<DiagnosticsState> emit,
  ) async {
    try {
      final record = await _history.latest();
      if (record == null || isClosed) return;
      emit(state.copyWith(lastRecord: record));
    } catch (_) {
      // A history read failure only costs the "last run" hint.
    }
  }

  Future<void> _onStarted(
    DiagnosticsStarted event,
    Emitter<DiagnosticsState> emit,
  ) async {
    await _subscription?.cancel();

    emit(
      DiagnosticsState(
        status: DiagnosticsStatus.running,
        currentStep: DiagnosticsStep.signal,
        lastRecord: state.lastRecord,
      ),
    );

    // Progress arrives through events rather than an inline `await for`, so the
    // run holds a cancellable subscription: the user can stop it, and closing
    // the bloc mid-run tears the stream down instead of emitting into a dead
    // emitter.
    _subscription = _repository
        .collectInputs(reuseSpeedTestWithin: event.reuseSpeedTestWithin)
        .listen(
          (progress) {
            if (isClosed) return;
            add(DiagnosticsProgressed(progress));
          },
          onError: (Object e) {
            if (isClosed) return;
            add(DiagnosticsFailed(e.toString()));
          },
        );
  }

  Future<void> _onStopped(
    DiagnosticsStopped event,
    Emitter<DiagnosticsState> emit,
  ) async {
    await _subscription?.cancel();
    _subscription = null;
    emit(DiagnosticsState(lastRecord: state.lastRecord));
  }

  void _onProgressed(
    DiagnosticsProgressed event,
    Emitter<DiagnosticsState> emit,
  ) {
    final progress = event.progress;

    if (progress.step == DiagnosticsStep.finalize &&
        progress.partialInputs != null) {
      final result = _diagnose(progress.partialInputs!);
      final explanations = <RootCauseCategory, CategoryExplanation>{
        for (final ev in result.allEvidence)
          ev.category: _explainer.explain(ev, progress.partialInputs!),
      };
      final record = DiagnosisRecord.from(result, progress.findings);
      _latest.publish(result);
      emit(
        state.copyWith(
          status: DiagnosticsStatus.ready,
          progress: 1,
          currentStep: progress.step,
          result: result,
          explanations: explanations,
          findings: progress.findings,
          lastRecord: record,
        ),
      );
      // Fire-and-forget: the verdict is already on screen, and a storage
      // failure must not turn a finished diagnosis into an error.
      unawaited(_persist(record));
      return;
    }

    emit(
      state.copyWith(
        status: DiagnosticsStatus.running,
        progress: progress.progress,
        currentStep: progress.step,
        findings: progress.findings,
        speedSample: progress.speedSample,
      ),
    );
  }

  Future<void> _persist(DiagnosisRecord record) async {
    try {
      await _history.save(record);
    } catch (_) {
      // Ignored — see the call site.
    }
  }

  void _onFailed(DiagnosticsFailed event, Emitter<DiagnosticsState> emit) {
    emit(
      state.copyWith(
        status: DiagnosticsStatus.failure,
        errorMessage: event.message,
      ),
    );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
