import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:torcav/core/extensions/stream_extensions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/services/notification_service.dart';
import '../datasources/security_local_data_source.dart';
import '../../domain/entities/assessment_session.dart';
import '../../domain/entities/known_network.dart';
import '../../domain/entities/network_fingerprint.dart';
import '../../domain/entities/security_event.dart';
import '../../domain/entities/security_assessment.dart';
import '../../domain/entities/security_finding.dart';
import '../../domain/entities/trusted_network_profile.dart';
import '../../domain/entities/vulnerability.dart';
import '../../domain/repositories/security_repository.dart';
import '../../domain/services/auto_trust_policy.dart';
import '../../domain/services/notification_throttle.dart';
import '../../domain/entities/vulnerable_router.dart';
import '../datasources/vulnerability_data_source.dart';
import '../../domain/services/captive_portal_detector.dart';
import '../../domain/services/gateway_drift_detector.dart';
import '../../domain/services/network_context_resolver.dart';
import '../../domain/usecases/security_analyzer.dart';
import '../../domain/usecases/arp_spoofing_detector.dart';
import '../../domain/usecases/dns_security_usecase.dart';
import '../datasources/dns_test_data_source.dart';
import 'package:torcav/features/wifi_scan/domain/entities/wifi_network.dart';
import 'package:network_info_plus/network_info_plus.dart';
import '../../../network_scan/domain/repositories/network_scan_repository.dart';
import '../../../network_scan/domain/entities/network_device.dart';
import '../../../network_scan/domain/entities/lan_exposure_finding.dart';
import '../../../network_scan/domain/entities/vulnerability_finding.dart';

@LazySingleton(as: SecurityRepository)
class SecurityRepositoryImpl implements SecurityRepository {
  final SecurityLocalDataSource _localDataSource;
  final NotificationService _notificationService;
  final SecurityAnalyzer _securityAnalyzer;
  final NetworkContextResolver _contextResolver;
  final DnsDataSource _dnsDataSource;
  final VulnerabilityDataSource _vulnerabilityDataSource;
  final ArpSpoofingDetector _arpSpoofingDetector;
  final DnsSecurityUseCase _dnsSecurityUseCase;
  final NetworkScanRepository _networkScanRepository;
  final GatewayDriftDetector _gatewayDriftDetector;
  final CaptivePortalDetector _captivePortalDetector;
  final NetworkInfo _networkInfo;

  /// Last OS-notification time per (event type, BSSID). A persistent
  /// condition (e.g. connected to an open network) would otherwise re-notify
  /// on every scan cycle.
  /// Rate-limits repeat alerts; see [NotificationThrottle].
  final NotificationThrottle _throttle;

  /// Decides when a repeatedly-seen network earns trust.
  final AutoTrustPolicy _autoTrust;

  SecurityRepositoryImpl(
    this._localDataSource,
    this._notificationService,
    this._securityAnalyzer,
    this._contextResolver,
    this._dnsDataSource,
    this._vulnerabilityDataSource,
    this._arpSpoofingDetector,
    this._dnsSecurityUseCase,
    this._networkScanRepository,
    this._gatewayDriftDetector,
    this._captivePortalDetector,
    this._networkInfo,
    this._throttle,
    this._autoTrust,
  );

