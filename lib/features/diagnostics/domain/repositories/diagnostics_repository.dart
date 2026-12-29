import '../../../performance/domain/entities/speed_test_progress.dart';
import '../entities/diagnostic_findings.dart';
import '../entities/diagnosis_inputs.dart';

/// Progress label emitted as the repository walks through its probes.
enum DiagnosticsStep { signal, channel, speedTest, dns, finalize }

class DiagnosticsProgress {
  final DiagnosticsStep step;
  final double progress; // 0..1
  final DiagnosisInputs? partialInputs;

  /// Findings from every step completed so far.
  final DiagnosticFindings findings;

  /// Live speed-test metrics while [step] is [DiagnosticsStep.speedTest].
  ///
  /// The speed test streams a fresh reading every 200 ms; passing it through
  /// lets the diagnosis screen show throughput and loaded latency as they are
  /// measured rather than discarding them and re-showing them at the end.
  final SpeedTestProgress? speedSample;

  const DiagnosticsProgress({
    required this.step,
    required this.progress,
    this.partialInputs,
    this.findings = const DiagnosticFindings(),
    this.speedSample,
  });
}

abstract class DiagnosticsRepository {
  /// Runs every probe and emits progress updates. Last event always carries
  /// the fully-populated [DiagnosisInputs] (with nullable fields where a
  /// probe failed) on a `finalize` step.
  ///
  /// With [reuseSpeedTestWithin], a speed test measured on this connection
  /// within that time stands in for a new one: running it again would cost
  /// the user another 20 seconds and a few hundred megabytes for the same
  /// answer.
  Stream<DiagnosticsProgress> collectInputs({Duration? reuseSpeedTestWithin});
}
