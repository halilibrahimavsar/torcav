import 'package:equatable/equatable.dart';

import '../../domain/services/dns_verdict.dart';

/// What stands between the user's tap and a running tunnel.
class StabilizerStartCheck extends Equatable {
  /// Strict Private DNS hostname: starting would break every lookup.
  final String? privateDnsName;

  /// No public resolver answers: starting would break every lookup.
  final bool dnsUnreachable;

  /// Another VPN would be disconnected — needs the user's confirmation.
  final bool otherVpnActive;

  /// The DNS measurement says the stabilizer will not speed lookups up —
  /// needs the user's confirmation.
  final DnsVerdict? dnsWarning;

  const StabilizerStartCheck({
    this.privateDnsName,
    this.dnsUnreachable = false,
    this.otherVpnActive = false,
    this.dnsWarning,
  });

  /// The start must not happen.
  bool get blocked => privateDnsName != null || dnsUnreachable;

  @override
  List<Object?> get props => [
    privateDnsName,
    dnsUnreachable,
    otherVpnActive,
    dnsWarning,
  ];
}
