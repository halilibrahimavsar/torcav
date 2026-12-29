import '../entities/speed_test_progress.dart';

/// What people do with a connection.
enum OnlineActivity { video4k, videoCall, gaming, largeFiles }

enum FitLevel { good, limited, poor }

/// What holds an activity back — so the answer is not just "no".
enum FitLimit { download, upload, latency, stability }

class ActivityFit {
  const ActivityFit(this.activity, this.level, [this.limit]);

  final OnlineActivity activity;
  final FitLevel level;

  /// Null when [level] is good.
  final FitLimit? limit;
}

/// Turns a speed test into "what is this enough for?".
///
/// The bars are what the services themselves ask for, rounded up a little:
/// 4K streaming 15–25 Mbps; an HD group call 3–4 Mbps each way; games need
/// almost no bandwidth but a quick and steady answer. They hold for one
/// device at a time, and the card says so.
class ActivityFitEvaluator {
  const ActivityFitEvaluator();

  List<ActivityFit> evaluate(SpeedTestProgress r) {
    // A game or a call suffers from the delay the line has while it is
    // busy, not from its best case.
    final busyMs = r.loadedLatencyMs > 0 ? r.loadedLatencyMs : r.latencyMs;
    final shaky = (r.jitterMs, r.packetLoss);
    return [
      _worst(OnlineActivity.video4k, [
        (_atLeast(r.downloadMbps, 25, 10), FitLimit.download),
      ]),
      _worst(OnlineActivity.videoCall, [
        (_atLeast(r.downloadMbps, 4, 1.5), FitLimit.download),
        // 0 means the upload was not measured, not that there is none.
        if (r.uploadMbps > 0) (_atLeast(r.uploadMbps, 4, 1.5), FitLimit.upload),
        (_atMost(busyMs, 150, 300), FitLimit.latency),
        (_steady(shaky), FitLimit.stability),
      ]),
      _worst(OnlineActivity.gaming, [
        (_atLeast(r.downloadMbps, 5, 2), FitLimit.download),
        (_atMost(r.latencyMs, 50, 100), FitLimit.latency),
        (_atMost(busyMs, 100, 200), FitLimit.latency),
        (_steady(shaky), FitLimit.stability),
      ]),
      _worst(OnlineActivity.largeFiles, [
        (_atLeast(r.downloadMbps, 50, 15), FitLimit.download),
      ]),
    ];
  }

  static FitLevel _atLeast(double v, double good, double limited) =>
      v >= good
          ? FitLevel.good
          : v >= limited
          ? FitLevel.limited
          : FitLevel.poor;

  static FitLevel _atMost(double v, double good, double limited) =>
      v <= good
          ? FitLevel.good
          : v <= limited
          ? FitLevel.limited
          : FitLevel.poor;

  static FitLevel _steady((double, double) jitterAndLoss) {
    final (jitter, loss) = jitterAndLoss;
    if (jitter <= 30 && loss <= 1) return FitLevel.good;
    if (jitter <= 60 && loss <= 3) return FitLevel.limited;
    return FitLevel.poor;
  }

  /// The weakest link decides, and names itself.
  static ActivityFit _worst(
    OnlineActivity activity,
    List<(FitLevel, FitLimit)> checks,
  ) {
    var level = FitLevel.good;
    FitLimit? limit;
    for (final (l, what) in checks) {
      if (l.index > level.index) {
        level = l;
        limit = what;
      }
    }
    return ActivityFit(activity, level, limit);
  }
}
