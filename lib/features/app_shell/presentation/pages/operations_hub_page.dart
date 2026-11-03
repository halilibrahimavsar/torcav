import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:torcav/core/router/routes.dart';
import '../../../../core/theme/app_typography.dart';
import 'tab_scroll_inset.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:torcav/core/l10n/app_localizations.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/l10n/relative_time.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/neon_widgets.dart';
import '../bloc/operations_status_cubit.dart';
import 'package:torcav/core/theme/semantic_colors.dart';
import 'package:torcav/core/settings/app_settings.dart';
import 'package:torcav/core/settings/app_settings_store.dart';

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

    final store = getIt<AppSettingsStore>();

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        centerTitle: false,
        titleSpacing: 20,
        title: Text(l10n.navOperations),
      ),
      body: StreamBuilder<AppSettings>(
        stream: store.changes,
        initialData: store.value,
        builder: (context, settingsSnapshot) {
          final settings = settingsSnapshot.data ?? const AppSettings();
          return BlocBuilder<OperationsStatusCubit, OperationsStatus>(
            builder:
                (context, status) =>
                    _buildList(context, l10n, scheme, status, store, settings),
          );
        },
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    AppLocalizations l10n,
    ColorScheme scheme,
    OperationsStatus status,
    AppSettingsStore store,
    AppSettings settings,
  ) {
    var delay = 60;
    int nextDelay() => delay += 30;
    final expert = settings.isProMode;

    return RefreshIndicator(
      color: scheme.primary,
      backgroundColor: scheme.surface,
      onRefresh: () => context.read<OperationsStatusCubit>().load(),
      child: ListView(
        padding: EdgeInsets.fromLTRB(20, 0, 20, TabScrollInset.of(context)),
        children: [
          _GroupHeader(label: l10n.opsGroupSpeed, color: scheme.primary),
          _OperationRow(
            title: l10n.speedHubTitle,
            subtitle: _speedStatus(l10n, status) ?? l10n.opsSpeedSubtitle,
            icon: Icons.speed_rounded,
            color: scheme.primary,
            onTap: () => context.push(AppRoutes.speedHub),
            delay: nextDelay(),
          ),

          _GroupHeader(label: l10n.opsGroupCoverage, color: scheme.primary),
          _OperationRow(
            title: l10n.heatmapTooltip,
            subtitle: l10n.opsHeatmapSubtitle,
            icon: Icons.map_outlined,
            color: scheme.primary,
            onTap: () => context.push(AppRoutes.heatmap),
            delay: nextDelay(),
          ),

          _GroupHeader(label: l10n.opsGroupSecurity, color: scheme.primary),
          _OperationRow(
            title: l10n.securityLabel,
            subtitle: _alertStatus(l10n, status) ?? l10n.opsSecuritySubtitle,
            highlighted: (status.unreadAlerts ?? 0) > 0,
            icon: Icons.shield_outlined,
            color:
                (status.unreadAlerts ?? 0) > 0
                    ? context.semantic.warning
                    : scheme.primary,
            onTap: () => context.push(AppRoutes.security),
            delay: nextDelay(),
          ),

          _GroupHeader(label: l10n.opsGroupReports, color: scheme.primary),
          _OperationRow(
            title: l10n.reportsTitle,
            subtitle: l10n.opsReportsSubtitle,
            icon: Icons.description_outlined,
            color: scheme.primary,
            onTap: () => context.push(AppRoutes.reports),
            delay: nextDelay(),
          ),

          // Expert depth: one switch, right where the tools are. Off, it
          // says what turning it on adds instead of hiding that it exists.
          Padding(
            padding: const EdgeInsets.only(top: 18, bottom: 4),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.toolsExpertGroup,
                    style: context.type.section.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
                Text(
                  l10n.expertViewTitle,
                  style: context.type.label.copyWith(color: scheme.onSurface),
                ),
                const SizedBox(width: 8),
                Switch(
                  value: expert,
                  onChanged:
                      (value) =>
                          store.update(settings.copyWith(isProMode: value)),
                ),
              ],
            ),
          ),
          if (!expert)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: scheme.outlineVariant),
              ),
              child: Text(
                l10n.toolsExpertHint,
                style: context.type.bodySmall.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            )
          else ...[
            const SizedBox(height: 6),
            _OperationRow(
              title: l10n.spectrumOptimizationCaps,
              subtitle: l10n.spectrumOptimizationOpsSubtitle,
              icon: Icons.auto_graph_rounded,
              color: scheme.onSurfaceVariant,
              onTap: () => context.push(AppRoutes.spectrum),
              delay: nextDelay(),
            ),
            _OperationRow(
              title: l10n.toolsNearbyNetworks,
              subtitle: l10n.toolsNearbyNetworksSubtitle,
              icon: Icons.wifi_find_rounded,
              color: scheme.onSurfaceVariant,
              onTap: () => context.push(AppRoutes.nearbyNetworks),
              delay: nextDelay(),
            ),
            _OperationRow(
              title: l10n.pingStabilizerTitle,
              subtitle: l10n.pingStabilizerSubtitle,
              icon: Icons.dns_outlined,
              color: scheme.onSurfaceVariant,
              onTap: () => context.push(AppRoutes.pingStabilizer),
              delay: nextDelay(),
            ),
            _OperationRow(
              title: l10n.profileTitle,
              subtitle: l10n.opsProfileSubtitle,
              icon: Icons.badge_outlined,
              color: scheme.onSurfaceVariant,
              onTap: () => context.push(AppRoutes.profile),
              delay: nextDelay(),
            ),
          ],
        ],
      ),
    );
  }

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
        child: NeonSectionHeader(label: label, color: color),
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
        child: Container(
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: highlighted ? color : scheme.outlineVariant,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(20),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 14,
                ),
                child: Row(
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(9),
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.12),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: color.withValues(alpha: 0.25),
                            ),
                          ),
                          child: Icon(icon, color: color, size: 22),
                        ),
                        if (highlighted)
                          Positioned(
                            top: -1,
                            right: -1,
                            child: PulsingDot(size: 8, color: color),
                          ),
                      ],
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.type.section.copyWith(
                              color:
                                  Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? color.withValues(alpha: 0.95)
                                      : AppColors.textPrimaryLight,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              PulsingDot(
                                color:
                                    highlighted
                                        ? color
                                        : color.withValues(alpha: 0.75),
                                size: 6,
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  subtitle,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: context.type.bodySmall.copyWith(
                                    color:
                                        highlighted
                                            ? color
                                            : scheme.onSurfaceVariant,
                                    fontWeight:
                                        highlighted
                                            ? FontWeight.w700
                                            : FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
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
      ),
    );
  }
}
