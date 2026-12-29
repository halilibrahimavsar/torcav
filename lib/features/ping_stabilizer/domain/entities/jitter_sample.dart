import 'package:equatable/equatable.dart';

/// Alert episodes the native engine reports as in progress. Same verdict as
/// the notifications it posts, so the in-app cards never disagree with them.
enum StabilizerAlertKind { jitter, loss, latency }

class JitterSample extends Equatable {
  final DateTime ts;

  /// RTT of this probe, or — when [lost] — of the last answered one.
  final double latencyMs;

  /// RFC 3550 smoothed jitter.
  final double jitterMs;
  final double lossPct;

  /// Resolver the native tunnel is currently using. Lets the cubit mirror
  /// auto-DNS switches performed by the native alert engine while the Dart
  /// side was dead or backgrounded. Null on platforms/protocol versions
  /// that don't report it.
  final String? activeDnsIp;

  /// The probe went unanswered.
  final bool lost;

  /// The device had no network at all for this sample.
  final bool offline;

  /// Lowest recent answered RTT on this network, once trusted.
  final double? baselineMs;

  final Set<StabilizerAlertKind> activeAlerts;

  const JitterSample({
    required this.ts,
    required this.latencyMs,
    required this.jitterMs,
    required this.lossPct,
    this.activeDnsIp,
    this.lost = false,
    this.offline = false,
    this.baselineMs,
    this.activeAlerts = const {},
  });

  @override
  List<Object?> get props => [
    ts,
    latencyMs,
    jitterMs,
    lossPct,
    activeDnsIp,
    lost,
    offline,
    baselineMs,
    activeAlerts,
  ];
}
