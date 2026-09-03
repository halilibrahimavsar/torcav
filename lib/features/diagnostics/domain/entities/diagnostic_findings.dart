import 'package:equatable/equatable.dart';

/// What each probe has learned *so far*, carried on every progress event.
///
/// The diagnosis takes ~23 seconds and every step already knows its answer the
/// moment it finishes. Without this the user watches a checklist tick over in
/// silence and only sees numbers on the result screen; with it, each step
/// reports its finding inline as it lands.
class DiagnosticFindings extends Equatable {
  const DiagnosticFindings({
    this.ssid,
    this.rssi,
    this.channel,
    this.neighbourCount,
    this.channelDataAvailable = false,
    this.dnsName,
    this.dnsLatencyMs,
  });

  /// Connected network name, when readable (needs location permission).
  final String? ssid;

  /// Live RSSI of the connected AP in dBm.
  final int? rssi;

  /// Channel the connected AP sits on. Null when the AP was not present in the
  /// scan (the fallback record carries no channel number).
  final int? channel;

  /// Other visible networks sharing [channel].
  final int? neighbourCount;

  /// Whether a Wi-Fi scan was available to analyse at all.
  ///
  /// The channel probe reads the latest scan session rather than triggering a
  /// scan of its own. With no scan on record there is nothing to analyse, and
  /// the step must say it was skipped instead of showing a green check for
  /// work it never did.
  final bool channelDataAvailable;

  /// Winning resolver of the DNS benchmark.
  final String? dnsName;

  /// Winning resolver's latency in milliseconds.
  final int? dnsLatencyMs;

  DiagnosticFindings copyWith({
    String? ssid,
    int? rssi,
    int? channel,
    int? neighbourCount,
    bool? channelDataAvailable,
    String? dnsName,
    int? dnsLatencyMs,
  }) {
    return DiagnosticFindings(
      ssid: ssid ?? this.ssid,
      rssi: rssi ?? this.rssi,
      channel: channel ?? this.channel,
      neighbourCount: neighbourCount ?? this.neighbourCount,
      channelDataAvailable: channelDataAvailable ?? this.channelDataAvailable,
      dnsName: dnsName ?? this.dnsName,
      dnsLatencyMs: dnsLatencyMs ?? this.dnsLatencyMs,
    );
  }

  @override
  List<Object?> get props => [
    ssid,
    rssi,
    channel,
    neighbourCount,
    channelDataAvailable,
    dnsName,
    dnsLatencyMs,
  ];
}
