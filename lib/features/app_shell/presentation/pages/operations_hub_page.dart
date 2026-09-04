import 'package:flutter/material.dart';
import 'tab_scroll_inset.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:torcav/core/l10n/app_localizations.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/l10n/relative_time.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/neon_widgets.dart';
import '../../../heatmap/presentation/pages/heatmap_page.dart';
import '../../../monitoring/presentation/pages/spectrum_optimization_page.dart';
import '../../../performance/presentation/pages/speed_hub_page.dart';
import '../../../ping_stabilizer/presentation/pages/ping_stabilizer_page.dart';
import '../../../reports/presentation/pages/reports_page.dart';
import '../../../security/presentation/pages/security_center_page.dart';
import '../../../settings/presentation/pages/settings_page.dart';
import '../bloc/operations_status_cubit.dart';
import 'profile_hub_page.dart';

/// Operations hub — every command center grouped by the question it answers,
/// so the user can find a feature by its purpose rather than scan a flat grid.
///
/// Rows rather than a two-column grid of tiles: the tiles cost four section
/// headers for six entries, left single-card groups sitting beside a hole, and
/// squeezed their labels down to 10 px. A row has space for a readable name
/// and, where one is a cheap read away, what that tool currently says.
class OperationsHubPage extends StatelessWidget {
  const OperationsHubPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OperationsStatusCubit>(
      create: (_) => getIt<OperationsStatusCubit>()..load(),
      child: const _OperationsHubView(),
    );
  }
}

class _OperationsHubView extends StatelessWidget {
  const _OperationsHubView();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BlocBuilder<OperationsStatusCubit, OperationsStatus>(
        builder: (context, status) {
          var delay = 100;
          int nextDelay() => delay += 40;

          return RefreshIndicator(
            color: scheme.primary,
            backgroundColor: scheme.surfaceContainerHigh,
            onRefresh: () => context.read<OperationsStatusCubit>().load(),
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                20,
                16,
                20,
                TabScrollInset.of(context),
              ),
              children: [
                _GroupHeader(
                  label: l10n.opsGroupSecurity,
                  color: scheme.secondary,
                ),
                _OperationRow(
                  title: l10n.securityLabel,
                  subtitle:
                      _alertStatus(l10n, status) ?? l10n.opsSecuritySubtitle,
                  highlighted: (status.unreadAlerts ?? 0) > 0,
                  icon: Icons.security_rounded,
                  color: Colors.indigoAccent,
                  onTap: () => _push(context, const SecurityCenterPage()),
                  delay: nextDelay(),
                ),

                _GroupHeader(label: l10n.opsGroupSpeed, color: scheme.primary),
                _OperationRow(
                  title: l10n.speedHubTitle,
                  subtitle: _speedStatus(l10n, status) ?? l10n.opsSpeedSubtitle,
                  icon: Icons.speed_rounded,
                  color: scheme.primary,
                  onTap: () => _push(context, const SpeedHubPage()),
                  delay: nextDelay(),
                ),
                _OperationRow(
                  title: l10n.pingStabilizerTitle,
                  subtitle: l10n.pingStabilizerSubtitle,
                  icon: Icons.shield_rounded,
                  color: scheme.secondary,
                  onTap: () => _push(context, const PingStabilizerPage()),
                  delay: nextDelay(),
                ),

                _GroupHeader(
                  label: l10n.opsGroupCoverage,
                  color: scheme.tertiary,
                ),
                _OperationRow(
                  title: l10n.spectrumOptimizationCaps,
                  subtitle: l10n.spectrumOptimizationOpsSubtitle,
                  icon: Icons.auto_graph_rounded,
                  color: scheme.secondary,
                  onTap: () => _push(context, const SpectrumOptimizationPage()),
                  delay: nextDelay(),
                ),
                _OperationRow(
                  title: l10n.heatmapTooltip,
                  subtitle: l10n.opsHeatmapSubtitle,
                  icon: Icons.map_rounded,
                  color: Colors.cyanAccent,
                  onTap: () => _push(context, const HeatmapPage()),
                  delay: nextDelay(),
                ),

                _GroupHeader(
                  label: l10n.opsGroupReports,
                  color: scheme.outline,
                ),
                _OperationRow(
                  title: l10n.reportsTitle,
                  subtitle: l10n.opsReportsSubtitle,
                  icon: Icons.analytics_outlined,
                  color: scheme.outline,
                  onTap: () => _push(context, const ReportsPage()),
                  delay: nextDelay(),
                ),

                // Folded in from the side drawer: the app used to be reachable
                // through four navigation surfaces, three of which led to the
                // same handful of places.
                _GroupHeader(
                  label: l10n.opsGroupApp,
                  color: scheme.onSurfaceVariant,
                ),
                _OperationRow(
                  title: l10n.profileTitle,
                  subtitle: l10n.opsProfileSubtitle,
                  icon: Icons.badge_outlined,
                  color: scheme.secondary,
                  onTap: () => _push(context, const ProfileHubPage()),
                  delay: nextDelay(),
                ),
                _OperationRow(
                  title: l10n.settingsTitle,
                  subtitle: l10n.opsSettingsSubtitle,
                  icon: Icons.settings_outlined,
                  color: scheme.onSurfaceVariant,
                  onTap: () => _push(context, const SettingsPage()),
                  delay: nextDelay(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  /// Null while the count is still unknown — "no open alerts" is a claim, not
  /// a loading state.
  String? _alertStatus(AppLocalizations l10n, OperationsStatus status) {
    final unread = status.unreadAlerts;
    if (unread == null) return null;
    return unread == 0 ? l10n.opsStatusNoAlerts : l10n.opsStatusAlerts(unread);
  }

  String? _speedStatus(AppLocalizations l10n, OperationsStatus status) {
    final last = status.lastSpeedTest;
    if (last == null) return null;
    return l10n.opsStatusLastSpeed(
      RelativeTime.format(l10n, last.recordedAt),
      last.downloadMbps.toStringAsFixed(last.downloadMbps >= 100 ? 0 : 1),
    );
  }

  void _push(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }
}

class _GroupHeader extends StatelessWidget {
  const _GroupHeader({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 10),
      child: StaggeredEntry(
        delay: const Duration(milliseconds: 50),
        child: NeonSectionHeader(
          label: label,
          icon: Icons.hub_rounded,
          color: color,
        ),
      ),
    );
  }
}

// ── Operation row ───────────────────────────────────────────────────────────

class _OperationRow extends StatelessWidget {
  const _OperationRow({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
    required this.delay,
    this.highlighted = false,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  final int delay;

  /// Draws the status in the row's accent when it is something to act on.
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return StaggeredEntry(
      delay: Duration(milliseconds: delay),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(16),
            child: Ink(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: scheme.surface.withValues(alpha: 0.4),
                border: Border.all(color: color.withValues(alpha: 0.28)),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                      border: Border.all(color: color.withValues(alpha: 0.25)),
                    ),
                    child: Icon(icon, color: color, size: 22),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: GoogleFonts.orbitron(
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                    ? color.withValues(alpha: 0.95)
                                    : AppColors.textPrimaryLight,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.6,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          subtitle,
                          style: GoogleFonts.rajdhani(
                            color:
                                highlighted ? color : scheme.onSurfaceVariant,
                            fontSize: 14,
                            height: 1.25,
                            fontWeight:
                                highlighted ? FontWeight.w700 : FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: scheme.onSurfaceVariant.withValues(alpha: 0.7),
                    size: 22,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
