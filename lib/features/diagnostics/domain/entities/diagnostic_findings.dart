import 'package:equatable/equatable.dart';

/// A scan younger than this counts as current: the diagnosis reuses it instead
/// of triggering a new one, and the UI shows its numbers without an age
/// caveat. Android throttles foreground scans to a handful per two minutes, so
/// re-scanning more often than this would start returning failures — and
/// channel occupancy does not meaningfully change inside the window.
const kDiagnosticsScanFreshness = Duration(minutes: 2);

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
    this.scanAgeSeconds,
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

  /// Age of the scan the channel finding was computed from.
  ///
  /// Zero after a fresh scan. A larger value means the refresh was refused or
  /// failed and the numbers come from an older sample, which the UI says out
  /// loud rather than passing off as current.
  final int? scanAgeSeconds;

  /// Winning resolver of the DNS benchmark.
  final String? dnsName;

  /// Winning resolver's latency in milliseconds.
  final int? dnsLatencyMs;

  /// Whether the channel numbers come from a sample old enough that the UI
  /// must say so rather than present them as a current reading.
  bool get isScanStale =>
      scanAgeSeconds != null &&
      scanAgeSeconds! > kDiagnosticsScanFreshness.inSeconds;

  DiagnosticFindings copyWith({
    String? ssid,
    int? rssi,
    int? channel,
    int? neighbourCount,
    bool? channelDataAvailable,
    int? scanAgeSeconds,
    String? dnsName,
    int? dnsLatencyMs,
  }) {
    return DiagnosticFindings(
      ssid: ssid ?? this.ssid,
      rssi: rssi ?? this.rssi,
      channel: channel ?? this.channel,
      neighbourCount: neighbourCount ?? this.neighbourCount,
      channelDataAvailable: channelDataAvailable ?? this.channelDataAvailable,
      scanAgeSeconds: scanAgeSeconds ?? this.scanAgeSeconds,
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
    scanAgeSeconds,
    dnsName,
    dnsLatencyMs,
  ];
}
