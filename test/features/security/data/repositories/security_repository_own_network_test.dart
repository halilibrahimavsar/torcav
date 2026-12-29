import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:torcav/core/di/injection.dart';
import 'package:torcav/core/services/notification_service.dart';
import 'package:torcav/features/network_scan/domain/repositories/network_scan_repository.dart';
import 'package:torcav/features/security/data/datasources/dns_test_data_source.dart';
import 'package:torcav/features/security/data/datasources/security_local_data_source.dart';
import 'package:torcav/features/security/data/datasources/vulnerability_data_source.dart';
import 'package:torcav/features/security/data/repositories/security_repository_impl.dart';
import 'package:torcav/features/security/domain/entities/assessment_session.dart';
import 'package:torcav/features/security/domain/entities/dns_test_result.dart';
import 'package:torcav/features/security/domain/entities/known_network.dart';
import 'package:torcav/features/security/domain/entities/security_event.dart';
import 'package:torcav/features/security/domain/services/auto_trust_policy.dart';
import 'package:torcav/features/security/domain/services/captive_portal_detector.dart';
import 'package:torcav/features/security/domain/services/gateway_drift_detector.dart';
import 'package:torcav/features/security/domain/services/network_context_resolver.dart';
import 'package:torcav/features/security/domain/services/notification_throttle.dart';
import 'package:torcav/features/security/domain/usecases/arp_spoofing_detector.dart';
import 'package:torcav/features/security/domain/usecases/dns_security_usecase.dart';
import 'package:torcav/features/security/domain/usecases/security_analyzer.dart';
import 'package:torcav/features/wifi_scan/domain/entities/wifi_network.dart';

import '../../../../helpers/test_harness.dart';

class _Local extends Mock implements SecurityLocalDataSource {}

class _Notifications extends Mock implements NotificationService {}

class _Dns extends Mock implements DnsDataSource {}

class _Vulnerabilities extends Mock implements VulnerabilityDataSource {}

class _Arp extends Mock implements ArpSpoofingDetector {}

class _DnsSecurity extends Mock implements DnsSecurityUseCase {}

class _Scans extends Mock implements NetworkScanRepository {}

class _Portal extends Mock implements CaptivePortalDetector {}

class _Info extends Mock implements NetworkInfo {}

WifiNetwork _network(String ssid, String bssid, SecurityType security) {
  return WifiNetwork(
    ssid: ssid,
    bssid: bssid,
    signalStrength: -55,
    channel: 6,
    frequency: 2437,
    security: security,
    vendor: '',
  );
}

void main() {
  late _Local local;
  late _Notifications notifications;
  late SecurityRepositoryImpl repository;

  const myBssid = 'AA:BB:CC:00:00:01';
  final home = _network('Home', myBssid, SecurityType.wpa3);
  final neighbour = _network(
    'Neighbour',
    '11:22:33:44:55:66',
    SecurityType.open,
  );

  setUpAll(() {
    registerFallbackValue(
      SecurityEvent(
        type: SecurityEventType.evilTwinDetected,
        severity: SecurityEventSeverity.info,
        ssid: '',
        bssid: '',
        timestamp: DateTime(2026),
        evidence: '',
      ),
    );
    registerFallbackValue(
      AssessmentSession(
        sessionKey: '',
        trustedProfileCount: 0,
        createdAt: DateTime(2026),
        wifiFindings: const [],
        lanFindings: const [],
        overallScore: null,
        overallStatus: null,
      ),
    );
    registerFallbackValue(
      KnownNetwork(
        ssid: '',
        bssid: '',
        security: '',
        firstSeen: DateTime(2026),
        lastSeen: DateTime(2026),
      ),
    );
  });

  setUp(() async {
    await setupHarness();

    local = _Local();
    notifications = _Notifications();
    final dns = _Dns();
    final vulnerabilities = _Vulnerabilities();
    final arp = _Arp();
    final dnsSecurity = _DnsSecurity();
    final portal = _Portal();
    final info = _Info();

    when(() => dns.performTest()).thenAnswer(
      (_) async => const DnsTestResult(
        currentDns: '192.168.1.1',
        ispName: 'Router',
        isHijacked: false,
        status: DnsSecurityStatus.secure,
        detectedServers: [],
      ),
    );
    when(() => local.getTrustedNetworkProfiles()).thenAnswer((_) async => []);
    when(() => local.getKnownNetworks()).thenAnswer((_) async => []);
    when(
      () => vulnerabilities.findVulnerabilities(any()),
    ).thenAnswer((_) async => []);
    when(() => arp.check()).thenAnswer((_) async => null);
    when(
      () => dnsSecurity.check(),
    ).thenAnswer((_) async => (status: DnsCheckStatus.clean, event: null));
    when(
      () => portal.check(),
    ).thenAnswer((_) async => (status: CaptivePortalStatus.clean, event: null));
    when(() => info.getWifiGatewayIP()).thenAnswer((_) async => null);
    when(() => info.getWifiBSSID()).thenAnswer((_) async => myBssid);
    when(() => local.saveKnownNetwork(any())).thenAnswer((_) async {});
    when(() => local.saveAssessmentSession(any())).thenAnswer((_) async {});
    // Anything past the own-network filter may persist or notify.
    when(() => local.saveSecurityEvents(any())).thenAnswer((_) async {});
    when(() => notifications.showSecurityAlert(any())).thenAnswer((_) async {});

    repository = SecurityRepositoryImpl(
      local,
      notifications,
      getIt<SecurityAnalyzer>(),
      getIt<NetworkContextResolver>(),
      dns,
      vulnerabilities,
      arp,
      dnsSecurity,
      _Scans(),
      getIt<GatewayDriftDetector>(),
      portal,
      info,
      getIt<NotificationThrottle>(),
      getIt<AutoTrustPolicy>(),
    );
  });

  tearDown(tearDownHarness);

  test("a neighbour's open network does not lower the score", () async {
    Future<int?> scoreWith(List<WifiNetwork> seen) async {
      await repository.analyzeNetworks(seen);
      final saved =
          verify(
                () => local.saveAssessmentSession(captureAny()),
              ).captured.single
              as AssessmentSession;
      return saved.overallScore;
    }

    final alone = await scoreWith([home]);
    final besideOpen = await scoreWith([home, neighbour]);

    expect(alone, isNotNull);
    expect(besideOpen, alone);
  });

  test("a neighbour's twin access points are not the user's alert", () async {
    // Same name, one open and one encrypted: alarming on the user's own
    // network, none of their business on a neighbour's.
    final twin = _network('Neighbour', 'DE:AD:BE:EF:00:02', SecurityType.wpa2);

    final result = await repository.analyzeNetworks([home, neighbour, twin]);

    final events = result.getOrElse(() => throw StateError('analysis failed'));
    expect(events.where((e) => e.ssid == 'Neighbour'), isEmpty);
    verifyNever(() => notifications.showSecurityAlert(any()));
  });

  test('a network that was always open did not weaken', () async {
    final open = _network('Cafe', myBssid, SecurityType.open);

    final result = await repository.analyzeNetworks([open]);

    final events = result.getOrElse(() => throw StateError('analysis failed'));
    expect(
      events.where((e) => e.type == SecurityEventType.encryptionDowngraded),
      isEmpty,
    );
  });
}
