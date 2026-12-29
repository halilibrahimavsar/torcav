import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/measured_on.dart';
import '../../domain/entities/speed_test_failure.dart';
import '../../domain/entities/speed_test_progress.dart';
import '../../domain/entities/speed_test_result.dart';
import '../../domain/repositories/speed_test_history_repository.dart';
import '../../domain/services/measurement_context_service.dart';
import '../../domain/usecases/run_speed_test_usecase.dart';

// ── Events ──────────────────────────────────────────────────────────────────

abstract class PerformanceEvent extends Equatable {
  const PerformanceEvent();
  @override
  List<Object?> get props => [];
}

class StartSpeedTest extends PerformanceEvent {}

class StopSpeedTest extends PerformanceEvent {}

class _ProgressUpdated extends PerformanceEvent {
  final SpeedTestProgress progress;
  const _ProgressUpdated(this.progress);
  @override
  List<Object?> get props => [progress];
}

class _TestError extends PerformanceEvent {
  final String message;
  final SpeedTestFailureReason reason;
  const _TestError(this.message, this.reason);
  @override
  List<Object?> get props => [message, reason];
}

// ── State ───────────────────────────────────────────────────────────────────

abstract class PerformanceState extends Equatable {
  const PerformanceState();
  @override
  List<Object?> get props => [];
}

class PerformanceInitial extends PerformanceState {}

class PerformanceRunning extends PerformanceState {
  final SpeedTestProgress progress;
  const PerformanceRunning(this.progress);
  @override
  List<Object?> get props => [progress];
}

class PerformanceSuccess extends PerformanceState {
  final SpeedTestProgress result;

  /// The link the test ran over — decides whether the result may be read
  /// against the home plan.
  final MeasuredOn measuredOn;
  const PerformanceSuccess(this.result, {this.measuredOn = MeasuredOn.unknown});
  @override
  List<Object?> get props => [result, measuredOn];
}

class PerformanceFailure extends PerformanceState {
  /// Technical detail, for logs only; the UI words [reason].
  final String message;
  final SpeedTestFailureReason reason;
  const PerformanceFailure(
    this.message, {
    this.reason = SpeedTestFailureReason.offline,
  });
  @override
  List<Object?> get props => [message, reason];
}

// ── BLoC ────────────────────────────────────────────────────────────────────

@injectable
class PerformanceBloc extends Bloc<PerformanceEvent, PerformanceState> {
  final RunSpeedTestUseCase _runSpeedTest;
  final SpeedTestHistoryRepository _history;
  final MeasurementContextService _context;
  StreamSubscription<SpeedTestProgress>? _subscription;

  /// Where the running test is measuring, read when it started.
  Future<MeasuredOn>? _measuredOn;

  PerformanceBloc(this._runSpeedTest, this._history, this._context)
    : super(PerformanceInitial()) {
    on<StartSpeedTest>(_onStart);
    on<StopSpeedTest>(_onStop);
    on<_ProgressUpdated>(_onProgress);
    on<_TestError>(_onError);
  }

  Future<void> _onStart(
    StartSpeedTest event,
    Emitter<PerformanceState> emit,
  ) async {
    await _subscription?.cancel();
    // Read the link as the test starts: that is the line being measured.
    _measuredOn = _context.current();
    emit(const PerformanceRunning(SpeedTestProgress.idle()));

    _subscription = _runSpeedTest().listen(
      (progress) => add(_ProgressUpdated(progress)),
      onError: (Object e) {
        if (isClosed) return;
        add(
          _TestError(
            e.toString(),
            e is SpeedTestFailure ? e.reason : SpeedTestFailureReason.offline,
          ),
        );
      },
    );
  }

  Future<void> _onStop(
    StopSpeedTest event,
    Emitter<PerformanceState> emit,
  ) async {
    await _subscription?.cancel();
    _subscription = null;
    emit(PerformanceInitial());
  }

  Future<void> _onProgress(
    _ProgressUpdated event,
    Emitter<PerformanceState> emit,
  ) async {
    if (event.progress.phase != SpeedTestPhase.done) {
      emit(PerformanceRunning(event.progress));
      return;
    }
    // A run that moved nothing is not a "0 Mbps" result; saving it would
    // lower the plan average and accuse the provider.
    if (event.progress.downloadMbps <= 0) {
      emit(const PerformanceFailure('no data measured'));
      return;
    }
    final measuredOn = await (_measuredOn ?? Future.value(MeasuredOn.unknown));
    emit(PerformanceSuccess(event.progress, measuredOn: measuredOn));
    // Every measured field is persisted. Dropping packetLoss or
    // loadedLatencyMs here would store zeros, and bufferbloat is derived
    // downstream as `loadedLatencyMs - latencyMs` — a zero makes it read as
    // a negative induced latency, i.e. permanently healthy.
    await _history.save(
      SpeedTestResult(
        recordedAt: DateTime.now(),
        latencyMs: event.progress.latencyMs,
        jitterMs: event.progress.jitterMs,
        downloadMbps: event.progress.downloadMbps,
        uploadMbps: event.progress.uploadMbps,
        packetLoss: event.progress.packetLoss,
        loadedLatencyMs: event.progress.loadedLatencyMs,
        measuredOn: measuredOn,
      ),
    );
  }

  void _onError(_TestError event, Emitter<PerformanceState> emit) {
    emit(PerformanceFailure(event.message, reason: event.reason));
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
