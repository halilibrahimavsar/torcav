import 'package:equatable/equatable.dart';

import '../../../performance/domain/entities/speed_test_progress.dart';
import '../../domain/entities/category_explanation.dart';
import '../../domain/entities/diagnostic_findings.dart';
import '../../domain/entities/diagnosis_result.dart';
import '../../domain/entities/root_cause_category.dart';
import '../../domain/repositories/diagnostics_repository.dart';

enum DiagnosticsStatus { idle, running, ready, failure }

class DiagnosticsState extends Equatable {
  final DiagnosticsStatus status;
  final double progress;
  final DiagnosticsStep? currentStep;
  final DiagnosisResult? result;
  final Map<RootCauseCategory, CategoryExplanation> explanations;
  final String? errorMessage;

  /// Results of the steps finished so far, shown inline while the run
  /// continues.
  final DiagnosticFindings findings;

  /// Latest live speed-test reading. Kept after the speed step ends so the
  /// measured throughput stays on screen for the remaining steps.
  final SpeedTestProgress? speedSample;

  const DiagnosticsState({
    this.status = DiagnosticsStatus.idle,
    this.progress = 0,
    this.currentStep,
    this.result,
    this.explanations = const {},
    this.errorMessage,
    this.findings = const DiagnosticFindings(),
    this.speedSample,
  });

  DiagnosticsState copyWith({
    DiagnosticsStatus? status,
    double? progress,
    DiagnosticsStep? currentStep,
    DiagnosisResult? result,
    Map<RootCauseCategory, CategoryExplanation>? explanations,
    String? errorMessage,
    DiagnosticFindings? findings,
    SpeedTestProgress? speedSample,
  }) {
    return DiagnosticsState(
      status: status ?? this.status,
      progress: progress ?? this.progress,
      currentStep: currentStep ?? this.currentStep,
      result: result ?? this.result,
      explanations: explanations ?? this.explanations,
      errorMessage: errorMessage ?? this.errorMessage,
      findings: findings ?? this.findings,
      speedSample: speedSample ?? this.speedSample,
    );
  }

  @override
  List<Object?> get props => [
    status,
    progress,
    currentStep,
    result,
    explanations,
    errorMessage,
    findings,
    speedSample,
  ];
}
