import 'package:equatable/equatable.dart';

/// What the background check noticed.
enum BackgroundFindingKind {
  /// Wi-Fi was connected but the internet did not answer.
  internetDown,
  internetRestored,

  /// The internet answered by IP but the modem's DNS did not resolve names.
  dnsFailure,
  dnsRestored,

  /// The Wi-Fi signal dropped below the weak line (−75 dBm).
  weakSignal,

  /// The phone joined an access point never seen on that network before
  /// (only with location "all the time").
  unfamiliarAccessPoint,

  /// The number of nearby networks swung by more than half (same condition).
  environmentShift,
}

/// One entry of the background check's log, as the native worker wrote it.
class BackgroundFinding extends Equatable {
  const BackgroundFinding({
    required this.kind,
    required this.at,
    this.since,
    this.rssi,
    this.ssid,
    this.fromCount,
    this.toCount,
  });

  final BackgroundFindingKind kind;

  /// When the check saw it.
  final DateTime at;

  /// For *Restored entries: when the problem was first seen. Both ends are
  /// check times — the real outage started and ended somewhere between
  /// checks, so the UI shows times, never a precise duration.
  final DateTime? since;

  final int? rssi;
  final String? ssid;
  final int? fromCount;
  final int? toCount;

  bool get isProblem => switch (kind) {
    BackgroundFindingKind.internetDown ||
    BackgroundFindingKind.dnsFailure ||
    BackgroundFindingKind.unfamiliarAccessPoint => true,
    _ => false,
  };

  static const _kinds = {
    'internetDown': BackgroundFindingKind.internetDown,
    'internetRestored': BackgroundFindingKind.internetRestored,
    'dnsFailure': BackgroundFindingKind.dnsFailure,
    'dnsRestored': BackgroundFindingKind.dnsRestored,
    'weakSignal': BackgroundFindingKind.weakSignal,
    'unfamiliarAp': BackgroundFindingKind.unfamiliarAccessPoint,
    'envShift': BackgroundFindingKind.environmentShift,
  };

  /// Parses one native/stored entry; null for unknown kinds or bad data.
  static BackgroundFinding? fromJson(Map<Object?, Object?> json) {
    final kind = _kinds[json['kind']];
    final atMs = json['atMs'];
    if (kind == null || atMs is! num) return null;
    final sinceMs = json['sinceMs'];
    return BackgroundFinding(
      kind: kind,
      at: DateTime.fromMillisecondsSinceEpoch(atMs.toInt()),
      since:
          sinceMs is num
              ? DateTime.fromMillisecondsSinceEpoch(sinceMs.toInt())
              : null,
      rssi: (json['rssi'] as num?)?.toInt(),
      ssid: json['ssid'] as String?,
      fromCount: (json['from'] as num?)?.toInt(),
      toCount: (json['to'] as num?)?.toInt(),
    );
  }

  Map<String, Object?> toJson() => {
    'kind': _kinds.entries.firstWhere((e) => e.value == kind).key,
    'atMs': at.millisecondsSinceEpoch,
    if (since != null) 'sinceMs': since!.millisecondsSinceEpoch,
    if (rssi != null) 'rssi': rssi,
    if (ssid != null) 'ssid': ssid,
    if (fromCount != null) 'from': fromCount,
    if (toCount != null) 'to': toCount,
  };

  @override
  List<Object?> get props => [kind, at, since, rssi, ssid, fromCount, toCount];
}

/// What the settings screen can say about the background check.
class BackgroundMonitorStatus extends Equatable {
  const BackgroundMonitorStatus({
    this.lastRunAt,
    this.accessPointWatch = false,
    this.accessPointWatchAvailable = false,
    this.batteryRestricted = false,
  });

  /// When the worker last ran; null if it never has.
  final DateTime? lastRunAt;

  /// Location "all the time" is granted, so the access-point layer runs.
  final bool accessPointWatch;

  /// This build may ask for that permission. The Play release does not
  /// declare it, so the layer is not offered there.
  final bool accessPointWatchAvailable;

  /// Android may delay the checks to save battery.
  final bool batteryRestricted;

  static const unknown = BackgroundMonitorStatus();

  @override
  List<Object?> get props => [
    lastRunAt,
    accessPointWatch,
    accessPointWatchAvailable,
    batteryRestricted,
  ];
}
