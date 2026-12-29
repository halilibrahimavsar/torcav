import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:torcav/core/network/network_context_type.dart';
import 'package:torcav/core/router/routes.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/extensions/notification_context_extensions.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/settings/app_settings.dart';
import '../../../../core/settings/app_settings_store.dart';
import '../../../../core/theme/neon_widgets.dart';
import '../../../../core/theme/state_field_palette.dart';
import '../../../../core/theme/widgets/state_field.dart';
import '../../../app_shell/presentation/pages/tab_scroll_inset.dart';
import '../../../cellular/presentation/bloc/connection_compare_cubit.dart';
import '../../../cellular/presentation/widgets/connection_compare_line.dart';
import '../../../diagnostics/domain/entities/root_cause_category.dart';
import '../../../diagnostics/presentation/bloc/diagnostics_bloc.dart';
import '../../../diagnostics/presentation/bloc/diagnostics_event.dart';
import '../../../diagnostics/presentation/bloc/diagnostics_state.dart';
import '../../../diagnostics/presentation/pages/fix_guide_page.dart';
import '../../../performance/presentation/widgets/speed_test_data_prompt.dart';
import '../../../security/domain/services/network_context_resolver.dart';
import '../../../security/presentation/bloc/notification/notification_bloc.dart';
import '../../domain/entities/status_summary.dart';
import '../../domain/services/status_summary_builder.dart';
import '../bloc/dashboard_cubit.dart';
import '../bloc/dashboard_state.dart';
import '../raw_readings.dart';
import '../status_wording.dart';
import '../widgets/background_watch_line.dart';
import '../widgets/connection_details_sheet.dart';
import '../widgets/live_while_visible.dart';
import '../widgets/status_field.dart';
import '../widgets/status_offer_card.dart';
import '../widgets/status_rows.dart';
import '../widgets/status_skeleton.dart';
import 'notification_sheet.dart';
import 'security_fix_page.dart';

/// The Status tab: one answer to "is my connection OK, and if not, what do
/// I do?" — a colour, a sentence, the way to the internet with its weak
/// stretch, one button. The check runs right here.
class DashboardPage extends StatelessWidget {
  final void Function(String destination) onNavigate;

  const DashboardPage({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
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
        BlocProvider<DiagnosticsBloc>(create: (_) => getIt<DiagnosticsBloc>()),
      ],
      child: LiveWhileVisible(child: _StatusView(onNavigate: onNavigate)),
    );
  }
}

class _StatusView extends StatelessWidget {
  const _StatusView({required this.onNavigate});

  final void Function(String destination) onNavigate;

  @override
  Widget build(BuildContext context) {
    final settingsStore = getIt<AppSettingsStore>();
    return BlocListener<DiagnosticsBloc, DiagnosticsState>(
      listenWhen: (a, b) => a.status != b.status,
      listener: _onCheckChanged,
      child: StreamBuilder<AppSettings>(
        stream: settingsStore.changes,
        initialData: settingsStore.value,
        builder: (context, settings) {
          return BlocBuilder<DashboardCubit, DashboardState>(
            builder:
                (context, state) =>
                    _page(context, state, settings.data ?? const AppSettings()),
          );
        },
      ),
    );
  }

  /// A finished check leaves the field only once the screen has re-read
  /// itself, so the old verdict never flashes between the two.
  Future<void> _onCheckChanged(
    BuildContext context,
    DiagnosticsState check,
  ) async {
    final bloc = context.read<DiagnosticsBloc>();
    switch (check.status) {
      case DiagnosticsStatus.ready:
        await context.read<DashboardCubit>().reload();
        if (!bloc.isClosed) bloc.add(const DiagnosticsReset());
      case DiagnosticsStatus.failure:
        context.showError(context.l10n.diagnosisFailed);
        bloc.add(const DiagnosticsReset());
      case DiagnosticsStatus.idle || DiagnosticsStatus.running:
        break;
    }
  }

