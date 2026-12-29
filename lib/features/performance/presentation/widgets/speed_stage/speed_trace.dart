import '../../../domain/entities/speed_test_progress.dart';

/// One reading on the ribbon: [at] is the position in the transfer, 0..1.
typedef TracePoint = ({double at, double mbps});

/// The readings of one run, kept while the test goes on.
class SpeedTrace {
  const SpeedTrace({this.download = const [], this.upload = const []});

  final List<TracePoint> download;
  final List<TracePoint> upload;

  bool get isEmpty => download.isEmpty && upload.isEmpty;

  double get peak =>
      [...download, ...upload].fold(0, (max, p) => p.mbps > max ? p.mbps : max);

  /// How far the run has come on the ribbon: the download fills the first
  /// half, the upload the second.
  double get head {
    if (upload.isNotEmpty) return 0.5 + upload.last.at / 2;
    if (download.isNotEmpty) return download.last.at / 2;
    return 0;
  }

  /// This trace with [p] added. A new run starts an empty one.
  SpeedTrace following(SpeedTestProgress p) {
    switch (p.phase) {
      case SpeedTestPhase.idle:
      case SpeedTestPhase.latency:
        return isEmpty ? this : const SpeedTrace();
      case SpeedTestPhase.download:
        return SpeedTrace(download: _added(download, p));
      case SpeedTestPhase.upload:
        return SpeedTrace(download: download, upload: _added(upload, p));
      case SpeedTestPhase.done:
        return this;
    }
  }

  static List<TracePoint> _added(List<TracePoint> points, SpeedTestProgress p) {
    final at = p.phaseProgress.clamp(0.0, 1.0);
    if (points.isNotEmpty && at <= points.last.at) return points;
    // The first tick of a phase carries no reading yet.
    if (points.isEmpty && p.liveMbps <= 0) return points;
    return [...points, (at: at, mbps: p.liveMbps)];
  }
}
