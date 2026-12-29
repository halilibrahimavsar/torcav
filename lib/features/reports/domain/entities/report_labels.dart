import 'package:equatable/equatable.dart';

import '../../../wifi_scan/domain/entities/wifi_network.dart';

class ReportLabels extends Equatable {
  const ReportLabels({
    required this.reportTitle,
    required this.timeLabel,
    required this.backendLabel,
    required this.interfaceLabel,
    required this.networksTitle,
    required this.ssidHeader,
    required this.bssidHeader,
    required this.dbmHeader,
    required this.securityHeader,
    required this.channelHeader,
    required this.hiddenLabel,
    required this.disclaimerTitle,
    required this.disclaimerBody,
    required this.openSecurity,
    required this.androidScan,
  });

  final String reportTitle;
  final String timeLabel;
  final String backendLabel;
  final String interfaceLabel;
  final String networksTitle;
  final String ssidHeader;
  final String bssidHeader;
  final String dbmHeader;
  final String securityHeader;
  final String channelHeader;
  final String hiddenLabel;
  final String disclaimerTitle;
  final String disclaimerBody;

  /// An unencrypted network's "security", as a person reads it.
  final String openSecurity;
  final String androidScan;

  String securityName(SecurityType type) =>
      type == SecurityType.open ? openSecurity : type.name.toUpperCase();

  String scanSource(String backend) =>
      backend.toUpperCase().contains('ANDROID') ? androidScan : backend;

  @override
  List<Object?> get props => [
    reportTitle,
    timeLabel,
    backendLabel,
    interfaceLabel,
    networksTitle,
    ssidHeader,
    bssidHeader,
    dbmHeader,
    securityHeader,
    channelHeader,
    hiddenLabel,
    disclaimerTitle,
    disclaimerBody,
    openSecurity,
    androidScan,
  ];
}
