import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/features/diagnostics/domain/services/plan_pattern.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_result.dart';

List<SpeedTestResult> _results(List<double> newestFirst) => [
  for (final (i, d) in newestFirst.indexed)
    SpeedTestResult(
      recordedAt: DateTime(2026, 12, 29).subtract(Duration(hours: i)),
      latencyMs: 20,
      jitterMs: 2,
      downloadMbps: d,
      uploadMbps: 10,
    ),
];

void main() {
  test('needs a plan and at least three results', () {
    expect(PlanPattern.of(_results([60, 60, 60]), null), isNull);
    expect(PlanPattern.of(_results([60, 60]), 100), isNull);
  });

  test('counts what fell clearly below the plan, oldest drawn first', () {
    final p = PlanPattern.of(_results([66, 95, 59, 74]), 100)!;
    expect(p.short, 3);
    expect(p.allShort, isFalse);
    expect(p.best, 95);
    expect(p.median, 70);
    expect(p.downloads, [74, 59, 95, 66]);
  });

  test('80 percent of the plan counts as delivered', () {
    expect(PlanPattern.of(_results([80, 80, 79]), 100)!.short, 1);
  });

  test('keeps to the last nine', () {
    final p = PlanPattern.of(_results(List.filled(20, 50)), 100)!;
    expect(p.count, 9);
    expect(p.allShort, isTrue);
  });
}
