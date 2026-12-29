import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/features/performance/domain/entities/isp_evidence_labels.dart';
import 'package:torcav/features/performance/domain/entities/plan_comparison.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_result.dart';
import 'package:torcav/features/performance/domain/services/isp_evidence_composer.dart';

const _labels = IspEvidenceLabels(
  title: 'TORCAV — EVIDENCE',
  generatedAtLabel: 'Generated',
  planLabel: 'Plan',
  averageLabel: 'Average',
  bestLabel: 'Best',
  percentOfPlan: '42% of plan',
  samplesHeader: 'Measurements',
  disclaimer: 'Note: measured over Wi-Fi.',
);

void main() {
  test('composes a readable evidence text with all sections', () {
    const composer = IspEvidenceComposer();
    final text = composer.compose(
      comparison: const PlanComparison(
        planMbps: 100,
        avgDownloadMbps: 42.3,
        bestDownloadMbps: 55.1,
        sampleCount: 2,
      ),
      samples: [
        SpeedTestResult(
          recordedAt: DateTime(2026, 7, 7, 14, 20),
          latencyMs: 32,
          jitterMs: 4,
          downloadMbps: 41.2,
          uploadMbps: 8.1,
        ),
        SpeedTestResult(
          recordedAt: DateTime(2026, 7, 6, 9, 5),
          latencyMs: 28,
          jitterMs: 3,
          downloadMbps: 43.4,
          uploadMbps: 8.4,
        ),
      ],
      labels: _labels,
      now: DateTime(2026, 7, 7, 15),
    );

    expect(text, contains('TORCAV — EVIDENCE'));
    expect(text, contains('Generated: 2026-07-07 15:00'));
    expect(text, contains('Plan: 100 Mbps'));
    expect(text, contains('Average: 42.3 Mbps (42% of plan)'));
    expect(text, contains('Best: 55.1 Mbps'));
    expect(
      text,
      contains('- 2026-07-07 14:20 — ↓ 41.2 Mbps / ↑ 8.1 Mbps / 32 ms'),
    );
    expect(text, contains('Note: measured over Wi-Fi.'));
  });

  test('adds spread, evening split, server and next steps when labelled', () {
    const composer = IspEvidenceComposer();
    SpeedTestResult at(int hour, double mbps) => SpeedTestResult(
      recordedAt: DateTime(2026, 11, 20, hour),
      latencyMs: 20,
      jitterMs: 2,
      downloadMbps: mbps,
      uploadMbps: 0,
    );
    final text = composer.compose(
      comparison: const PlanComparison(
        planMbps: 100,
        avgDownloadMbps: 50,
        bestDownloadMbps: 80,
        sampleCount: 4,
      ),
      samples: [at(21, 20), at(20, 40), at(10, 60), at(9, 80)],
      labels: IspEvidenceLabels(
        title: 'T',
        generatedAtLabel: 'G',
        planLabel: 'Plan',
        averageLabel: 'Avg',
        bestLabel: 'Best',
        percentOfPlan: '50%',
        samplesHeader: 'Samples',
        disclaimer: 'Note',
        spreadLabel: 'Low / median / high',
        eveningLabel: 'Evening',
        daytimeLabel: 'Day',
        testsCount: (n) => '$n tests',
        serverLine: 'Server: Cloudflare. Not a BTK measurement.',
        nextStepsHeader: 'Next',
        nextSteps: const ['Call the provider', 'Run BTK test'],
      ),
      now: DateTime(2026, 11, 21),
    );

    expect(text, contains('Low / median / high: 20.0 / 50.0 / 80.0 Mbps'));
    expect(
      text,
      contains('Evening: 30.0 Mbps (2 tests) · Day: 70.0 Mbps (2 tests)'),
    );
    expect(text, contains('Server: Cloudflare. Not a BTK measurement.'));
    expect(text, contains('Next:\n1. Call the provider\n2. Run BTK test'));
    // Background probes have no upload leg; it is left out, not shown as 0.
    expect(text, isNot(contains('↑ 0')));
  });

  test('no evening split when every sample is from the same window', () {
    const composer = IspEvidenceComposer();
    final text = composer.compose(
      comparison: const PlanComparison(
        planMbps: 100,
        avgDownloadMbps: 50,
        bestDownloadMbps: 50,
        sampleCount: 1,
      ),
      samples: [
        SpeedTestResult(
          recordedAt: DateTime(2026, 11, 20, 10),
          latencyMs: 20,
          jitterMs: 2,
          downloadMbps: 50,
          uploadMbps: 10,
        ),
      ],
      labels: IspEvidenceLabels(
        title: 'T',
        generatedAtLabel: 'G',
        planLabel: 'Plan',
        averageLabel: 'Avg',
        bestLabel: 'Best',
        percentOfPlan: '50%',
        samplesHeader: 'Samples',
        disclaimer: 'Note',
        eveningLabel: 'Evening',
        daytimeLabel: 'Day',
        testsCount: (n) => '$n tests',
      ),
    );
    expect(text, isNot(contains('Evening')));
  });
}
