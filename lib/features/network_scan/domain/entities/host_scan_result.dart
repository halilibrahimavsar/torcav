import 'package:equatable/equatable.dart';

import 'lan_exposure_finding.dart';
import 'service_fingerprint.dart';
import 'vulnerability_finding.dart';

class HostScanResult extends Equatable {
  final String ip;
  final String mac;
  final String vendor;
  final String hostName;
  final String osGuess;
  final double latency;
  final List<ServiceFingerprint> services;
  final List<LanExposureFinding> exposureFindings;
  final double exposureScore;
  final String deviceType;
  final bool isGateway;
  final String? netbiosName;
  final bool isSuspicious;
  final bool isAiClassified;

  /// Whether this device's ports were probed. An empty [services] list
  /// means "nothing open" only when this is true.
  final bool portsChecked;

  const HostScanResult({
    required this.ip,
    required this.mac,
    required this.vendor,
    required this.hostName,
    required this.osGuess,
    required this.latency,
    required this.services,
    required this.exposureFindings,
    required this.exposureScore,
    required this.deviceType,
    this.isGateway = false,
    this.netbiosName,
    this.isSuspicious = false,
    this.isAiClassified = false,
    this.portsChecked = false,
  });

  HostScanResult copyWith({
    String? ip,
    String? mac,
    String? vendor,
    String? hostName,
    String? osGuess,
    double? latency,
    List<ServiceFingerprint>? services,
    List<LanExposureFinding>? exposureFindings,
    double? exposureScore,
    String? deviceType,
    bool? isGateway,
    String? netbiosName,
    bool? isSuspicious,
    bool? isAiClassified,
    bool? portsChecked,
  }) {
    return HostScanResult(
      ip: ip ?? this.ip,
      mac: mac ?? this.mac,
      vendor: vendor ?? this.vendor,
      hostName: hostName ?? this.hostName,
      osGuess: osGuess ?? this.osGuess,
      latency: latency ?? this.latency,
      services: services ?? this.services,
      exposureFindings: exposureFindings ?? this.exposureFindings,
      exposureScore: exposureScore ?? this.exposureScore,
      deviceType: deviceType ?? this.deviceType,
      isGateway: isGateway ?? this.isGateway,
      netbiosName: netbiosName ?? this.netbiosName,
      isSuspicious: isSuspicious ?? this.isSuspicious,
      isAiClassified: isAiClassified ?? this.isAiClassified,
      portsChecked: portsChecked ?? this.portsChecked,
    );
  }

  /// What a user's name or type correction can be pinned to: the MAC, or
  /// the device's own network name when the OS hides the MAC (Android
  /// reports all zeros). Null when nothing tells this device from the rest —
  /// pinning a name then would put it on every such device.
  String? get identity {
    if (mac.isNotEmpty && mac != '00:00:00:00:00:00') return mac;
    final name = hostName.trim();
    return name.isEmpty ? null : 'host:$name';
  }

  List<VulnerabilityFinding> get vulnerabilities =>
      exposureFindings.map((finding) => finding.toLegacyFinding()).toList();

  @override
  List<Object?> get props => [
    ip,
    mac,
    vendor,
    hostName,
    osGuess,
    latency,
    services,
    exposureFindings,
    exposureScore,
    deviceType,
    isGateway,
    netbiosName,
    isSuspicious,
    isAiClassified,
    portsChecked,
  ];
}
