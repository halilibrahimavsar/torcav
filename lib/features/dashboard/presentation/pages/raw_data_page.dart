import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:torcav/core/router/routes.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/widgets/plain_row.dart';
import '../bloc/dashboard_cubit.dart';
import '../bloc/dashboard_state.dart';
import '../raw_readings.dart';
import '../widgets/activity_timeline.dart';
import '../widgets/live_metrics_bento.dart';
import '../widgets/live_while_visible.dart';
import '../widgets/status_field.dart' show RawReading;

/// Every number Torcav holds about this connection, live and unexplained —
/// for people who know what a dBm is and came looking for one.
class RawDataPage extends StatelessWidget {
  const RawDataPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocProvider<DashboardCubit>(
      create: (_) => getIt<DashboardCubit>()..load(),
      child: LiveWhileVisible(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(title: Text(l10n.toolRawData)),
          body: BlocBuilder<DashboardCubit, DashboardState>(
            builder:
                (context, state) => switch (state) {
                  DashboardSuccess() => _Body(state: state),
                  DashboardFailure() => Center(
                    child: Text(l10n.genericErrorMessage),
                  ),
                  _ => const Center(child: CircularProgressIndicator()),
                },
          ),
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.state});

  final DashboardSuccess state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final readings = <RawReading>[
      ...radioReadings(l10n, state),
      ...lineReadings(l10n, state),
      (label: l10n.ipLabel, value: state.ip),
      (label: l10n.gatewayLabel, value: state.gateway),
      (label: l10n.bssidHeader, value: state.connectedBssid ?? '—'),
    ];

    return ListView(
      padding: EdgeInsets.fromLTRB(
        24,
        8,
        24,
        32 + MediaQuery.viewPaddingOf(context).bottom,
      ),
      children: [
        for (final r in readings) PlainRow(title: r.label, value: r.value),
        const SizedBox(height: 28),
        Text(l10n.livePulse, style: context.type.title),
        const SizedBox(height: 12),
        LiveMetricsBento(
          signalQualityPct: state.signalQualityPct,
          rssiHistory: state.rssiHistory,
          scoreHistory: state.scoreHistory,
          channelRatings: state.channelRatings,
          newNetworkCount: state.newNetworkCount,
          recentEvents: state.recentEvents,
          lastDownloadMbps: state.lastSpeedTest?.downloadMbps,
          lastUploadMbps: state.lastSpeedTest?.uploadMbps,
          lastSpeedTestAt: state.lastSpeedTest?.recordedAt,
          onTapSignal: () => context.push(AppRoutes.spectrum),
          onTapScore: () => context.push(AppRoutes.security),
          onTapChannels: () => context.push(AppRoutes.spectrum),
          // A new name in the scan is a new network nearby, not a new
          // device on this one.
          onTapDevices: () => context.push(AppRoutes.nearbyNetworks),
          onTapThreats: () => context.push(AppRoutes.security),
          onTapSpeed: () => context.push(AppRoutes.speedHub),
        ),
        const SizedBox(height: 28),
        Text(l10n.networkLogs, style: context.type.title),
        const SizedBox(height: 12),
        ActivityTimeline(
          snapshots: state.recentSnapshots,
          events: state.recentEvents,
          onNavigate: (_) => context.push(AppRoutes.nearbyNetworks),
        ),
      ],
    );
  }
}
