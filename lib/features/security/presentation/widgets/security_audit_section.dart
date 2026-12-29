import 'package:flutter/material.dart';

import '../../../heatmap/domain/services/connected_signal_service.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/neon_widgets.dart';
import '../../../wifi_scan/domain/entities/wifi_network.dart';
import '../../../wifi_scan/domain/services/scan_session_store.dart';
import '../../domain/entities/dns_test_result.dart';
import '../../domain/entities/vulnerability.dart';
import '../../domain/usecases/dns_leak_test_usecase.dart';
import '../../domain/usecases/security_analyzer.dart';
import '../extensions/vulnerability_extensions.dart';
import 'package:torcav/core/theme/app_typography.dart';

/// On-demand deep security audit, embedded inside the Security Center.
///
/// Runs the encryption, DNS-leak and network-environment tests that used to
/// live in the standalone Vulnerability Lab. The always-on Security Center
/// covers live posture; this section is the manual, comprehensive sweep.
class SecurityAuditSection extends StatefulWidget {
  const SecurityAuditSection({super.key});

  @override
  State<SecurityAuditSection> createState() => _SecurityAuditSectionState();
}

class _SecurityAuditSectionState extends State<SecurityAuditSection> {
  final SecurityAnalyzer _analyzer = getIt<SecurityAnalyzer>();
  final ScanSessionStore _sessionStore = getIt<ScanSessionStore>();
  final DnsLeakTestUsecase _dnsTest = getIt<DnsLeakTestUsecase>();

  bool _isRunning = false;
  bool _hasRun = false;
  List<_TestSection> _results = [];

  List<WifiNetwork> _scannedNetworks() {
    final snapshot = _sessionStore.latest;
    if (snapshot == null) return [];
    return snapshot.networks.map((n) => n.toWifiNetwork()).toList();
  }

  /// The BSSID the phone is on, so "your network" means that one network —
  /// not every access point the last scan happened to hear.
  Future<String?> _connectedBssid() async {
    try {
      final signal = await getIt<ConnectedSignalService>().getConnectedSignal();
      final bssid = signal?.bssid.toLowerCase();
      if (bssid == null || bssid.isEmpty || bssid == '02:00:00:00:00:00') {
        return null;
      }
      return bssid;
    } catch (_) {
      return null;
    }
  }

