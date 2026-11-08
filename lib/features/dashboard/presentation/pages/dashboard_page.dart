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
import '../../../wifi_scan/domain/entities/channel_rating.dart';
import '../bloc/dashboard_cubit.dart';
import '../bloc/dashboard_state.dart';
import '../widgets/activity_timeline.dart';
import '../widgets/status_hero_card.dart';
import '../widgets/status_tiles.dart';
import '../widgets/live_metrics_bento.dart';
import '../widgets/gamification_tasks_card.dart';
import '../../domain/services/status_summary_builder.dart';
import '../../../cellular/presentation/bloc/connection_compare_cubit.dart';
import '../../../cellular/presentation/widgets/connection_compare_line.dart';
import '../widgets/background_watch_line.dart';
import '../../../diagnostics/presentation/pages/fix_guide_page.dart';
import '../../../../core/settings/app_settings.dart';
import '../../../../core/settings/app_settings_store.dart';
import 'package:go_router/go_router.dart';
import 'package:torcav/core/router/routes.dart';
import 'notification_sheet.dart';

part 'dashboard_connection_bar.dart';
part 'dashboard_sections.dart';
part 'dashboard_context_sheet.dart';
part 'dashboard_header.dart';

/// The Status tab: one answer to "is my connection OK, and if not, what do
/// I do?" — a hero verdict with one action, three plain tiles, the Wi-Fi vs
/// mobile line, and a re-check. Everything deeper (bento metrics, tools,
/// logs) appears only in the expert view, so it never crowds the first
/// screen a newcomer sees.
class DashboardPage extends StatelessWidget {
  final void Function(String destination) onNavigate;

  const DashboardPage({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final settingsStore = getIt<AppSettingsStore>();

    return MultiBlocProvider(
      providers: [
        BlocProvider<DashboardCubit>(
          create: (_) => getIt<DashboardCubit>()..load(),
        ),
        BlocProvider<NotificationBloc>(
          create: (_) => getIt<NotificationBloc>()..add(LoadNotifications()),
        ),
        BlocProvider<ConnectionCompareCubit>(
          create: (_) => getIt<ConnectionCompareCubit>()..refresh(),
        ),
      ],
      child: _LiveWhileVisible(
        child: StreamBuilder<AppSettings>(
          stream: settingsStore.changes,
          initialData: settingsStore.value,
          builder: (context, settingsSnapshot) {
            final settings = settingsSnapshot.data ?? const AppSettings();
            return BlocBuilder<DashboardCubit, DashboardState>(
              builder: (context, state) => _buildPage(context, state, settings),
            );
          },
        ),
      ),
    );
  }

  Widget _buildPage(
    BuildContext context,
    DashboardState state,
    AppSettings settings,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final expert = settings.isProMode;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        centerTitle: false,
        titleSpacing: 20,
        toolbarHeight: 68,
        title:
            state is DashboardSuccess
                ? _NetworkHeader(
                  state: state,
                  onShowDetails: () => _showConnectionDetails(context, state),
                  onGrantLocation: () => _grantLocationPermission(context),
                )
                : Text(l10n.appTitle),
        actions: [
          _NotificationBell(onTap: () => _showNotificationSheet(context)),
          IconButton(
            tooltip: l10n.settingsTitle,
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.push(AppRoutes.settings),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: RefreshIndicator(
        color: scheme.primary,
        backgroundColor: scheme.surface,
        onRefresh: () => _recheck(context),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(20, 8, 20, TabScrollInset.of(context)),
          children: [
            if (state is DashboardLoading || state is DashboardInitial)
              const Padding(
                padding: EdgeInsets.only(top: 48),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (state is DashboardSuccess)
              ..._statusChildren(context, state, settings, expert)
            else if (state is DashboardFailure)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 32),
                child: NeonErrorCard(
                  message: state.failure.message,
                  onRetry: () => context.read<DashboardCubit>().load(),
                ),
              ),
          ],
        ),
      ),
    );
  }

