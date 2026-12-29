import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../cellular/domain/entities/cellular_status.dart';
import '../../../monitoring/domain/entities/background_finding.dart';
import '../../../diagnostics/domain/entities/diagnosis_result.dart';
import '../../../diagnostics/domain/entities/network_health_score.dart';
import '../../../performance/domain/entities/speed_test_result.dart';
import 'package:torcav/core/network/network_context_type.dart';
import '../../../security/domain/entities/security_assessment.dart';
import '../../../security/domain/entities/security_event.dart';
import '../../../wifi_scan/domain/entities/channel_rating.dart';
import '../../../wifi_scan/domain/entities/scan_snapshot.dart';

sealed class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object?> get props => [];
}

class DashboardInitial extends DashboardState {
  const DashboardInitial();
}

class DashboardLoading extends DashboardState {
  const DashboardLoading();
}

class DashboardSuccess extends DashboardState {
  final String ssid;
  final String ip;
  final String gateway;

  /// True when the device is on a network (IP/gateway/BSSID present), even
  /// if Android hides the SSID because location permission is missing.
  final bool isConnected;

  /// True when connected but the SSID is hidden and granting location
  /// permission would reveal it.
  final bool needsLocationForSsid;
  final int networkCount;

  /// The connected network's score; null when it was not assessed.
  final int? securityScore;
  final int? signalQualityPct;
  final int threatCount;
  final int newNetworkCount;
  final ChannelRating? bestChannel;
  final int? currentChannel;
  final List<ChannelRating> channelRatings;

  /// Weakest assessment among every visible network — neighbours included.
  /// Kept for the expert view; the Status screen judges [connectedAssessment].

  /// Assessment of the network the user is actually on, when it was found in
  /// the scan.
  final SecurityAssessment? connectedAssessment;

  /// Live RSSI of the connected network (dBm), when the platform reports it.
  final int? connectedRssi;
  final NetworkContextType? connectedContext;
  final String? connectedBssid;
  final List<int> scoreHistory;
  final List<int> rssiHistory;
  final List<SecurityEvent> recentEvents;
  final List<ScanSnapshot> recentSnapshots;
  final SpeedTestResult? lastSpeedTest;
  final NetworkHealthScore? networkHealthScore;
  final DiagnosisResult? diagnosis;

  /// When the Wi-Fi scan behind the verdict was taken; null when there is
  /// none. Shown on the hero so old data never passes for live.
  final DateTime? scannedAt;

  /// When [connectedRssi] was last read from the radio.
  final DateTime? signalAt;

  /// The mobile link, read when the phone is not on Wi-Fi.
  final CellularStatus? mobile;

  /// What the background check logged in the last day, oldest first.
  final List<BackgroundFinding> backgroundFindings;

  /// Raw readings behind the two halves of the path; the last two only after
  /// a full check on this network.
  final int? linkSpeedMbps;
  final int? frequency;
  final int? gatewayPingMs;
  final int? dnsLatencyMs;

  const DashboardSuccess({
    required this.ssid,
    required this.ip,
    required this.gateway,
    this.isConnected = false,
    this.needsLocationForSsid = false,
    required this.networkCount,
    this.securityScore,
    this.signalQualityPct,
    required this.threatCount,
    required this.newNetworkCount,
    this.bestChannel,
    this.currentChannel,
    required this.channelRatings,
    this.connectedAssessment,
    this.connectedRssi,
    this.connectedContext,
    this.connectedBssid,
    required this.scoreHistory,
    required this.rssiHistory,
    required this.recentEvents,
    required this.recentSnapshots,
    this.lastSpeedTest,
    this.networkHealthScore,
    this.diagnosis,
    this.scannedAt,
    this.signalAt,
    this.mobile,
    this.backgroundFindings = const [],
    this.linkSpeedMbps,
    this.frequency,
    this.gatewayPingMs,
    this.dnsLatencyMs,
  });

  /// True when the phone is on mobile data instead of Wi-Fi.
  bool get onMobileData => !isConnected && (mobile?.mobileDataActive ?? false);

  /// The newest reading behind what the screen shows.
  DateTime? get dataAsOf {
    final a = scannedAt;
    final b = signalAt;
    if (a == null) return b;
    if (b == null) return a;
    return a.isAfter(b) ? a : b;
  }

  /// A fresh radio reading between full reloads: only the signal moves.
  DashboardSuccess withLiveSignal({
    required int rssi,
    required int qualityPct,
    required List<int> rssiHistory,
    required DateTime at,
  }) {
    return DashboardSuccess(
      ssid: ssid,
      ip: ip,
      gateway: gateway,
      isConnected: isConnected,
      needsLocationForSsid: needsLocationForSsid,
      networkCount: networkCount,
      securityScore: securityScore,
      signalQualityPct: qualityPct,
      threatCount: threatCount,
      newNetworkCount: newNetworkCount,
      bestChannel: bestChannel,
      currentChannel: currentChannel,
      channelRatings: channelRatings,
      connectedAssessment: connectedAssessment,
      connectedRssi: rssi,
      connectedContext: connectedContext,
      connectedBssid: connectedBssid,
      scoreHistory: scoreHistory,
      rssiHistory: rssiHistory,
      recentEvents: recentEvents,
      recentSnapshots: recentSnapshots,
      lastSpeedTest: lastSpeedTest,
      networkHealthScore: networkHealthScore,
      diagnosis: diagnosis,
      scannedAt: scannedAt,
      signalAt: at,
      mobile: mobile,
      backgroundFindings: backgroundFindings,
      linkSpeedMbps: linkSpeedMbps,
      frequency: frequency,
      gatewayPingMs: gatewayPingMs,
      dnsLatencyMs: dnsLatencyMs,
    );
  }

  @override
  List<Object?> get props => [
    ssid,
    ip,
    gateway,
    isConnected,
    needsLocationForSsid,
    networkCount,
    securityScore,
    signalQualityPct,
    threatCount,
    newNetworkCount,
    bestChannel,
    currentChannel,
    channelRatings,
    connectedAssessment,
    connectedRssi,
    connectedContext,
    connectedBssid,
    scoreHistory,
    rssiHistory,
    recentEvents,
    recentSnapshots,
    lastSpeedTest,
    networkHealthScore,
    diagnosis,
    scannedAt,
    signalAt,
    mobile,
    backgroundFindings,
    linkSpeedMbps,
    frequency,
    gatewayPingMs,
    dnsLatencyMs,
  ];
}

class DashboardFailure extends DashboardState {
  final Failure failure;

  const DashboardFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}
