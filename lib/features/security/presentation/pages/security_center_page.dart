import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torcav/core/l10n/app_localizations.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/extensions/notification_context_extensions.dart';
import 'package:torcav/core/network/network_context_type.dart';
import '../bloc/security_bloc.dart';
import 'breach_monitor_page.dart';
import 'router_hardening_wizard_page.dart';
import '../../../../core/theme/neon_widgets.dart';
import '../widgets/dns_security_card.dart';
import '../widgets/network_security_card.dart';
import '../widgets/public_wifi_safety_card.dart';
import '../widgets/scan_overview_card.dart';
import '../widgets/security_audit_section.dart';
import '../widgets/security_alerts.dart';
import '../widgets/security_header.dart';
import '../widgets/security_timeline_view.dart';
import 'package:torcav/core/theme/semantic_colors.dart';

class SecurityCenterPage extends StatelessWidget {
  const SecurityCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SecurityBloc>()..add(SecurityStarted()),
      child: const _SecurityCenterView(),
    );
  }
}

class _SecurityCenterView extends StatelessWidget {
  const _SecurityCenterView();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          l10n.defenseTitle,
          style: GoogleFonts.schibstedGrotesk(
            fontWeight: FontWeight.w900,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        actions: [
          BlocBuilder<SecurityBloc, SecurityState>(
            builder: (context, state) {
              final isLoading =
                  state is SecurityLoading ||
                  (state is SecurityLoaded && state.isDnsLoading);
              return IconButton(
                tooltip: l10n.refresh,
                icon:
                    isLoading
                        ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: scheme.primary,
                          ),
                        )
                        : const Icon(Icons.refresh_rounded),
                onPressed:
                    isLoading
                        ? null
                        : () {
                          context.read<SecurityBloc>().add(SecurityStarted());
                        },
              );
            },
          ),
        ],
      ),
      body: BlocConsumer<SecurityBloc, SecurityState>(
        listenWhen:
            (prev, curr) =>
                curr is SecurityLoaded &&
                curr.suppressedDeepScanContext != null &&
                (prev is! SecurityLoaded ||
                    prev.suppressedDeepScanContext !=
                        curr.suppressedDeepScanContext),
        listener: (context, state) {
          if (state is! SecurityLoaded) return;
          final ctx = state.suppressedDeepScanContext;
          if (ctx == null) return;
          final label =
              ctx == NetworkContextType.public
                  ? l10n.publicContextLabel
                  : l10n.guestContextLabel;
          context.showWarning(l10n.deepScanSuppressed(label));
        },
        builder: (context, state) {
          if (state is SecurityInitial || state is SecurityLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is SecurityLoaded) {
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── System Status & Score ──
                  SecurityCenterBentoHeader(state: state),
                  const SizedBox(height: 24),

                  // ── Critical Alerts ──
                  EvilTwinAlertBanner(state: state),
                  WpsWarningCard(state: state),

                  // ── Quick Telemetry ──
                  if (state.scanSummary != null) ...[
                    ScanOverviewCard(summary: state.scanSummary!),
                    const SizedBox(height: 24),
                  ],

                  // ── Public Wi-Fi safety panel ──
                  if (state.connectedContext == NetworkContextType.public ||
                      state.connectedContext == NetworkContextType.guest) ...[
                    PublicWifiSafetyCard(
                      context: state.connectedContext!,
                      onRunDnsTest:
                          () => context.read<SecurityBloc>().add(
                            const SecurityDnsTestRequested(),
                          ),
                    ),
                    const SizedBox(height: 20),
                  ],

                  // ── Protocol Integrity (MOVED UP) ──
                  NeonSectionHeader(
                    label: l10n.dnsSecurityTest,
                    icon: Icons.dns_rounded,
                    color: scheme.secondary,
                  ),
                  const SizedBox(height: 16),
                  DnsSecurityCard(state: state),
                  const SizedBox(height: 32),

                  // ── Deep Audit (folded-in Vulnerability Lab) ──
                  const SecurityAuditSection(),
                  const SizedBox(height: 24),

                  // ── Router hardening entry point ──
                  NeonCard(
                    glowColor: scheme.tertiary,
                    glowIntensity: 0.06,
                    onTap:
                        () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const RouterHardeningWizardPage(),
                          ),
                        ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.shield_moon_rounded,
                          color: scheme.tertiary,
                          size: 28,
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.hardenRouterTitle,
                                style: GoogleFonts.schibstedGrotesk(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                l10n.hardenRouterSubtitle,
                                style: GoogleFonts.schibstedGrotesk(
                                  color: scheme.onSurfaceVariant,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.chevron_right_rounded,
                          color: scheme.onSurfaceVariant,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ── Credential breach monitor entry point ──
                  NeonCard(
                    glowColor: scheme.secondary,
                    glowIntensity: 0.06,
                    onTap:
                        () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const BreachMonitorPage(),
                          ),
                        ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.travel_explore_rounded,
                          color: scheme.secondary,
                          size: 28,
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.breachMonitorTitle,
                                style: GoogleFonts.schibstedGrotesk(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                l10n.breachMonitorSubtitle,
                                style: GoogleFonts.schibstedGrotesk(
                                  color: scheme.onSurfaceVariant,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.chevron_right_rounded,
                          color: scheme.onSurfaceVariant,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),

                  // ── Network Topology ──
                  FoldableNeonSection(
                    label: l10n.networkSecurity,
                    icon: Icons.hub_rounded,
                    color: scheme.primary,
                    initiallyExpanded: true,
                    infoBadge: InfoIconButton(
                      title: l10n.netSecInfoTitle,
                      body: l10n.netSecInfoDesc,
                      color: scheme.primary,
                    ),
                    child: NetworkSecurityCard(
                      knownNetworks: state.knownNetworks,
                      trustedProfiles: state.trustedNetworkProfiles,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // ── Mission Log ──
                  FoldableNeonSection(
                    label: l10n.securityTimeline,
                    icon: Icons.terminal_rounded,
                    color: scheme.tertiary,
                    child: SecurityTimelineView(events: state.recentEvents),
                  ),
                ],
              ),
            );
          }

          if (state is SecurityError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.gpp_bad_rounded,
                    size: 64,
                    color: context.semantic.critical,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.securityAssessmentFailed,
                    style: GoogleFonts.schibstedGrotesk(
                      color: context.semantic.critical,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Text(
                      state.message,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.schibstedGrotesk(
                        color: scheme.onSurface.withValues(alpha: 0.7),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed:
                        () =>
                            context.read<SecurityBloc>().add(SecurityStarted()),
                    icon: const Icon(Icons.refresh_rounded),
                    label: Text(l10n.retryAnalytics),
                  ),
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
