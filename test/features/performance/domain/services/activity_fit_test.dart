import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_progress.dart';
import 'package:torcav/features/performance/domain/services/activity_fit.dart';

ActivityFit _fit(OnlineActivity activity, SpeedTestProgress result) =>
    const ActivityFitEvaluator()
        .evaluate(result)
        .firstWhere((f) => f.activity == activity);

SpeedTestProgress _result({
  double down = 100,
  double up = 20,
  double latency = 15,
  double loaded = 40,
  double jitter = 3,
  double loss = 0,
}) => SpeedTestProgress(
  phase: SpeedTestPhase.done,
  downloadMbps: down,
  uploadMbps: up,
  latencyMs: latency,
  loadedLatencyMs: loaded,
  jitterMs: jitter,
  packetLoss: loss,
);

void main() {
  test('a good line is fine for everything and gives no reason', () {
    for (final fit in const ActivityFitEvaluator().evaluate(_result())) {
      expect(fit.level, FitLevel.good, reason: fit.activity.name);
      expect(fit.limit, isNull);
    }
  });

  test('a fast line that chokes under load is bad for games, not films', () {
    final r = _result(loaded: 420);
    expect(_fit(OnlineActivity.video4k, r).level, FitLevel.good);
    expect(_fit(OnlineActivity.gaming, r).level, FitLevel.poor);
    expect(_fit(OnlineActivity.gaming, r).limit, FitLimit.latency);
  });

  test('a slow upload shows up in calls, and is named', () {
    final fit = _fit(OnlineActivity.videoCall, _result(up: 1));
    expect(fit.level, FitLevel.poor);
    expect(fit.limit, FitLimit.upload);
  });

  test('an upload that was not measured is not held against the line', () {
    expect(_fit(OnlineActivity.videoCall, _result(up: 0)).level, FitLevel.good);
  });
}
