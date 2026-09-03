import 'package:equatable/equatable.dart';

import 'diagnostic_findings.dart';
import 'diagnosis_evidence.dart';
import 'diagnosis_result.dart';
import 'root_cause_category.dart';

/// A completed diagnosis, in the shape it is stored in.
///
/// [DiagnosisResult] carries live [DiagnosisInputs] — full scan rows, the
/// speed-test object, the DNS benchmark — which is far more than a history
/// row needs. This keeps the verdict, its evidence, and the handful of
/// measurements a later reader actually asks for: what was wrong, how bad, and
/// what the numbers were at the time.
class DiagnosisRecord extends Equatable {
  const DiagnosisRecord({
    this.id,
    required this.recordedAt,
    required this.primaryCause,
    required this.primarySeverity,
    required this.evidence,
    this.ssid,
    this.rssi,
    this.channel,
    this.neighbourCount,
    this.downloadMbps,
    this.uploadMbps,
    this.latencyMs,
    this.loadedLatencyMs,
    this.dnsName,
    this.dnsLatencyMs,
  });

  /// Builds a storable record from a finished run.
  factory DiagnosisRecord.from(
    DiagnosisResult result,
    DiagnosticFindings findings,
  ) {
    final speed = result.inputs.speedTest;
    final primary = result.allEvidence
        .where((e) => e.category == result.primaryCause)
        .fold<double>(0, (max, e) => e.severity > max ? e.severity : max);

    return DiagnosisRecord(
      recordedAt: result.timestamp,
      primaryCause: result.primaryCause,
      primarySeverity: primary,
      evidence: result.allEvidence,
      ssid: findings.ssid,
      rssi: findings.rssi,
      channel: findings.channel,
      neighbourCount: findings.neighbourCount,
      downloadMbps: speed?.downloadMbps,
      uploadMbps: speed?.uploadMbps,
      latencyMs: speed?.latencyMs,
      loadedLatencyMs: speed?.loadedLatencyMs,
      dnsName: findings.dnsName,
      dnsLatencyMs: findings.dnsLatencyMs,
    );
  }

  final int? id;
  final DateTime recordedAt;
  final RootCauseCategory primaryCause;

  /// Severity of the primary cause, 0..1. Stored alongside the category so a
  /// trend can show a problem easing without re-reading the evidence blob.
  final double primarySeverity;

  final List<DiagnosisEvidence> evidence;

  // ── Measurement context at the time of the run ────────────────────────────
  final String? ssid;
  final int? rssi;
  final int? channel;
  final int? neighbourCount;
  final double? downloadMbps;
  final double? uploadMbps;
  final double? latencyMs;
  final double? loadedLatencyMs;
  final String? dnsName;
  final int? dnsLatencyMs;

  /// Induced latency under load — the bufferbloat number — or null when the
  /// run had no speed test to derive it from.
  double? get inducedLatencyMs =>
      (loadedLatencyMs == null || latencyMs == null)
          ? null
          : loadedLatencyMs! - latencyMs!;

  @override
  List<Object?> get props => [
    id,
    recordedAt,
    primaryCause,
    primarySeverity,
    evidence,
    ssid,
    rssi,
    channel,
    neighbourCount,
    downloadMbps,
    uploadMbps,
    latencyMs,
    loadedLatencyMs,
    dnsName,
    dnsLatencyMs,
  ];
}
