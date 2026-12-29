import 'package:equatable/equatable.dart';

/// Where a lag spike came from.
enum LagSide { wifi, line, mobile, unknown }

/// The session as it runs.
class PlaySessionLive extends Equatable {
  const PlaySessionLive({
    required this.appLabel,
    required this.startedAt,
    this.pausedCount = 0,
    this.latencyMs,
    this.side,
    this.offline = false,
    this.onWifi = false,
    this.lowLatency = false,
  });

  final String appLabel;
  final DateTime startedAt;
  final int pausedCount;
  final double? latencyMs;
  final LagSide? side;
  final bool offline;
  final bool lowLatency;
  final bool onWifi;

  @override
  List<Object?> get props => [
    appLabel,
    startedAt,
    pausedCount,
    latencyMs,
    side,
    offline,
    onWifi,
    lowLatency,
  ];
}

/// A finished session.
class PlaySessionSummary extends Equatable {
  const PlaySessionSummary({
    required this.appLabel,
    required this.startedAt,
    required this.endedAt,
    required this.answered,
    this.lost = 0,
    this.medianMs,
    this.p95Ms,
    this.spikes = const {},
    this.pausedCount = 0,
  });

  final String appLabel;
  final DateTime startedAt;
  final DateTime endedAt;
  final int answered;
  final int lost;
  final double? medianMs;
  final double? p95Ms;
  final Map<LagSide, int> spikes;
  final int pausedCount;

  Duration get length => endedAt.difference(startedAt);
  int get totalSpikes => spikes.values.fold(0, (a, b) => a + b);

  @override
  List<Object?> get props => [
    appLabel,
    startedAt,
    endedAt,
    answered,
    lost,
    medianMs,
    p95Ms,
    spikes,
    pausedCount,
  ];
}

/// What Android allows on this phone, asked before a start.
class PlayPreflight extends Equatable {
  const PlayPreflight({
    this.otherVpnActive = false,
    this.canFloat = true,
    this.needsWindow = true,
  });

  final bool otherVpnActive;

  /// The phone supports a floating window.
  final bool canFloat;

  /// Without that window Android lets the Wi-Fi radio doze (Android 14+).
  final bool needsWindow;

  @override
  List<Object?> get props => [otherVpnActive, canFloat, needsWindow];
}