  Future<void> _runAllTests() async {
    setState(() {
      _isRunning = true;
      _results = [];
    });

    final l10n = context.l10n;
    final networks = _scannedNetworks();
    final bssid = await _connectedBssid();
    if (!mounted) return;
    final connected = [
      for (final n in networks)
        if (bssid != null && n.bssid.toLowerCase() == bssid) n,
    ];
    final nearby = [
      for (final n in networks)
        if (bssid == null || n.bssid.toLowerCase() != bssid) n,
    ];
    final sections = <_TestSection>[];

    // ── Test 1: Network Encryption Analysis ──
    // Only the connected network: a neighbour's open Wi-Fi reported here
    // read as "your network has no encryption".
    final encryptionFindings = <Vulnerability>[];
    for (final net in connected) {
      final assessment = _analyzer.assess(net, localBaseline: networks);
      encryptionFindings.addAll(assessment.findings);
    }
    final seen = <String>{};
    final uniqueFindings =
        encryptionFindings.where((v) {
          if (seen.contains(v.title)) return false;
          seen.add(v.title);
          return true;
        }).toList();

    sections.add(
      _TestSection(
        title: l10n.encryptionAndConfigTitle,
        icon: Icons.lock_outline_rounded,
        findings: uniqueFindings,
        notTested: connected.isEmpty,
      ),
    );

    // ── Test 2: DNS Leak Test ──
    final dnsFindings = <Vulnerability>[];
    final dnsResult = await _dnsTest(null);
    dnsResult.fold(
      (_) => dnsFindings.add(
        Vulnerability(
          title: l10n.dnsTestFailedTitle,
          description: l10n.dnsTestFailedDesc,
          severity: VulnerabilitySeverity.info,
          recommendation: l10n.retryInternetConnection,
        ),
      ),
      (result) {
        if (result.isHijacked) {
          dnsFindings.add(
            Vulnerability(
              title: l10n.dnsHijackingDetectedTitle,
              description: l10n.dnsHijackingDetectedDesc,
              severity: VulnerabilitySeverity.critical,
              recommendation: l10n.dnsHijackingRecommendation,
            ),
          );
        }
        if (result.status == DnsSecurityStatus.warning) {
          dnsFindings.add(
            Vulnerability(
              title: l10n.dnsConfigWarningTitle,
              description: l10n.dnsConfigWarningDesc,
              severity: VulnerabilitySeverity.medium,
              recommendation: l10n.dnsConfigRecommendation,
            ),
          );
        }
      },
    );
    sections.add(
      _TestSection(
        title: l10n.dnsSecurityTitle,
        icon: Icons.dns_rounded,
        findings: dnsFindings,
      ),
    );

    // ── Test 3: Network Environment ──
    final envFindings = <Vulnerability>[];
    // Neighbours only — the connected network is covered by test 1.
    final openNets =
        nearby.where((n) => n.security == SecurityType.open).length;
    if (openNets > 0) {
      envFindings.add(
        Vulnerability(
          title: l10n.openNetworksNearbyTitle(openNets),
          description: l10n.openNetworksNearbyDesc(openNets),
          severity: VulnerabilitySeverity.info,
          recommendation: l10n.vpnRecommendation,
        ),
      );
    }
    final wpsNets = nearby.where((n) => n.hasWps == true).length;
    if (wpsNets > 0) {
      envFindings.add(
        Vulnerability(
          title: l10n.wpsEnabledNearbyTitle(wpsNets),
          description: l10n.wpsEnabledNearbyDesc(wpsNets),
          severity: VulnerabilitySeverity.medium,
          recommendation: l10n.wpsRecommendation,
        ),
      );
    }
    sections.add(
      _TestSection(
        title: l10n.environmentScanTitle,
        icon: Icons.radar_rounded,
        findings: envFindings,
      ),
    );

    if (mounted) {
      setState(() {
        _isRunning = false;
        _hasRun = true;
        _results = sections;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final networks = _scannedNetworks();
    final totalFindings = _results.fold<int>(
      0,
      (sum, s) => sum + s.findings.length,
    );
    // Without the connected network tested there is no "all clear".
    final incomplete = _results.any((s) => s.notTested);
    final summaryColor =
        totalFindings > 0
            ? scheme.error
            : incomplete
            ? scheme.onSurfaceVariant
            : scheme.tertiary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        NeonSectionHeader(
          label: l10n.vulnLabTitle,
          icon: Icons.biotech_rounded,
          color: scheme.secondary,
        ),
        const SizedBox(height: 12),

        // ── Run control ──
        NeonCard(
          glowColor: scheme.primary,
          glowIntensity: 0.08,
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Text(
                l10n.vulnLabSubtitle,
                style: GoogleFonts.schibstedGrotesk(
                  color: scheme.onSurfaceVariant,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              if (networks.isEmpty)
                Text(
                  l10n.vulnLabNoNetwork,
                  style: GoogleFonts.schibstedGrotesk(
                    color: scheme.error,
                    fontSize: 13,
                  ),
                  textAlign: TextAlign.center,
                )
              else
                _isRunning
                    ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: scheme.primary,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          l10n.vulnLabRunning,
                          style: context.type.label.copyWith(
                            color: scheme.primary.withValues(alpha: 0.6),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    )
                    : NeonButton(
                      onPressed: _runAllTests,
                      label: l10n.vulnLabRunAll,
                      icon: Icons.play_arrow_rounded,
                      color: scheme.primary,
                    ),
            ],
          ),
        ),

        // ── Summary ──
        if (_hasRun && !_isRunning) ...[
          const SizedBox(height: 16),
          NeonCard(
            glowColor: summaryColor,
            glowIntensity: 0.10,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Icon(
                  totalFindings > 0
                      ? Icons.warning_amber_rounded
                      : incomplete
                      ? Icons.help_outline_rounded
                      : Icons.verified_rounded,
                  color: summaryColor,
                  size: 28,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    totalFindings > 0
                        ? l10n.vulnLabFoundCount(totalFindings)
                        : incomplete
                        ? l10n.auditPartialClear
                        : l10n.vulnLabAllClear,
                    style: GoogleFonts.schibstedGrotesk(
                      color: summaryColor,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],

        // ── Test sections ──
        ..._results.map(
          (section) => Padding(
            padding: const EdgeInsets.only(top: 20),
            child: _buildTestSection(context, section),
          ),
        ),
      ],
    );
  }

  Widget _buildTestSection(BuildContext context, _TestSection section) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    final hasIssues = section.findings.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        NeonSectionHeader(
          label: section.title,
          icon: section.icon,
          color:
              hasIssues
                  ? scheme.error
                  : section.notTested
                  ? scheme.onSurfaceVariant
                  : scheme.tertiary,
        ),
        const SizedBox(height: 12),
        if (section.notTested)
          NeonCard(
            glowColor: scheme.outline,
            glowIntensity: 0.04,
            child: Row(
              children: [
                Icon(
                  Icons.help_outline_rounded,
                  color: scheme.onSurfaceVariant,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.auditConnectedNotTested,
                    style: GoogleFonts.schibstedGrotesk(
                      color: scheme.onSurfaceVariant,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          )
        else if (section.findings.isEmpty)
          NeonCard(
            glowColor: scheme.tertiary,
            glowIntensity: 0.04,
            child: Row(
              children: [
                Icon(
                  Icons.check_circle_outline_rounded,
                  color: scheme.tertiary,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.noIssuesDetected,
                    style: GoogleFonts.schibstedGrotesk(
                      color: scheme.tertiary,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          )
        else
          ...section.findings.map(
            (v) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _VulnerabilityCard(vulnerability: v),
            ),
          ),
      ],
    );
  }
}

class _TestSection {
  final String title;
  final IconData icon;
  final List<Vulnerability> findings;

  /// The test could not run, so an empty [findings] means nothing.
  final bool notTested;

  const _TestSection({
    required this.title,
    required this.icon,
    required this.findings,
    this.notTested = false,
  });
}

class _VulnerabilityCard extends StatelessWidget {
  final Vulnerability vulnerability;

  const _VulnerabilityCard({required this.vulnerability});

  Color _severityColor(ColorScheme scheme) {
    return switch (vulnerability.severity) {
      VulnerabilitySeverity.critical => scheme.error,
      VulnerabilitySeverity.high => const Color(0xFFFF6B35),
      VulnerabilitySeverity.medium => const Color(0xFFFFB300),
      VulnerabilitySeverity.low => scheme.primary,
      VulnerabilitySeverity.info => scheme.onSurfaceVariant,
    };
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = _severityColor(scheme);

    return NeonCard(
      glowColor: color,
      glowIntensity: 0.06,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: color.withValues(alpha: 0.4)),
                ),
                child: Text(
                  vulnerability.severity.localized(context),
                  style: context.type.label.copyWith(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  vulnerability.localizedTitle(context),
                  style: context.type.label.copyWith(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            vulnerability.localizedDescription(context),
            style: GoogleFonts.schibstedGrotesk(
              color: scheme.onSurface.withValues(alpha: 0.8),
              fontSize: 13,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: scheme.primary.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: scheme.primary.withValues(alpha: 0.15)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.lightbulb_outline_rounded,
                  color: scheme.primary.withValues(alpha: 0.6),
                  size: 14,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    vulnerability.localizedRecommendation(context),
                    style: GoogleFonts.schibstedGrotesk(
                      color: scheme.onSurfaceVariant,
                      fontSize: 12,
                      height: 1.3,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
