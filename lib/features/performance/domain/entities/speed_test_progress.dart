import 'package:equatable/equatable.dart';

/// Represents the current phase and live metrics of a speed test.
enum SpeedTestPhase { idle, latency, download, upload, done }

class SpeedTestProgress extends Equatable {
  final SpeedTestPhase phase;
  final double latencyMs;
  final double jitterMs;
  final double downloadMbps;
  final double uploadMbps;
  final double packetLoss;
  final double loadedLatencyMs;

  /// How far the *current* [phase] has progressed, 0..1.
  ///
  /// The download and upload phases each run on a fixed ~10 s budget, so a
  /// caller that only watches [phase] sees nothing move for ten seconds at a
  /// time. This carries the within-phase fraction so a progress bar can
  /// advance continuously. Phases without a time budget report 0.
  final double phaseProgress;

  /// What the line carries right now (last second), while a transfer runs.
  ///
  /// [downloadMbps] / [uploadMbps] are the result so far and barely move
  /// after a few seconds; this is the reading a live gauge follows. 0 when
  /// no transfer is running.
  final double liveMbps;

  const SpeedTestProgress({
    required this.phase,
    this.latencyMs = 0,
    this.jitterMs = 0,
    this.downloadMbps = 0,
    this.uploadMbps = 0,
    this.packetLoss = 0,
    this.loadedLatencyMs = 0,
    this.phaseProgress = 0,
    this.liveMbps = 0,
  });

  const SpeedTestProgress.idle()
    : phase = SpeedTestPhase.idle,
      latencyMs = 0,
      jitterMs = 0,
      downloadMbps = 0,
      uploadMbps = 0,
      packetLoss = 0,
      loadedLatencyMs = 0,
      phaseProgress = 0,
      liveMbps = 0;

  /// The number to show while the test runs: the live reading of the
  /// transfer in progress, or its result so far when there is none.
  double get currentMbps => switch (phase) {
    SpeedTestPhase.upload => liveMbps > 0 ? liveMbps : uploadMbps,
    SpeedTestPhase.download => liveMbps > 0 ? liveMbps : downloadMbps,
    SpeedTestPhase.done => downloadMbps,
    SpeedTestPhase.idle || SpeedTestPhase.latency => 0,
  };

  SpeedTestProgress copyWith({
    SpeedTestPhase? phase,
    double? latencyMs,
    double? jitterMs,
    double? downloadMbps,
    double? uploadMbps,
    double? packetLoss,
    double? loadedLatencyMs,
    double? phaseProgress,
    double? liveMbps,
  }) {
    return SpeedTestProgress(
      phase: phase ?? this.phase,
      latencyMs: latencyMs ?? this.latencyMs,
      jitterMs: jitterMs ?? this.jitterMs,
      downloadMbps: downloadMbps ?? this.downloadMbps,
      uploadMbps: uploadMbps ?? this.uploadMbps,
      packetLoss: packetLoss ?? this.packetLoss,
      loadedLatencyMs: loadedLatencyMs ?? this.loadedLatencyMs,
      phaseProgress: phaseProgress ?? this.phaseProgress,
      liveMbps: liveMbps ?? this.liveMbps,
    );
  }

  @override
  List<Object?> get props => [
    phase,
    latencyMs,
    jitterMs,
    downloadMbps,
    uploadMbps,
    packetLoss,
    loadedLatencyMs,
    phaseProgress,
    liveMbps,
  ];
}
