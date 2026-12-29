import 'package:equatable/equatable.dart';

import '../../../performance/domain/entities/speed_test_result.dart';
import '../../../security/domain/entities/dns_test_result.dart';
import 'package:torcav/core/network/network_context_type.dart';
import '../../../wifi_scan/domain/entities/wifi_network.dart';

/// Bundle of every signal the diagnose use case needs.
///
/// Any field may be null when the corresponding probe was unavailable
/// (offline cellular, scan permission denied, DNS benchmark failed); the
/// use case must degrade gracefully.
class DiagnosisInputs extends Equatable {
  final WifiNetwork? connectedNetwork;
  final List<WifiNetwork> visibleNetworks;
  final SpeedTestResult? speedTest;
  final int? gatewayPingMs;
  final DnsBenchmarkResult? dnsBenchmark;
  final NetworkContextType context;

  /// The user's declared plan download speed, when entered. With it the
  /// ISP rule judges the line against what is paid for, not a fixed floor.
  final double? planMbps;

  /// The phone's current Wi-Fi link rate (Mbps), when the radio reports it.
  /// Tells "your Wi-Fi cannot carry the plan" apart from "the line is slow".
  final int? linkSpeedMbps;

  /// The network's own resolver — the one apps use now. "Slow DNS" is about
  /// this one, and only when [dnsBenchmark]'s winner is clearly faster:
  /// with every resolver slow the line is the delay, not the DNS.
  final DnsBenchmarkResult? systemDns;

  /// Nothing beyond the router answered when it was asked. False also when
  /// it was never checked.
  final bool internetUnreachable;

  const DiagnosisInputs({
    required this.connectedNetwork,
    required this.visibleNetworks,
    required this.speedTest,
    required this.gatewayPingMs,
    required this.dnsBenchmark,
    required this.context,
    this.planMbps,
    this.linkSpeedMbps,
    this.systemDns,
    this.internetUnreachable = false,
  });

  @override
  List<Object?> get props => [
    connectedNetwork,
    visibleNetworks,
    speedTest,
    gatewayPingMs,
    dnsBenchmark,
    context,
    planMbps,
    linkSpeedMbps,
    systemDns,
    internetUnreachable,
  ];
}