  Widget _page(
    BuildContext context,
    DashboardState state,
    AppSettings settings,
  ) {
    final topInset = MediaQuery.viewPaddingOf(context).top;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BlocBuilder<DiagnosticsBloc, DiagnosticsState>(
        builder: (context, check) {
          final measuring =
              check.status == DiagnosticsStatus.running ||
              check.status == DiagnosticsStatus.ready;
          final summary =
              state is DashboardSuccess ? _summaryOf(state, settings) : null;
          final tone =
              summary == null || measuring
                  ? FieldTone.none
                  : StatusWording.of(context.l10n, summary).tone;

          return Stack(
            children: [
              RefreshIndicator(
                edgeOffset: topInset,
                onRefresh: () => _recheck(context),
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.only(bottom: TabScrollInset.of(context)),
                  children: [
                    if (summary != null && state is DashboardSuccess) ...[
                      _field(context, state, summary, check, measuring),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(24, 9, 24, 0),
                        child: _below(
                          context,
                          state,
                          summary,
                          settings,
                          measuring,
                        ),
                      ),
                    ] else if (state is DashboardFailure)
                      Padding(
                        padding: EdgeInsets.fromLTRB(24, topInset + 32, 24, 0),
                        child: NeonErrorCard(
                          message: context.l10n.genericErrorMessage,
                          onRetry: () => context.read<DashboardCubit>().load(),
                        ),
                      )
                    else
                      const StatusSkeleton(),
                  ],
                ),
              ),
              // The verdict's colour stays behind the clock while the rows
              // scroll, so text never runs underneath it.
              if (state is! DashboardFailure)
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: StateField(
                    tone: tone,
                    padding: EdgeInsets.zero,
                    builder: (_, __) => const SizedBox(width: double.infinity),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  static StatusSummary _summaryOf(
    DashboardSuccess state,
    AppSettings settings,
  ) => const StatusSummaryBuilder().build(
    isConnected: state.isConnected,
    diagnosis: state.diagnosis,
    rssi: state.connectedRssi,
    signalQualityPct: state.signalQualityPct,
    lastSpeedTest: state.lastSpeedTest,
    planMbps: settings.planDownloadMbps,
    connectedAssessment: state.connectedAssessment,
    unreadAlerts: state.threatCount,
    mobile: state.mobile,
    context: state.connectedContext,
  );

  Widget _field(
    BuildContext context,
    DashboardSuccess state,
    StatusSummary summary,
    DiagnosticsState check,
    bool measuring,
  ) {
    final l10n = context.l10n;
    final needsLocation = state.isConnected && state.needsLocationForSsid;
    return StatusField(
      summary: summary,
      check: check,
      measuring: measuring,
      atHome: state.connectedContext == NetworkContextType.home,
      networkName: _networkName(l10n, state),
      radioReadings: radioReadings(l10n, state),
      lineReadings: lineReadings(l10n, state),
      asOf: state.isConnected ? state.dataAsOf : null,
      onTapNetwork:
          needsLocation
              ? () => unawaited(_grantLocation(context))
              : state.isConnected
              ? () => unawaited(_openDetails(context, state))
              : null,
      onAction: (action) {
        switch (action) {
          case StatusAction.measure:
            unawaited(_measure(context));
          case StatusAction.fixCause:
            unawaited(_openFixGuide(context, state, summary.cause));
          case StatusAction.fixSecurity:
            unawaited(
              _openSecurityFix(context, state, summary.securityConcern!),
            );
        }
      },
      onMeasure: () => unawaited(_measure(context)),
      onStop:
          () => context.read<DiagnosticsBloc>().add(const DiagnosticsStopped()),
      actions:
          (colors) => [
            _NotificationBell(
              color: colors.ink,
              onTap: () => _showNotifications(context),
            ),
            IconButton(
              tooltip: l10n.settingsTitle,
              color: colors.ink,
              icon: const Icon(Icons.settings_outlined),
              onPressed: () => context.push(AppRoutes.settings),
            ),
          ],
    );
  }

  static String _networkName(AppLocalizations l10n, DashboardSuccess state) {
    if (state.onMobileData) {
      return state.mobile?.operatorName ?? l10n.connCompareCellular;
    }
    if (!state.isConnected) return l10n.appTitle;
    if (state.needsLocationForSsid) return l10n.statusRevealSsid;
    return state.ssid == '—' || state.ssid.isEmpty
        ? l10n.dashSsidHidden
        : state.ssid;
  }

  Widget _below(
    BuildContext context,
    DashboardSuccess state,
    StatusSummary summary,
    AppSettings settings,
    bool measuring,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Off every network there is nothing to read out.
        if (state.isConnected || state.onMobileData)
          StatusRows(
            summary: summary,
            measuring: measuring,
            onTapSpeed: () => onNavigate('performance'),
            onTapSignal:
                state.isConnected
                    ? () => unawaited(_openDetails(context, state))
                    : null,
            onTapSecurity: () => onNavigate('security'),
            onFix: (cause) => unawaited(_openFixGuide(context, state, cause)),
          ),
        // Signal bars say nothing about which link works while the Wi-Fi
        // has no internet at all.
        if (state.isConnected && summary.cause != RootCauseCategory.noInternet)
          const ConnectionCompareLine(),
        BackgroundWatchLine(findings: state.backgroundFindings),
        if (state.isConnected && !measuring)
          StatusOfferCard(summary: summary, settings: settings),
      ],
    );
  }

  /// The whole check, on this screen. A test finished moments ago on the
  /// same connection is used as it is only when nobody asked to repeat it —
  /// here somebody always did.
  Future<void> _measure(BuildContext context) async {
    final bloc = context.read<DiagnosticsBloc>();
    if (bloc.state.status == DiagnosticsStatus.running) return;
    if (!await confirmSpeedTestData(context)) return;
    if (!bloc.isClosed) bloc.add(const DiagnosticsStarted());
  }

  /// Pulling down: a fresh scan and a full re-read, plus the mobile side.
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
      MaterialPageRoute<void>(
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

  /// Opens the guide for a security finding; "I did it" re-checks so the
  /// verdict reflects the change on return.
  Future<void> _openSecurityFix(
    BuildContext context,
    DashboardSuccess state,
    SecurityConcern concern,
  ) async {
    final cubit = context.read<DashboardCubit>();
    final result = await Navigator.of(context).push<SecurityFixResult>(
      MaterialPageRoute(
        builder:
            (routeContext) => SecurityFixPage(
              concern: concern,
              gateway: state.gateway,
              onOpenSecurityCenter: () {
                Navigator.of(routeContext).pop();
                onNavigate('security');
              },
            ),
      ),
    );
    switch (result) {
      case SecurityFixResult.recheck:
        unawaited(cubit.recheck());
      case SecurityFixResult.isHomeNetwork:
        final bssid = state.connectedBssid;
        if (bssid != null) {
          await getIt<NetworkContextResolver>().setOverride(
            bssid,
            NetworkContextType.home,
          );
        }
        unawaited(cubit.load());
      case null:
        unawaited(cubit.load());
    }
  }

  /// Android hides the SSID without location permission; reload once granted.
  Future<void> _grantLocation(BuildContext context) async {
    final cubit = context.read<DashboardCubit>();
    final status = await Permission.location.request();
    if (status.isPermanentlyDenied) await openAppSettings();
    unawaited(cubit.load());
  }

  Future<void> _openDetails(
    BuildContext context,
    DashboardSuccess state,
  ) async {
    final cubit = context.read<DashboardCubit>();
    final changeKind = await showConnectionDetails(context, state);
    final bssid = state.connectedBssid;
    if (!changeKind || bssid == null || !context.mounted) return;

    final choice = await showNetworkContextSheet(
      context,
      current: state.connectedContext ?? NetworkContextType.unknown,
      ssid: state.ssid,
    );
    if (choice == null) return;
    final resolver = getIt<NetworkContextResolver>();
    final type = choice.type;
    if (choice.reset) {
      await resolver.clearOverride(bssid);
    } else if (type != null) {
      await resolver.setOverride(bssid, type);
    }
    unawaited(cubit.load());
  }

  void _showNotifications(BuildContext context) =>
      unawaited(NotificationSheet.show(context));
}

/// Bell with the unread-alert count, drawn in the field's own ink.
class _NotificationBell extends StatelessWidget {
  const _NotificationBell({required this.color, required this.onTap});

  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return BlocConsumer<NotificationBloc, NotificationState>(
      listener: (context, state) {
        if (state is NotificationError) context.showError(state.message);
      },
      builder: (context, state) {
        final unread = state is NotificationLoaded ? state.unreadCount : 0;
        return IconButton(
          tooltip: context.l10n.securityAlertsTooltip,
          onPressed: onTap,
          color: color,
          icon: Badge(
            isLabelVisible: unread > 0,
            backgroundColor: scheme.error,
            textColor: scheme.onError,
            label: Text(unread > 9 ? '9+' : '$unread'),
            child: const Icon(Icons.notifications_none_rounded),
          ),
        );
      },
    );
  }
}
