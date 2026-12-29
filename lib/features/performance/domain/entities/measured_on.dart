import 'package:equatable/equatable.dart';

import '../../../../core/network/network_context_type.dart';

/// The kind of link a speed test ran over.
enum MeasuredLink {
  wifi,
  mobile,
  ethernet,

  /// Not recorded: results saved before the app kept this (database v10 and
  /// earlier), or the link could not be read.
  unknown;

  /// Storage key; stable across renames of the enum values.
  String get key => name;

  static MeasuredLink fromKey(String? key) => switch (key) {
    'wifi' => MeasuredLink.wifi,
    'mobile' => MeasuredLink.mobile,
    'ethernet' => MeasuredLink.ethernet,
    _ => MeasuredLink.unknown,
  };
}

/// Where a speed test was measured: the link, and for Wi-Fi the network and
/// how good the radio link was, for mobile data the operator and generation.
///
/// A measurement only means something against the line it ran over. The
/// declared plan is the *home* fixed line: a result over mobile data, or on
/// a café's Wi-Fi, says nothing about it — counting one would let a single
/// 4G test make the home line look slow (or fast) and would put numbers in
/// an ISP complaint that the ISP rightly rejects.
class MeasuredOn extends Equatable {
  const MeasuredOn({
    required this.link,
    this.ssid,
    this.bssid,
    this.rssi,
    this.linkSpeedMbps,
    this.context,
    this.carrier,
    this.generation,
  });

  static const MeasuredOn unknown = MeasuredOn(link: MeasuredLink.unknown);

  final MeasuredLink link;

  /// Wi-Fi network name; null when Android hid it (no location permission).
  final String? ssid;
  final String? bssid;

  /// Wi-Fi signal at the time, dBm.
  final int? rssi;

  /// Wi-Fi link rate at the time — the ceiling the radio could carry.
  final int? linkSpeedMbps;

  /// Home / public / guest, as known when the test ran.
  final NetworkContextType? context;

  /// Mobile operator, e.g. "Turkcell".
  final String? carrier;

  /// Mobile generation, e.g. "4G", "5G".
  final String? generation;

  bool get isMobile => link == MeasuredLink.mobile;

  /// Wi-Fi or cable: the fixed line behind the router.
  bool get isFixedLine =>
      link == MeasuredLink.wifi || link == MeasuredLink.ethernet;

  /// Whether this result may be held against the declared home plan.
  ///
  /// [contextOverride] is the user's later correction for this network
  /// ("this is my home network"), which outranks what was known at the time.
  bool countsForPlan({NetworkContextType? contextOverride}) {
    if (!isFixedLine) return false;
    final effective = contextOverride ?? context;
    return effective != NetworkContextType.public &&
        effective != NetworkContextType.guest;
  }

  /// Whether this result was measured on the network identified by
  /// [bssid] / [ssid] — the one the phone is on now.
  ///
  /// The name counts as well as the access point: a dual-band router or a
  /// mesh answers on several BSSIDs under one network name.
  bool isSameWifi({String? bssid, String? ssid}) {
    if (link != MeasuredLink.wifi) return false;
    final mine = this.bssid;
    if (bssid != null &&
        mine != null &&
        bssid.toLowerCase() == mine.toLowerCase()) {
      return true;
    }
    return ssid != null && ssid.isNotEmpty && ssid == this.ssid;
  }

  @override
  List<Object?> get props => [
    link,
    ssid,
    bssid,
    rssi,
    linkSpeedMbps,
    context,
    carrier,
    generation,
  ];
}
