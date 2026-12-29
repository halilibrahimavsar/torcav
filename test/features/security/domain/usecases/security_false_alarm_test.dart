import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/features/security/domain/entities/network_fingerprint.dart';
import 'package:torcav/features/security/domain/entities/security_drift_finding.dart';
import 'package:torcav/features/security/domain/entities/trusted_network_profile.dart';
import 'package:torcav/features/security/domain/entities/vulnerability.dart';
import 'package:torcav/features/security/domain/services/evil_twin_classifier.dart';
import 'package:torcav/features/security/domain/usecases/security_analyzer.dart';
import 'package:torcav/features/wifi_scan/data/datasources/android_wifi_data_source.dart';
import 'package:torcav/features/wifi_scan/domain/entities/wifi_network.dart';

/// Alarms the app used to raise about ordinary networks.
void main() {
  final analyzer = SecurityAnalyzer(const EvilTwinClassifier());

  WifiNetwork net({
    String bssid = 'AA:BB:CC:00:00:01',
    int channel = 36,
    int frequency = 5180,
    SecurityType security = SecurityType.wpa2,
    bool? hasPmf = true,
    String? rawCapabilities,
  }) => WifiNetwork(
    ssid: 'Home',
    bssid: bssid,
    signalStrength: -50,
    channel: channel,
    frequency: frequency,
    security: security,
    vendor: 'Acme',
    hasPmf: hasPmf,
    rawCapabilities: rawCapabilities,
  );

  TrustedNetworkProfile trusted(WifiNetwork network) => TrustedNetworkProfile(
    ssid: network.ssid,
    bssid: network.bssid,
    fingerprint: NetworkFingerprint.fromWifiNetwork(network),
    trustedAt: DateTime(2026),
    lastConfirmedAt: DateTime(2026),
  );

  Iterable<SecurityDriftFinding> drift(
    WifiNetwork now,
    TrustedNetworkProfile profile,
  ) =>
      analyzer
          .assess(now, trustedProfile: profile)
          .evidenceFindings
          .whereType<SecurityDriftFinding>();

  group('trusted baseline', () {
    test('the other band of the same router is not a change', () {
      final home = net();
      final otherBand = net(
        bssid: 'AA:BB:CC:00:00:02',
        channel: 6,
        frequency: 2437,
      );
      expect(drift(otherBand, trusted(home)), isEmpty);
    });

    test('a channel change on the same radio is not a change', () {
      expect(
        drift(net(channel: 149, frequency: 5745), trusted(net())),
        isEmpty,
      );
    });

    test('a weaker encryption on the same radio is', () {
      final found = drift(
        net(security: SecurityType.wpa, hasPmf: false),
        trusted(net()),
      );
      expect(found.single.severity, VulnerabilitySeverity.high);
      expect(found.single.changedAttributes, ['Security', 'PMF']);
    });

    test('a setting the scan did not report is not "turned off"', () {
      expect(drift(net(hasPmf: null), trusted(net())), isEmpty);
      final kept = NetworkFingerprint.fromWifiNetwork(
        net(hasPmf: null),
      ).filledFrom(NetworkFingerprint.fromWifiNetwork(net()));
      expect(kept.hasPmf, isTrue);
    });
  });

  group('scan capabilities', () {
    test('a WPA3 network protects its management frames', () {
      expect(
        AndroidWifiDataSource.pmfFromCapabilities(
          '[RSN-SAE-CCMP][ESS]',
          reportsPmf: false,
        ),
        isTrue,
      );
    });

    test('a platform that reports no PMF at all says nothing', () {
      expect(
        AndroidWifiDataSource.pmfFromCapabilities(
          '[WPA2-PSK-CCMP][ESS]',
          reportsPmf: false,
        ),
        isNull,
      );
    });

    test('SAE is WPA3 and RSN is WPA2, not open', () {
      SecurityType of(String caps) =>
          AndroidWifiDataSource.securityFromCapabilities(caps);
      expect(of('[RSN-SAE-CCMP][ESS]'), SecurityType.wpa3);
      expect(of('[RSN-PSK-CCMP][ESS]'), SecurityType.wpa2);
      expect(of('[ESS]'), SecurityType.open);
    });
  });

  test('a WPA2/WPA3 mixed network is information, not a warning', () {
    final findings =
        analyzer
            .assess(
              net(
                security: SecurityType.wpa3,
                rawCapabilities: '[RSN-PSK+SAE-CCMP][ESS]',
              ),
            )
            .evidenceFindings;
    final note = findings.singleWhere(
      (f) => f.ruleId == 'wifi.wpa3_transition',
    );
    expect(note.severity, VulnerabilitySeverity.info);
  });
}
