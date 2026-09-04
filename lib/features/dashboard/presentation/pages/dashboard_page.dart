import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../app_shell/presentation/pages/tab_scroll_inset.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/neon_widgets.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/extensions/notification_context_extensions.dart';
import '../../../diagnostics/domain/entities/root_cause_category.dart';
import '../../../performance/presentation/pages/speed_hub_page.dart';
import '../../../ping_stabilizer/presentation/bloc/ping_stabilizer_cubit.dart';
import '../../../ping_stabilizer/presentation/widgets/stabilizer_toggle_card.dart';
import 'package:torcav/core/network/network_context_type.dart';
import '../../../security/domain/entities/security_assessment.dart';
import '../../../security/domain/services/network_context_resolver.dart';
import '../../../security/presentation/bloc/notification/notification_bloc.dart';
import '../../../security/presentation/extensions/vulnerability_extensions.dart';
import '../../../security/presentation/pages/router_hardening_wizard_page.dart';
import '../../../wifi_scan/domain/entities/channel_rating.dart';
import '../bloc/dashboard_cubit.dart';
import '../bloc/dashboard_state.dart';
import '../widgets/activity_timeline.dart';
import '../widgets/health_hero_card.dart';
import '../widgets/live_metrics_bento.dart';
import '../widgets/gamification_tasks_card.dart';
import 'notification_sheet.dart';

part 'dashboard_connection_bar.dart';
part 'dashboard_sections.dart';
part 'dashboard_context_sheet.dart';

/// Dashboard — radial hero + bento metrics + activity timeline. Pulls live
/// data from every major feature (security, wifi scan, signal, speed test,
/// notifications) and animates value transitions.
class DashboardPage extends StatelessWidget {
  final void Function(String destination) onNavigate;

