import 'package:equatable/equatable.dart';

enum CheckedLink { wifi, mobile, other, none }

/// A short run of pings to one place; `null` entries went unanswered.
class PingRun extends Equatable {
  const PingRun(this.rtts);

  static const empty = PingRun([]);

  final List<double?> rtts;

  List<double> get _answered => [
    for (final r in rtts)
      if (r != null) r,
  ]..sort();

  int get answered => _answered.length;
  int get lost => rtts.length - answered;

  double? get medianMs => _at(0.5);
  double? get p95Ms => _at(0.95);

  /// With a dozen samples: late more than once, not one stray.
  double? get p90Ms => _at(0.9);

  /// The first and the second round of a run measured in two.
  (PingRun, PingRun) get halves => (
    PingRun(rtts.sublist(0, rtts.length ~/ 2)),
    PingRun(rtts.sublist(rtts.length ~/ 2)),
  );

  /// How far the bad pings are from the usual one — what a player feels.
  double? get spreadMs {
    final median = medianMs, high = p95Ms;
    return median == null || high == null ? null : high - median;
  }

  double? _at(double share) {
    final sorted = _answered;
    if (sorted.isEmpty) return null;
    final rank = (share * sorted.length).ceil().clamp(1, sorted.length);
    return sorted[rank - 1];
  }

  @override
  List<Object?> get props => [rtts];
}

/// What was measured right before a session.
class LinkCheck extends Equatable {
  const LinkCheck({
    required this.link,
    this.modemDozing = PingRun.empty,
    this.modemAwake = PingRun.empty,
    this.internet = PingRun.empty,
    this.mobile,
    this.frequencyMhz,
    this.phoneMbps = 0,
  });

  final CheckedLink link;

  /// Pings to the modem with the Wi-Fi radio free to save power…
  final PingRun modemDozing;

  /// …and with it kept awake, as during a session.
  final PingRun modemAwake;
  final PingRun internet;

  /// The phone's mobile data, measured beside the Wi-Fi; null when off.
  final PingRun? mobile;
  final int? frequencyMhz;

  /// What the phone's own apps were moving while this was measured.
  final double phoneMbps;

  bool get on24Ghz => frequencyMhz != null && frequencyMhz! < 3000;

  @override
  List<Object?> get props => [
    link,
    modemDozing,
    modemAwake,
    internet,
    mobile,
    frequencyMhz,
    phoneMbps,
  ];
}
