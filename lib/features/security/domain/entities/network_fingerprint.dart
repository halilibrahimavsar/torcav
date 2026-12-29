import 'package:equatable/equatable.dart';

import 'package:torcav/features/wifi_scan/domain/entities/wifi_network.dart';

class NetworkFingerprint extends Equatable {
  const NetworkFingerprint({
    required this.ssid,
    required this.bssid,
    required this.security,
    required this.vendor,
    required this.isHidden,
    required this.channel,
    required this.frequency,
    required this.bandLabel,
    this.channelWidthMhz,
    this.wifiStandard,
    this.hasWps,
    this.hasPmf,
    this.apMldMac,
  });

  factory NetworkFingerprint.fromWifiNetwork(WifiNetwork network) {
    return NetworkFingerprint(
      ssid: network.ssid,
      bssid: network.bssid,
      security: network.security.name,
      vendor: network.vendor,
      isHidden: network.isHidden,
      channel: network.channel,
      frequency: network.frequency,
      bandLabel: _bandLabelFor(network.frequency),
      channelWidthMhz: network.channelWidthMhz,
      wifiStandard: network.wifiStandard?.name,
      hasWps: network.hasWps,
      hasPmf: network.hasPmf,
      apMldMac: network.apMldMac,
    );
  }

  factory NetworkFingerprint.fromJson(Map<String, dynamic> json) {
    return NetworkFingerprint(
      ssid: json['ssid'] as String? ?? '',
      bssid: json['bssid'] as String? ?? '',
      security: json['security'] as String? ?? SecurityType.unknown.name,
      vendor: json['vendor'] as String? ?? 'Unknown',
      isHidden: json['isHidden'] as bool? ?? false,
      channel: json['channel'] as int? ?? 0,
      frequency: json['frequency'] as int? ?? 0,
      bandLabel: json['bandLabel'] as String? ?? 'Unknown',
      channelWidthMhz: json['channelWidthMhz'] as int?,
      wifiStandard: json['wifiStandard'] as String?,
      hasWps: json['hasWps'] as bool?,
      hasPmf: json['hasPmf'] as bool?,
      apMldMac: json['apMldMac'] as String?,
    );
  }

  final String ssid;
  final String bssid;
  final String security;
  final String vendor;
  final bool isHidden;
  final int channel;
  final int frequency;
  final String bandLabel;
  final int? channelWidthMhz;
  final String? wifiStandard;
  final bool? hasWps;
  final bool? hasPmf;
  final String? apMldMac;

  Map<String, dynamic> toJson() {
    return {
      'ssid': ssid,
      'bssid': bssid,
      'security': security,
      'vendor': vendor,
      'isHidden': isHidden,
      'channel': channel,
      'frequency': frequency,
      'bandLabel': bandLabel,
      'channelWidthMhz': channelWidthMhz,
      'wifiStandard': wifiStandard,
      'hasWps': hasWps,
      'hasPmf': hasPmf,
      'apMldMac': apMldMac,
    };
  }

  /// Security settings that got weaker since [baseline], measured on the same
  /// radio. Channel, band, width, standard and name visibility move on their
  /// own (auto-channel, firmware updates) and are not security findings.
  List<String> securityRegressionsAgainst(NetworkFingerprint baseline) {
    final changes = <String>[];
    final now = _securityRank(security);
    final then = _securityRank(baseline.security);
    if (now >= 0 && then >= 0 && now < then) changes.add('Security');
    if (baseline.hasWps == false && hasWps == true) changes.add('WPS');
    if (baseline.hasPmf == true && hasPmf == false) changes.add('PMF');
    return changes;
  }

  /// This fingerprint, keeping what [baseline] knew where this scan could not
  /// tell (null is "not reported", not "off").
  NetworkFingerprint filledFrom(NetworkFingerprint baseline) {
    return NetworkFingerprint(
      ssid: ssid,
      bssid: bssid,
      security: _securityRank(security) < 0 ? baseline.security : security,
      vendor: vendor,
      isHidden: isHidden,
      channel: channel,
      frequency: frequency,
      bandLabel: bandLabel,
      channelWidthMhz: channelWidthMhz ?? baseline.channelWidthMhz,
      wifiStandard: wifiStandard ?? baseline.wifiStandard,
      hasWps: hasWps ?? baseline.hasWps,
      hasPmf: hasPmf ?? baseline.hasPmf,
      apMldMac: apMldMac ?? baseline.apMldMac,
    );
  }

  static int _securityRank(String name) => switch (name) {
    'open' => 0,
    'wep' => 1,
    'wpa' => 2,
    'wpa2' => 3,
    'wpa3' => 4,
    _ => -1,
  };

  static String _bandLabelFor(int frequency) {
    if (frequency >= 5925) {
      return '6 GHz';
    }
    if (frequency >= 5000) {
      return '5 GHz';
    }
    if (frequency > 0) {
      return '2.4 GHz';
    }
    return 'Unknown';
  }

  @override
  List<Object?> get props => [
    ssid,
    bssid,
    security,
    vendor,
    isHidden,
    channel,
    frequency,
    bandLabel,
    channelWidthMhz,
    wifiStandard,
    hasWps,
    hasPmf,
    apMldMac,
  ];
}
