import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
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
  final int securityScore;
  final int? signalQualityPct;
  final int threatCount;
  final int newDeviceCount;
  final ChannelRating? bestChannel;
  final int? currentChannel;
  final List<ChannelRating> channelRatings;

  /// Weakest assessment among every visible network — neighbours included.
  /// Kept for the expert view; the Status screen judges [connectedAssessment].
  final SecurityAssessment? worstAssessment;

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

  const DashboardSuccess({
    required this.ssid,
    required this.ip,
    required this.gateway,
    this.isConnected = false,
    this.needsLocationForSsid = false,
    required this.networkCount,
    required this.securityScore,
    this.signalQualityPct,
    required this.threatCount,
    required this.newDeviceCount,
    this.bestChannel,
    this.currentChannel,
    required this.channelRatings,
    this.worstAssessment,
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
  });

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
    newDeviceCount,
    bestChannel,
    currentChannel,
    channelRatings,
    worstAssessment,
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
  ];
}

class DashboardFailure extends DashboardState {
  final Failure failure;

  const DashboardFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}
