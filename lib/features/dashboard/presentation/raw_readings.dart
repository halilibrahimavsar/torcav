import '../../../core/l10n/app_localizations.dart';
import '../../../core/utils/local_number.dart';
import 'bloc/dashboard_state.dart';
import 'status_wording.dart';
import 'widgets/status_field.dart';

/// The numbers behind each half of the path, one tap below the words.
///
/// What was not measured says so; a blank or a zero would read as a result.
List<RawReading> radioReadings(AppLocalizations l10n, DashboardSuccess s) {
  final missing = l10n.speedNotMeasured;
  if (s.onMobileData) {
    final m = s.mobile;
    return [
      (label: l10n.rawSignal, value: _dbm(m?.dbm) ?? missing),
      (label: l10n.rawMobileNetwork, value: m?.generation ?? missing),
    ];
  }
  final channel = s.currentChannel;
  final band = _band(s.frequency);
  final link = s.linkSpeedMbps;
  return [
    (label: l10n.rawRouterAnswer, value: _ms(s.gatewayPingMs) ?? missing),
    (label: l10n.rawSignal, value: _dbm(s.connectedRssi) ?? missing),
    (
      label: l10n.channel,
      value:
          channel == null
              ? missing
              : band == null
              ? '$channel'
              : '$channel ($band)',
    ),
    (label: l10n.rawLinkSpeed, value: link == null ? missing : '$link Mbps'),
  ];
}

List<RawReading> lineReadings(AppLocalizations l10n, DashboardSuccess s) {
  final missing = l10n.speedNotMeasured;
  final test = s.lastSpeedTest;
  String mbps(double? v) =>
      v == null || v <= 0 ? missing : '${StatusWording.mbpsText(v)} Mbps';
  return [
    (label: l10n.downloadLabel, value: mbps(test?.downloadMbps)),
    (label: l10n.uploadLabel, value: mbps(test?.uploadMbps)),
    (
      label: l10n.rawPing,
      value:
          test == null || test.latencyMs <= 0
              ? missing
              : '${test.latencyMs.round()} ms',
    ),
    (label: l10n.rawDnsAnswer, value: _ms(s.dnsLatencyMs) ?? missing),
  ];
}

// An answer took some time; "0 ms" reads like nothing was measured.
String? _ms(int? value) =>
    value == null ? null : (value < 1 ? '<1 ms' : '$value ms');

// A real minus sign: the hyphen is shorter than the digits it belongs to.
String? _dbm(int? value) => value == null ? null : '−${value.abs()} dBm';

String? _band(int? mhz) {
  if (mhz == null) return null;
  if (mhz < 3000) return '${2.4.fixed(1)} GHz';
  return mhz < 5925 ? '5 GHz' : '6 GHz';
}
