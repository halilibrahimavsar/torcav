import 'package:equatable/equatable.dart';

import 'measured_on.dart';

class SpeedTestResult extends Equatable {
  final int? id;
  final DateTime recordedAt;
  final double latencyMs;
  final double jitterMs;
  final double downloadMbps;
  final double uploadMbps;
  final double packetLoss;
  final double loadedLatencyMs;

  /// The link the test ran over; see [MeasuredOn.countsForPlan].
  final MeasuredOn measuredOn;

  const SpeedTestResult({
    this.id,
    required this.recordedAt,
    required this.latencyMs,
    required this.jitterMs,
    required this.downloadMbps,
    required this.uploadMbps,
    this.packetLoss = 0,
    this.loadedLatencyMs = 0,
    this.measuredOn = MeasuredOn.unknown,
  });

  SpeedTestResult withMeasuredOn(MeasuredOn measuredOn) => SpeedTestResult(
    id: id,
    recordedAt: recordedAt,
    latencyMs: latencyMs,
    jitterMs: jitterMs,
    downloadMbps: downloadMbps,
    uploadMbps: uploadMbps,
    packetLoss: packetLoss,
    loadedLatencyMs: loadedLatencyMs,
    measuredOn: measuredOn,
  );

  @override
  List<Object?> get props => [
    id,
    recordedAt,
    latencyMs,
    jitterMs,
    downloadMbps,
    uploadMbps,
    packetLoss,
    loadedLatencyMs,
    measuredOn,
  ];
}
