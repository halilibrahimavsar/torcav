import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/core/l10n/security_localization_helper.dart';

/// One sample of every evidence sentence the domain layer writes.
const _samples = [
  'Discovered: 192.168.1.2, 192.168.1.3',
  'Open Ports: 80/http',
  'Target: 192.168.1.1, Port: 80, Service: http',
  'IP: 192.168.1.5, MAC: 00:11:22:33:44:55, Vendor: Apple',
  'The access point advertises no encryption for Cafe.',
  'User-initiated deep scan (active probing) is enabled.',
  'The beacon capabilities for AA:BB advertise WEP.',
  'The access point reports a legacy WPA profile instead of WPA2/WPA3.',
  'The access point advertises both SAE and PSK.',
  'The network is being advertised without a visible SSID value.',
  'Observed RSSI is -82 dBm, which is well below the recommended range.',
  'The capabilities string for AA:BB advertises WPS support.',
  'The scan metadata did not report PMF support for a WPA2/WPA3 access point.',
  'The SSID "Free WiFi" matches a common lure pattern seen in public hotspot impersonation.',
  '7 nearby networks were seen on channel 6.',
  'No 5 GHz sibling access point was detected for this SSID in the current scan.',
  'Changed attributes: Security, PMF. BSSID AA:BB.',
  'BSSID prefix AA:BB:CC matches a known vulnerable hardware profile.',
  'NXDOMAIN hijacking detected. Non-existent domain resolved to 1.2.3.4. This is common for ISP ad-injection or captive portals.',
  'DNS resolution returned no address for google.com. Possible network obstruction or DNS failure.',
  'Connectivity check returned HTTP 302 (expected 204). A captive portal is redirecting traffic.',
  'Gateway changed: trusted baseline reported 192.168.1.1, current gateway is 192.168.0.1. This can mean a router replacement, a different LAN, or a rogue DHCP server.',
  'DNS resolution was unreachable or timed out during the scan.',
  'Gateway IP 192.168.1.1 shares MAC OUI AA:BB:CC with 2 addresses. Possible ARP poisoning.',
  'Service http is listening on port 80',
  'Confidence 72% (threshold 55%) · Peer BSSID: AA:BB · Suspicion signals: ouiMismatch · Mitigations applied: crossBandSibling',
];

void main() {
  late AppLocalizations tr;
  setUpAll(() async {
    tr = await AppLocalizations.delegate.load(const Locale('tr'));
  });

  test('every stored evidence sentence is shown in the user language', () {
    for (final sample in _samples) {
      final shown = SecurityLocalizationHelper.translateEvidence(tr, sample);
      expect(shown, isNot(sample), reason: sample);
      expect(
        shown,
        isNot(matches(RegExp(r'\b(the|access|advertises|Confidence|were)\b'))),
        reason: shown,
      );
    }
  });

  test('a sentence it does not know is left as it is', () {
    expect(
      SecurityLocalizationHelper.translateEvidence(tr, 'Something else'),
      'Something else',
    );
  });
}
