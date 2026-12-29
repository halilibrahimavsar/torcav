import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/core/network/network_context_type.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_evidence.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_inputs.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_result.dart';
import 'package:torcav/features/diagnostics/domain/entities/root_cause_category.dart';
import 'package:torcav/features/diagnostics/domain/services/fix_outcome.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_result.dart';

import '../../../../helpers/fixtures.dart';

DiagnosisResult _run(
  RootCauseCategory primary,
  Map<RootCauseCategory, double> severities, {
  double? download,
  bool scanned = true,
}) => DiagnosisResult(
  timestamp: DateTime(2026, 11, 3),
  primaryCause: primary,
  allEvidence: [
    for (final e in severities.entries)
      DiagnosisEvidence(category: e.key, severity: e.value),
  ],
  inputs: DiagnosisInputs(
    connectedNetwork: scanned ? buildWifiNetwork() : null,
    visibleNetworks: scanned ? [buildWifiNetwork()] : const [],
    speedTest:
        download == null
            ? null
            : SpeedTestResult(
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

void main() {
  const evaluator = FixOutcomeEvaluator();
  const target = RootCauseCategory.crowdedChannel;
  final before = _run(target, {target: 0.9}, download: 41);

  test('below the naming floor is fixed', () {
    final c = evaluator.compare(
      target: target,
      before: before,
      after: _run(RootCauseCategory.healthy, {target: 0.2}, download: 86),
    );
    expect(c.outcome, FixOutcome.fixed);
    expect(c.downloadBeforeMbps, 41);
    expect(c.downloadAfterMbps, 86);
    expect(c.primaryAfter, RootCauseCategory.healthy);
  });

  test('a run that could not look does not call the cause fixed', () {
    final c = evaluator.compare(
      target: target,
      before: before,
      after: _run(RootCauseCategory.healthy, {}, scanned: false),
    );
    expect(c.outcome, FixOutcome.notMeasured);
  });

  test('a cause that is no longer observed at all is fixed', () {
    final c = evaluator.compare(
      target: target,
      before: before,
      after: _run(RootCauseCategory.healthy, {}),
    );
    expect(c.outcome, FixOutcome.fixed);
    expect(c.severityAfter, 0);
    expect(c.evidenceAfter, isNull);
  });

  test('a clear drop that is still above the floor is improved', () {
    final c = evaluator.compare(
      target: target,
      before: before,
      after: _run(target, {target: 0.6}),
    );
    expect(c.outcome, FixOutcome.improved);
  });

  test('a drop within run-to-run noise is unchanged', () {
    final c = evaluator.compare(
      target: target,
      before: before,
      after: _run(target, {target: 0.82}),
    );
    expect(c.outcome, FixOutcome.unchanged);
  });

  test('worse is reported as unchanged, never as improved', () {
    final c = evaluator.compare(
      target: target,
      before: _run(target, {target: 0.5}),
      after: _run(target, {target: 0.95}),
    );
    expect(c.outcome, FixOutcome.unchanged);
  });

  test('names the new leading cause so the guide can point at it', () {
    final c = evaluator.compare(
      target: target,
      before: before,
      after: _run(RootCauseCategory.weakSignal, {
        target: 0.1,
        RootCauseCategory.weakSignal: 0.8,
      }),
    );
    expect(c.outcome, FixOutcome.fixed);
    expect(c.primaryAfter, RootCauseCategory.weakSignal);
  });
}