  List<Widget> _statusChildren(
    BuildContext context,
    DashboardSuccess state,
    AppSettings settings,
    bool expert,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final summary = const StatusSummaryBuilder().build(
      isConnected: state.isConnected,
      diagnosis: state.diagnosis,
      rssi: state.connectedRssi,
      signalQualityPct: state.signalQualityPct,
      lastSpeedTest: state.lastSpeedTest,
      planMbps: settings.planDownloadMbps,
      connectedAssessment: state.connectedAssessment,
      unreadAlerts: state.threatCount,
      mobile: state.mobile,
    );

    return [
      StaggeredEntry(
        delay: const Duration(milliseconds: 40),
        child: StatusHeroCard(
          summary: summary,
          healthScore: expert ? state.networkHealthScore?.totalScore : null,
          asOf: state.dataAsOf,
          onFix: (category) => _openFixGuide(context, state, category),
          onSpeedTest: () => _openSpeedTest(context),
        ),
      ),
      const SizedBox(height: 14),
      StaggeredEntry(
        delay: const Duration(milliseconds: 80),
        child: StatusTiles(
          summary: summary,
          expert: expert,
          onTapSignal: () => _showConnectionDetails(context, state),
          onTapSpeed: () => onNavigate('performance'),
          onTapSecurity: () => onNavigate('security'),
        ),
      ),
      BackgroundWatchLine(findings: state.backgroundFindings),
      if (state.isConnected) const ConnectionCompareLine(),
      const SizedBox(height: 14),
      OutlinedButton.icon(
        onPressed: () => _recheck(context),
        icon: const Icon(Icons.refresh_rounded),
        label: Text(l10n.statusRecheck),
      ),
      if (expert) ...[
        const SizedBox(height: 28),
        NeonSectionHeader(
          label: l10n.statusExpertDetails,
          icon: Icons.tune_rounded,
          color: scheme.primary,
        ),
        const SizedBox(height: 12),
        _ConnectionBar(
          isConnected: state.isConnected,
          accentColor: state.isConnected ? scheme.primary : scheme.error,
          statusLabel:
              state.isConnected
                  ? l10n.connectedStatusCaps
                  : l10n.disconnectedStatusCaps,
          ssid: state.ssid,
          needsLocationForSsid: state.needsLocationForSsid,
          signalQualityPct: state.signalQualityPct,
          networkContext:
              state.connectedBssid != null
                  ? (state.connectedContext ?? NetworkContextType.unknown)
                  : null,
          onRefresh: () => _recheck(context),
          onTapContext: () => _showContextOverrideSheet(context, state),
          onShowDetails: () => _showConnectionDetails(context, state),
          onGrantLocation: () => _grantLocationPermission(context),
        ),
        const SizedBox(height: 8),
        _DashboardSection(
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
            _NetworkIdStrip(ip: state.ip, gateway: state.gateway),
          ],
        ),
        _DashboardSection(
          label: l10n.dashSectionTools,
          icon: Icons.build_rounded,
          color: scheme.secondary,
          children: [
            if (state.networkHealthScore != null &&
                state.networkHealthScore!.recommendedTasks.isNotEmpty) ...[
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
        _DashboardSection(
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
      ],
    ];
  }

  /// "Check again": a fresh scan and a full re-read, plus the mobile side.
  Future<void> _recheck(BuildContext context) {
    unawaited(context.read<ConnectionCompareCubit>().refresh());
    return context.read<DashboardCubit>().recheck();
  }

  /// Opens the step-by-step guide for [category], then re-reads the status
  /// so a fix the user just made shows up on return.
  Future<void> _openFixGuide(
    BuildContext context,
    DashboardSuccess state,
    RootCauseCategory category,
  ) async {
    final diagnosis = state.diagnosis;
    if (diagnosis == null) return;
    final cubit = context.read<DashboardCubit>();
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder:
            (_) => FixGuidePage(
              category: category,
              before: diagnosis,
              gateway: state.gateway,
              recommendedChannel: state.bestChannel?.channel,
            ),
      ),
    );
    unawaited(cubit.load());
  }

  Future<void> _openSpeedTest(BuildContext context) async {
    final cubit = context.read<DashboardCubit>();
    await Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const SpeedHubPage()));
    unawaited(cubit.load());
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

// ── Live updates while visible ───────────────────────────────────────

/// Keeps [DashboardCubit]'s live loops (signal, scans, network changes)
/// running only while the Status tab is on screen and the app is in the
/// foreground.
///
/// The tab shell and the navigator mute tickers of hidden pages
/// ([TickerMode]); that same signal says "not visible" here, so a covered
/// or backgrounded Status screen costs no radio reads or scans.
class _LiveWhileVisible extends StatefulWidget {
  const _LiveWhileVisible({required this.child});

  final Widget child;

  @override
  State<_LiveWhileVisible> createState() => _LiveWhileVisibleState();
}

class _LiveWhileVisibleState extends State<_LiveWhileVisible> {
  late final AppLifecycleListener _lifecycle;
  bool _resumed = true;
  bool _onScreen = true;

  @override
  void initState() {
    super.initState();
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    _resumed = lifecycle == null || lifecycle == AppLifecycleState.resumed;
    _lifecycle = AppLifecycleListener(
      onStateChange: (state) {
        _resumed = state == AppLifecycleState.resumed;
        _sync();
      },
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _onScreen = TickerMode.valuesOf(context).enabled;
    _sync();
  }

  void _sync() {
    if (!mounted) return;
    context.read<DashboardCubit>().setActive(_resumed && _onScreen);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

// ── Connection bar above the hero ────────────────────────────────────

/// Hero'nun üstünde duran bağlantı şeridi: durum noktası + SSID + sinyal
/// yüzdesi + ağ bağlamı rozeti + yenile. Şeride dokunmak detay sayfası açar;
/// SSID gizliyse konum izni ipucu gösterir.