  const DashboardPage({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;

    return MultiBlocProvider(
      providers: [
        BlocProvider<DashboardCubit>(
          create: (_) => getIt<DashboardCubit>()..load(),
        ),
        BlocProvider<NotificationBloc>(
          create: (_) => getIt<NotificationBloc>()..add(LoadNotifications()),
        ),
      ],
      child: BlocBuilder<DashboardCubit, DashboardState>(
        builder: (context, state) {
          final isConnected = state is DashboardSuccess && state.isConnected;
          final accentColor = isConnected ? scheme.primary : scheme.error;
          final statusLabel =
              isConnected
                  ? l10n.connectedStatusCaps
                  : l10n.disconnectedStatusCaps;

          return Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              centerTitle: true,
              title: NeonText(
                l10n.appTitle,
                style: GoogleFonts.orbitron(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  letterSpacing: 4,
                  color: scheme.primary,
                ),
                glowRadius: 15,
              ),
              actions: [
                BlocConsumer<NotificationBloc, NotificationState>(
                  listener: (context, state) {
                    if (state is NotificationError) {
                      context.showError(state.message);
                    }
                  },
                  builder: (context, state) {
                    int unreadCount = 0;
                    if (state is NotificationLoaded) {
                      unreadCount = state.unreadCount;
                    }
                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        NeonIconButton(
                          icon: Icons.notifications_none_rounded,
                          onTap: () => _showNotificationSheet(context),
                          tooltip: l10n.securityAlertsTooltip,
                        ),
                        if (unreadCount > 0)
                          Positioned(
                            right: 8,
                            top: 8,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: scheme.error,
                                shape: BoxShape.circle,
                              ),
                              constraints: const BoxConstraints(
                                minWidth: 16,
                                minHeight: 16,
                              ),
                              child: Text(
                                unreadCount > 9 ? '9+' : unreadCount.toString(),
                                style: context.type.caption.copyWith(
                                  color: scheme.onError,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
                const SizedBox(width: 8),
              ],
            ),
            body: RefreshIndicator(
              color: scheme.primary,
              backgroundColor: scheme.surfaceContainerHigh,
              onRefresh: () => context.read<DashboardCubit>().load(),
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(
                  16,
                  8,
                  16,
                  TabScrollInset.of(context),
                ),
                children: [
                  if (state is DashboardLoading || state is DashboardInitial)
                    const Center(child: CircularProgressIndicator())
                  else if (state is DashboardSuccess) ...[
                    // ── Connection bar: status + SSID + signal, hero'nun
                    //    üstünde — tıklayınca detay açar, rozet bağlam seçer ──
                    StaggeredEntry(
                      delay: const Duration(milliseconds: 40),
                      child: _ConnectionBar(
                        isConnected: isConnected,
                        accentColor: accentColor,
                        statusLabel: statusLabel,
                        ssid: state.ssid,
                        needsLocationForSsid: state.needsLocationForSsid,
                        signalQualityPct: state.signalQualityPct,
                        networkContext:
                            state.connectedBssid != null
                                ? (state.connectedContext ??
                                    NetworkContextType.unknown)
                                : null,
                        onRefresh: () => context.read<DashboardCubit>().load(),
                        onTapContext:
                            () => _showContextOverrideSheet(context, state),
                        onShowDetails:
                            () => _showConnectionDetails(context, state),
                        onGrantLocation:
                            () => _grantLocationPermission(context),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // ── Hero: health score + one plain-language action (P2) ──
                    StaggeredEntry(
                      delay: const Duration(milliseconds: 80),
                      child: HealthHeroCard(
                        score:
                            state.networkHealthScore?.totalScore ??
                            state.securityScore,
                        isConnected: isConnected,
                        diagnosis: state.diagnosis,
                        onTapScore:
                            () =>
                                state.worstAssessment != null
                                    ? _showScoreExplanation(
                                      context,
                                      state.worstAssessment!,
                                    )
                                    : onNavigate('security'),
                        onAction:
                            (category) => _handleHeroAction(context, category),
                        onFullDiagnosis: () => _openSpeedDoctor(context),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ── Depth, in three sections the user opens on its
                    //    own. One accordion used to hold all of this at
                    //    once, so a single tap produced a wall. ──
                    StaggeredEntry(
                      delay: const Duration(milliseconds: 240),
                      child: _DashboardSection(
                        label: l10n.livePulse,
                        icon: Icons.monitor_heart_rounded,
                        color: scheme.primary,
                        children: [
                          LiveMetricsBento(
                            signalQualityPct: state.signalQualityPct,
                            rssiHistory: state.rssiHistory,
                            scoreHistory: state.scoreHistory,
                            channelRatings: state.channelRatings,
                            newDeviceCount: state.newDeviceCount,
                            recentEvents: state.recentEvents,
                            lastDownloadMbps: state.lastSpeedTest?.downloadMbps,
                            lastUploadMbps: state.lastSpeedTest?.uploadMbps,
                            lastSpeedTestAt: state.lastSpeedTest?.recordedAt,
                            onTapSignal: () => onNavigate('monitor/channels'),
                            onTapScore:
                                () =>
                                    state.worstAssessment != null
                                        ? _showScoreExplanation(
                                          context,
                                          state.worstAssessment!,
                                        )
                                        : onNavigate('security'),
                            onTapChannels: () => onNavigate('monitor/channels'),
                            onTapDevices: () => onNavigate('wifi'),
                            onTapThreats: () => _showNotificationSheet(context),
                            onTapSpeed: () => onNavigate('performance'),
                          ),
                          const SizedBox(height: 16),
                          // IP and gateway have no other home on this screen;
                          // the SSID does (the connection bar), so it is not
                          // repeated here.
                          _NetworkIdStrip(ip: state.ip, gateway: state.gateway),
                        ],
                      ),
                    ),

                    StaggeredEntry(
                      delay: const Duration(milliseconds: 280),
                      child: _DashboardSection(
                        label: l10n.dashSectionTools,
                        icon: Icons.build_rounded,
                        color: scheme.secondary,
                        children: [
                          if (state.networkHealthScore != null &&
                              state
                                  .networkHealthScore!
                                  .recommendedTasks
                                  .isNotEmpty) ...[
                            GamificationTasksCard(
                              tasks: state.networkHealthScore!.recommendedTasks,
                              onTapTask: (task) {
                                if (task.deepLinkRoute != null) {
                                  onNavigate(task.deepLinkRoute!);
                                }
                              },
                            ),
                            const SizedBox(height: 16),
                          ],
                          BlocProvider<PingStabilizerCubit>.value(
                            value: getIt<PingStabilizerCubit>()..bootstrap(),
                            child: StabilizerToggleCard(
                              onTap: () => onNavigate('ping_stabilizer'),
                            ),
                          ),
                          if (state.bestChannel != null) ...[
                            const SizedBox(height: 16),
                            _ChannelRecommendationCard(
                              best: state.bestChannel!,
                              currentChannel: state.currentChannel,
                              onTap: () => onNavigate('monitor/channels'),
                            ),
                          ],
                        ],
                      ),
                    ),

                    StaggeredEntry(
                      delay: const Duration(milliseconds: 320),
                      child: _DashboardSection(
                        label: l10n.networkLogs,
                        icon: Icons.timeline_rounded,
                        color: scheme.tertiary,
                        children: [
                          ActivityTimeline(
                            snapshots: state.recentSnapshots,
                            events: state.recentEvents,
                            onNavigate: onNavigate,
                          ),
                        ],
                      ),
                    ),
                  ] else if (state is DashboardFailure)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 32,
                      ),
                      child: NeonErrorCard(
                        message: state.failure.message,
                        onRetry: () => context.read<DashboardCubit>().load(),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// Routes the hero's single action to the tool where the user can act on
  /// the diagnosed root cause.
  void _handleHeroAction(BuildContext context, RootCauseCategory category) {
    switch (category) {
      case RootCauseCategory.crowdedChannel:
        onNavigate('monitor/channels');
      case RootCauseCategory.slowDns:
        onNavigate('ping_stabilizer');
      case RootCauseCategory.ispSlow:
        onNavigate('reports');
      case RootCauseCategory.bufferbloat:
        unawaited(
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => const RouterHardeningWizardPage(),
            ),
          ),
        );
      case RootCauseCategory.weakSignal:
      case RootCauseCategory.healthy:
        _openSpeedDoctor(context);
    }
  }

  void _openSpeedDoctor(BuildContext context) {
    unawaited(
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => const SpeedHubPage(initialDiagnose: true),
        ),
      ),
    );
  }

  void _showScoreExplanation(
    BuildContext context,
    SecurityAssessment assessment,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _ScoreExplanationSheet(assessment: assessment),
    );
  }

  /// Android SSID'yi konum izni olmadan gizler; izin verilince yeniden yükle.
  Future<void> _grantLocationPermission(BuildContext context) async {
    final status = await Permission.location.request();
    if (status.isPermanentlyDenied) {
      await openAppSettings();
    }
    if (!context.mounted) return;
    unawaited(context.read<DashboardCubit>().load());
  }

  void _showConnectionDetails(BuildContext context, DashboardSuccess state) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder:
          (_) => _ConnectionDetailSheet(
            state: state,
            onTapContext: () {
              Navigator.pop(context);
              _showContextOverrideSheet(context, state);
            },
          ),
    );
  }

  void _showNotificationSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder:
          (sheetContext) => BlocProvider.value(
            value: context.read<NotificationBloc>(),
            child: const NotificationSheet(),
          ),
    );
  }

  Future<void> _showContextOverrideSheet(
    BuildContext context,
    DashboardSuccess state,
  ) async {
    final bssid = state.connectedBssid;
    if (bssid == null) return;
    final resolver = getIt<NetworkContextResolver>();
    final selected = await showModalBottomSheet<_ContextSheetResult>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder:
          (_) => _NetworkContextSheet(
            current: state.connectedContext ?? NetworkContextType.unknown,
            ssid: state.ssid,
          ),
    );
    if (selected == null) return;
    if (selected.reset) {
      await resolver.clearOverride(bssid);
    } else if (selected.context != null) {
      await resolver.setOverride(bssid, selected.context!);
    }
    if (!context.mounted) return;
    unawaited(context.read<DashboardCubit>().load());
  }
}

// ── Connection bar above the hero ────────────────────────────────────

/// Hero'nun üstünde duran bağlantı şeridi: durum noktası + SSID + sinyal
/// yüzdesi + ağ bağlamı rozeti + yenile. Şeride dokunmak detay sayfası açar;
/// SSID gizliyse konum izni ipucu gösterir.