  @override
  Future<Either<Failure, List<KnownNetwork>>> getKnownNetworks() async {
    try {
      return Right(await _localDataSource.getKnownNetworks());
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveKnownNetwork(KnownNetwork network) async {
    try {
      await _localDataSource.saveKnownNetwork(network);
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> trustNetwork(WifiNetwork network) async {
    try {
      final gateway = await _networkInfo.getWifiGatewayIP();
      await _localDataSource.saveTrustedNetworkProfile(
        TrustedNetworkProfile(
          ssid: network.ssid,
          bssid: network.bssid,
          fingerprint: NetworkFingerprint.fromWifiNetwork(network),
          trustedAt: DateTime.now(),
          lastConfirmedAt: DateTime.now(),
          gateway: gateway,
        ),
      );
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteKnownNetwork(String bssid) async {
    try {
      await _localDataSource.deleteKnownNetwork(bssid);
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<TrustedNetworkProfile>>>
  getTrustedNetworkProfiles() async {
    try {
      return Right(await _localDataSource.getTrustedNetworkProfiles());
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveTrustedNetworkProfile(
    TrustedNetworkProfile profile,
  ) async {
    try {
      await _localDataSource.saveTrustedNetworkProfile(profile);
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteTrustedNetworkProfile(
    String bssid,
  ) async {
    try {
      await _localDataSource.deleteTrustedNetworkProfile(bssid);
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<SecurityEvent>>> getSecurityEvents() async {
    try {
      return Right(await _localDataSource.getSecurityEvents());
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveSecurityEvent(SecurityEvent event) async {
    try {
      await _localDataSource.saveSecurityEvent(event);
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveSecurityEvents(
    List<SecurityEvent> events,
  ) async {
    try {
      await _localDataSource.saveSecurityEvents(events);
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> markSecurityEventAsRead(int id) async {
    try {
      await _localDataSource.markSecurityEventAsRead(id);
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> markAllSecurityEventsAsRead() async {
    try {
      await _localDataSource.markAllSecurityEventsAsRead();
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteSecurityEvent(int id) async {
    try {
      await _localDataSource.deleteSecurityEvent(id);
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> clearAllSecurityEvents() async {
    try {
      await _localDataSource.clearAllSecurityEvents();
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AssessmentSession?>>
  getLatestAssessmentSession() async {
    try {
      return Right(await _localDataSource.getLatestAssessmentSession());
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveAssessmentSession(
    AssessmentSession session,
  ) async {
    try {
      await _localDataSource.saveAssessmentSession(session);
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, SecurityAssessment>> analyzeNetwork(
    WifiNetwork network, {
    List<WifiNetwork> localBaseline = const [],
    TrustedNetworkProfile? trustedProfile,
    bool isDeepScan = false,
  }) async {
    try {
      final vRes = await findVulnerabilities(network.bssid);
      final vulnerabilities = vRes.getOrElse(() => []);

      // Run new detectors
      final arpEvent = await _arpSpoofingDetector.check();
      final dns = await _dnsSecurityUseCase.check();

      final allTrusted = await _localDataSource.getTrustedNetworkProfiles();
      final trustedBssids = allTrusted.map((p) => p.bssid).toSet();

      final context = await _contextResolver.resolve(
        network,
        trustedProfile: trustedProfile,
      );
      final assessment = _securityAnalyzer.assess(
        network,
        localBaseline: localBaseline,
        trustedProfile: trustedProfile,
        hardwareVulnerabilities: vulnerabilities,
        isDeepScan: isDeepScan,
        context: context,
        trustedBssids: trustedBssids,
      );

      // Deep scan logic
      if (isDeepScan) {
        final ip = await _networkInfo.getWifiIP();
        final cloudGateway = await _networkInfo.getWifiGatewayIP();

        if (ip != null && ip.contains('.')) {
          final subnet = '${ip.substring(0, ip.lastIndexOf('.'))}.0';

          // 1. Full Subnet Discovery
          final scanStream = _networkScanRepository.scanNetwork(subnet);
          final scanResult = await scanStream.lastOrNull;

          scanResult?.fold((failure) => null, (devices) {
            if (devices.isNotEmpty) {
              assessment.evidenceFindings.add(
                SecurityFinding(
                  ruleId: 'lan_discovery',
                  category: SecurityFindingCategory.lanExposure,
                  severity: VulnerabilitySeverity.info,
                  confidence: SecurityFindingConfidence.observed,
                  title: 'LAN Devices Discovered',
                  description:
                      'Active scanning identified ${devices.length} devices on this network.',
                  evidence:
                      'Discovered: ${devices.map((e) => e.ip).join(", ")}',
                  recommendation:
                      'Ensure you recognize all devices on your local network.',
                  timestamp: DateTime.now(),
                ),
              );
            }
          });

          // 2. Gateway Port Scan (Deep Probe)
          final gatewayIp =
              cloudGateway ?? '${ip.substring(0, ip.lastIndexOf('.'))}.1';
          final portScanStream = _networkScanRepository.scanWithProfile(
            gatewayIp,
          );
          final portScanResult = await portScanStream.lastOrNull;

          portScanResult?.fold((failure) => null, (host) {
            if (host.services.isNotEmpty) {
              assessment.evidenceFindings.add(
                SecurityFinding(
                  ruleId: 'lan.gateway_ports_open',
                  category: SecurityFindingCategory.lanExposure,
                  severity: VulnerabilitySeverity.medium,
                  confidence: SecurityFindingConfidence.observed,
                  title: 'Gateway Ports Exposed',
                  description:
                      'Host ${host.ip} has open ports that may be vulnerable.',
                  evidence:
                      'Open Ports: ${host.services.map((s) => "${s.port}/${s.serviceName}").join(", ")}',
                  recommendation:
                      'Disable unnecessary services on the gateway router and ensure strong passwords.',
                  timestamp: DateTime.now(),
                ),
              );
            }
          });
        }
      }

      // Add ARP/DNS events to findings if they exist
      if (arpEvent != null) {
        assessment.evidenceFindings.add(
          SecurityFinding(
            ruleId: 'arp_spoofing',
            category: SecurityFindingCategory.hardwareVulnerability,
            severity: _mapToVulnerabilitySeverity(arpEvent.severity),
            confidence: SecurityFindingConfidence.strong,
            title: 'ARP Spoofing Detected',
            description:
                'A potential ARP spoofing attack was detected on this network.',
            evidence: arpEvent.evidence,
            recommendation:
                'Disconnect from this network immediately and use a secure alternative.',
            timestamp: arpEvent.timestamp,
          ),
        );
      }

      final dnsEvent = dns.event;
      if (dnsEvent != null) {
        assessment.evidenceFindings.add(
          SecurityFinding(
            ruleId: 'dns_hijacking',
            category: SecurityFindingCategory.privacy,
            severity: _mapToVulnerabilitySeverity(dnsEvent.severity),
            confidence: SecurityFindingConfidence.strong,
            title: 'DNS Hijacking Suspected',
            description:
                'Potential DNS hijacking or unusual DNS configuration detected.',
            evidence: dnsEvent.evidence,
            recommendation:
                'Check your DNS settings and consider using a trusted DNS provider like Google (8.8.8.8) or Cloudflare (1.1.1.1).',
            timestamp: dnsEvent.timestamp,
          ),
        );
      } else if (dns.status == DnsCheckStatus.unavailable) {
        // Say so instead of letting silence read as "DNS is fine". Info
        // severity: this is the absence of a result, not a problem with the
        // network, so it must not move the security score.
        assessment.evidenceFindings.add(
          SecurityFinding(
            ruleId: 'dns.check_unavailable',
            category: SecurityFindingCategory.privacy,
            severity: VulnerabilitySeverity.info,
            confidence: SecurityFindingConfidence.heuristic,
            title: 'DNS Check Could Not Run',
            description:
                'The DNS integrity probe could not complete, so this network '
                'was not checked for DNS hijacking.',
            evidence:
                'DNS resolution was unreachable or timed out during the scan.',
            recommendation: 'Re-run the scan once the connection is stable.',
            timestamp: DateTime.now(),
          ),
        );
      }

      return Right(assessment);
    } catch (e) {
      return Left(SecurityFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<SecurityEvent>>> analyzeNetworks(
    List<WifiNetwork> networks, {
    bool isDeepScan = false,
  }) async {
    try {
      final trustedProfilesResult = await getTrustedNetworkProfiles();
      final trustedProfiles = trustedProfilesResult.getOrElse(() => []);
      final knownNetworksResult = await getKnownNetworks();
      final knownNetworks = knownNetworksResult.getOrElse(() => []);

      final alerts = <SecurityEvent>[];

      // Run new detectors
      final arpEvent = await _arpSpoofingDetector.check();
      if (arpEvent != null) alerts.add(arpEvent);

      // An unavailable probe raises no alert: we have nothing to report.
      // The assessment path surfaces it as an info finding instead.
      final dns = await _dnsSecurityUseCase.check();
      final dnsAlert = dns.event;
      if (dnsAlert != null) alerts.add(dnsAlert);

      // Captive portal probe: detects ISP / public-Wi-Fi traffic interception.
      final portal = await _captivePortalDetector.check();
      if (portal.event != null) alerts.add(portal.event!);

      // Gateway-baseline drift: compare current gateway IP against the one
      // saved when the network was first trusted. Catches rogue DHCP /
      // gateway-impersonation MITM stages.
      final currentGatewayIp = await _networkInfo.getWifiGatewayIP();
      final connectedBssid = await _networkInfo.getWifiBSSID();
      if (connectedBssid != null && connectedBssid.isNotEmpty) {
        final trustedProfilesNow =
            await _localDataSource.getTrustedNetworkProfiles();
        final trustedNow = trustedProfilesNow.firstWhere(
          (p) => p.bssid.toLowerCase() == connectedBssid.toLowerCase(),
          orElse:
              () => TrustedNetworkProfile(
                ssid: '',
                bssid: '',
                fingerprint: const NetworkFingerprint(
                  ssid: '',
                  bssid: '',
                  security: '',
                  vendor: '',
                  isHidden: false,
                  channel: 0,
                  frequency: 0,
                  bandLabel: '',
                ),
                trustedAt: DateTime.fromMillisecondsSinceEpoch(0),
                lastConfirmedAt: DateTime.fromMillisecondsSinceEpoch(0),
              ),
        );
        if (trustedNow.bssid.isNotEmpty) {
          final driftEvent = _gatewayDriftDetector.check(
            currentGateway: currentGatewayIp,
            trusted: trustedNow,
          );
          if (driftEvent != null) alerts.add(driftEvent);
        }
      }

      final dnsResult = await _dnsDataSource.performTest();
      final allFindings = <SecurityFinding>[];
      final lanDevices = <NetworkDevice>[];
      // The score is the connected network's. A neighbour's open access
      // point says nothing about how safe the user is.
      int? connectedScore;
      final connectedSsid =
          networks
              .where(
                (n) => n.bssid.toLowerCase() == connectedBssid?.toLowerCase(),
              )
              .firstOrNull
              ?.ssid;
      final now = DateTime.now();

      final allLanFindings = <LanExposureFinding>[];

      // Deep Scan: LAN Probing & Gateway Port Scanning
      if (isDeepScan) {
        final ip = await _networkInfo.getWifiIP();
        final cloudGateway = await _networkInfo.getWifiGatewayIP();

        if (ip != null && ip.contains('.')) {
          final subnet = '${ip.substring(0, ip.lastIndexOf('.'))}.0';

          final lanFindings = <LanExposureFinding>[];

          // Subnet Device Discovery
          final scanStream = _networkScanRepository.scanNetwork(subnet);
          final scanResult = await scanStream.lastOrNull;

          scanResult?.fold(
            (failure) => null, // Ignore scan failure for security report
            (devices) {
              lanDevices.addAll(devices);
              for (final d in devices) {
                lanFindings.add(_mapDeviceToFinding(d));
              }
            },
          );
          allLanFindings.addAll(lanFindings);

          // Deep Gateway Port Probing
          final gatewayIp =
              cloudGateway ??
              '${subnet.substring(0, subnet.lastIndexOf('.'))}.1';
          final portScanStream = _networkScanRepository.scanWithProfile(
            gatewayIp,
          );
          final portScanResult = await portScanStream.lastOrNull;

          portScanResult?.fold((failure) => null, (host) {
            // If not already in lanDevices, add it (discovery might have missed it)
            final existingIdx = lanDevices.indexWhere((d) => d.ip == host.ip);
            if (existingIdx == -1) {
              final dev = NetworkDevice(
                ip: host.ip,
                mac: host.mac,
                vendor: host.vendor,
                hostName: host.hostName,
                latency: host.latency,
              );
              lanDevices.add(dev);
              lanFindings.add(_mapDeviceToFinding(dev));
            }

            // Add specific port exposure findings
            if (host.services.isNotEmpty) {
              for (final service in host.services) {
                allLanFindings.add(
                  LanExposureFinding(
                    ruleId: 'lan.port_open',
                    hostIp: host.ip,
                    hostMac: host.mac,
                    hostVendor: host.vendor,
                    summary:
                        'Open Port: ${service.port} (${service.serviceName})',
                    risk: VulnerabilityRisk.medium,
                    evidence:
                        'Service ${service.serviceName} is listening on port ${service.port}',
                    remediation:
                        'Ensure this service is intended to be exposed on the network.',
                    serviceName: service.serviceName,
                    port: service.port,
                  ),
                );

                // Also keep as generic finding for the score/history
                allFindings.add(
                  SecurityFinding(
                    ruleId: 'lan.port_open',
                    category: SecurityFindingCategory.lanExposure,
                    severity: VulnerabilitySeverity.medium,
                    confidence: SecurityFindingConfidence.observed,
                    title: 'Open Service Detected',
                    description:
                        'Host ${host.ip} is running ${service.serviceName} on port ${service.port}.',
                    evidence:
                        'Target: ${host.ip}, Port: ${service.port}, Service: ${service.serviceName}',
                    recommendation:
                        'Ensure this service is intended to be accessible.',
                    timestamp: now,
                    subject: host.ip,
                  ),
                );
              }
            }
          });
        }
      }

      for (final network in networks) {
        if (network.ssid.isEmpty) continue;

        final exactTrusted =
            trustedProfiles
                .where((profile) => profile.bssid == network.bssid)
                .firstOrNull;
        final trustedBySsid =
            trustedProfiles
                .where((profile) => profile.ssid == network.ssid)
                .toList();

        final vRes = await findVulnerabilities(network.bssid);
        final vulnerabilities = vRes.getOrElse(() => []);

        // Context belongs to the network name; the drift baseline only to the
        // very radio that was trusted.
        final context = await _contextResolver.resolve(
          network,
          trustedProfile: exactTrusted ?? trustedBySsid.firstOrNull,
        );
        final assessment = _securityAnalyzer.assess(
          network,
          localBaseline: networks,
          trustedProfile: exactTrusted,
          hardwareVulnerabilities: vulnerabilities,
          isDeepScan: isDeepScan,
          context: context,
          trustedBssids: trustedProfiles.map((p) => p.bssid).toSet(),
        );

        final isConnectedNetwork =
            connectedBssid != null &&
            network.bssid.toLowerCase() == connectedBssid.toLowerCase();
        if (isConnectedNetwork) connectedScore = assessment.score;

        // Findings and alerts are about the user's own networks: the one in
        // use and the ones they trust.
        final isOwnNetwork =
            isConnectedNetwork ||
            network.ssid == connectedSsid ||
            trustedBySsid.isNotEmpty;
        if (!isOwnNetwork) continue;

        allFindings.addAll(assessment.evidenceFindings);

        // Map critical findings to SecurityEvents (Notifications)
        for (final finding in assessment.evidenceFindings) {
          final eventType = _mapRuleIdToEventType(finding.ruleId);
          if (eventType != null &&
              (finding.severity == VulnerabilitySeverity.high ||
                  finding.severity == VulnerabilitySeverity.critical)) {
            final event = SecurityEvent(
              type: eventType,
              severity: _mapSeverity(finding.severity),
              ssid: network.ssid,
              bssid: network.bssid,
              timestamp: now,
              evidence: finding.evidence,
            );

            // Avoid duplicate alerts in same session
            if (!alerts.any(
              (a) => a.type == eventType && a.bssid == network.bssid,
            )) {
              alerts.add(event);
              // OS notifications are reserved for the connected network.
              if (isConnectedNetwork &&
                  _throttle.allow(eventType, network.bssid, now)) {
                await _notificationService.showSecurityAlert(event);
              }
            }
          }
        }

        // Keep the trusted baseline current while its security holds, so
        // that a channel change is not held against it later.
        if (exactTrusted != null) {
          final current = NetworkFingerprint.fromWifiNetwork(network);
          if (current
              .securityRegressionsAgainst(exactTrusted.fingerprint)
              .isEmpty) {
            await saveTrustedNetworkProfile(
              exactTrusted.copyWith(
                fingerprint: current.filledFrom(exactTrusted.fingerprint),
                lastConfirmedAt: now,
              ),
            );
          }
        } else if (isConnectedNetwork) {
          // Auto-trust only the network we are actually connected to.
          // Promoting every repeatedly-seen neighbour AP would fill the
          // trusted list with third-party BSSIDs and exempt a persistent
          // evil twin from EvilTwinClassifier checks.
          await _handleAutoTrust(network, knownNetworks);
        }
      }

      if (alerts.isNotEmpty) {
        await saveSecurityEvents(alerts);
      }

      final dedupedFindings = <String, SecurityFinding>{};
      for (final finding in allFindings) {
        final key = '${finding.ruleId}:${finding.subject}:${finding.evidence}';
        dedupedFindings[key] = finding;
      }

      await saveAssessmentSession(
        AssessmentSession(
          sessionKey: 'assessment_${now.microsecondsSinceEpoch}',
          createdAt: now,
          overallScore: connectedScore,
          overallStatus:
              connectedScore == null ? null : _statusFromScore(connectedScore),
          wifiFindings: dedupedFindings.values.toList(),
          lanFindings: allLanFindings,
          dnsResult: dnsResult,
          trustedProfileCount: trustedProfiles.length,
        ),
      );

      return Right(alerts);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  Future<void> _handleAutoTrust(
    WifiNetwork network,
    List<KnownNetwork> knowns,
  ) async {
    final known = knowns.where((k) => k.bssid == network.bssid).firstOrNull;
    if (known == null) {
      final gateway = await _networkInfo.getWifiGatewayIP();
      await saveKnownNetwork(
        KnownNetwork(
          ssid: network.ssid,
          bssid: network.bssid,
          security: network.security.name,
          gateway: gateway,
          firstSeen: DateTime.now(),
          lastSeen: DateTime.now(),
        ),
      );
    } else {
      await incrementSeenCount(network.bssid);
      if (_autoTrust.shouldTrust(
        seenCount: known.seenCount,
        security: network.security,
      )) {
        await trustNetwork(network);
      }
    }
  }

  @override
  Future<Either<Failure, void>> incrementSeenCount(String bssid) async {
    try {
      await _localDataSource.incrementSeenCount(bssid);
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  SecurityEventType? _mapRuleIdToEventType(String ruleId) {
    return switch (ruleId) {
      'wifi.suspicious_sibling_ap' => SecurityEventType.evilTwinDetected,
      // High only when the security mode itself got weaker. A network that
      // was always open or outdated is a standing finding, not an event.
      'trusted.baseline_drift' => SecurityEventType.encryptionDowngraded,
      _ => null,
    };
  }

  SecurityEventSeverity _mapSeverity(VulnerabilitySeverity severity) {
    return switch (severity) {
      VulnerabilitySeverity.critical => SecurityEventSeverity.critical,
      VulnerabilitySeverity.high => SecurityEventSeverity.high,
      VulnerabilitySeverity.medium => SecurityEventSeverity.medium,
      VulnerabilitySeverity.low => SecurityEventSeverity.low,
      VulnerabilitySeverity.info => SecurityEventSeverity.info,
    };
  }

  VulnerabilitySeverity _mapToVulnerabilitySeverity(
    SecurityEventSeverity severity,
  ) {
    return switch (severity) {
      SecurityEventSeverity.critical => VulnerabilitySeverity.critical,
      SecurityEventSeverity.high => VulnerabilitySeverity.high,
      SecurityEventSeverity.medium => VulnerabilitySeverity.medium,
      SecurityEventSeverity.low => VulnerabilitySeverity.low,
      SecurityEventSeverity.info => VulnerabilitySeverity.info,
      SecurityEventSeverity.warning => VulnerabilitySeverity.medium,
    };
  }

  SecurityStatus _statusFromScore(int score) {
    if (score < 40) {
      return SecurityStatus.critical;
    }
    if (score < 70) {
      return SecurityStatus.atRisk;
    }
    if (score < 90) {
      return SecurityStatus.moderate;
    }
    return SecurityStatus.secure;
  }

  @override
  Future<Either<Failure, List<VulnerableRouter>>> findVulnerabilities(
    String bssid,
  ) async {
    try {
      final dtos = await _vulnerabilityDataSource.findVulnerabilities(bssid);
      return Right(dtos.map((dto) => dto.toEntity()).toList());
    } catch (e) {
      return Left(SecurityFailure(e.toString()));
    }
  }

  LanExposureFinding _mapDeviceToFinding(NetworkDevice device) {
    return LanExposureFinding(
      ruleId: 'lan.device_discovered',
      hostIp: device.ip,
      hostMac: device.mac,
      hostVendor: device.vendor,
      summary:
          'LAN Device: ${device.hostName.isEmpty ? "Unknown" : device.hostName}',
      risk: VulnerabilityRisk.info,
      evidence:
          'IP: ${device.ip}, MAC: ${device.mac}, Vendor: ${device.vendor}',
      remediation:
          'Verify this device is yours. Malicious devices often hide in the LAN.',
    );
  }
}
