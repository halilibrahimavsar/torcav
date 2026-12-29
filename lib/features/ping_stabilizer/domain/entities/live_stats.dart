import 'dart:collection';

import 'package:equatable/equatable.dart';

import 'dns_candidate.dart';
import 'jitter_sample.dart';

/// Rolling tunnel statistics for the live view.
///
/// The latency figure is an EWMA (exponentially weighted moving average) of
/// answered probes, which keeps the number from flickering at 1 Hz. Jitter is
/// already smoothed natively (RFC 3550) and is shown as reported. Unanswered
/// probes and offline samples are kept in the window — they are what the
/// "no response" / "no connection" states are read from — but never feed
/// the averages or the chart.
class LiveStats extends Equatable {
  static const int windowSize = 60; // 60 samples ≈ 1 minute @ 1 Hz
  static const double alpha = 0.25; // EWMA smoothing factor

  /// Unanswered probes in a row before the view says "no response".
  static const int noResponseStreak = 3;

  final UnmodifiableListView<JitterSample> samples;
  final double ewmaLatencyMs;

  /// Latest native RFC 3550 jitter of an answered probe.
  final double jitterMs;
  final double lossPct;
  final DnsCandidate? activeDns;

  LiveStats._({
    required List<JitterSample> samples,
    required this.ewmaLatencyMs,
    required this.jitterMs,
    required this.lossPct,
    required this.activeDns,
  }) : samples = UnmodifiableListView(samples);

  factory LiveStats.empty() => LiveStats._(
    samples: const [],
    ewmaLatencyMs: 0,
    jitterMs: 0,
    lossPct: 0,
    activeDns: null,
  );

  LiveStats add(JitterSample s, {DnsCandidate? activeDns}) {
    final next = List<JitterSample>.from(samples)..add(s);
    if (next.length > windowSize) {
      next.removeRange(0, next.length - windowSize);
    }
    final answered = !s.lost && !s.offline;
    final firstAnswer = answered && ewmaLatencyMs == 0;
    final newEwmaLatency =
        !answered
            ? ewmaLatencyMs
            : firstAnswer
            ? s.latencyMs
            : alpha * s.latencyMs + (1 - alpha) * ewmaLatencyMs;

    return LiveStats._(
      samples: next,
      ewmaLatencyMs: newEwmaLatency,
      jitterMs: answered ? s.jitterMs : jitterMs,
      lossPct: s.lossPct,
      activeDns: activeDns ?? this.activeDns,
    );
  }

  /// Answered latencies in the window, oldest first — what the chart draws.
  List<double> get answeredLatencies => [
    for (final s in samples)
      if (!s.lost && !s.offline) s.latencyMs,
  ];

  /// The device has no network right now.
  bool get offline => samples.isNotEmpty && samples.last.offline;

  /// The resolver has stopped answering (but there is a network).
  bool get noResponse {
    if (samples.length < noResponseStreak || offline) return false;
    return samples
        .sublist(samples.length - noResponseStreak)
        .every((s) => s.lost);
  }

  /// Episodes the native engine reports as in progress.
  Set<StabilizerAlertKind> get activeAlerts =>
      samples.isEmpty ? const {} : samples.last.activeAlerts;

  double? get baselineMs => samples.isEmpty ? null : samples.last.baselineMs;

  @override
  List<Object?> get props => [
    samples,
    ewmaLatencyMs,
    jitterMs,
    lossPct,
    activeDns,
  ];
}
