import 'package:torcav/core/utils/local_number.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import '../../../../core/errors/failure_labels.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/neon_widgets.dart';
import '../../../../core/theme/semantic_colors.dart';
import '../../../play_session/presentation/bloc/play_session_cubit.dart';
import '../../../play_session/presentation/bloc/play_session_state.dart';
import '../../../play_session/presentation/widgets/play_session_cards.dart';
import '../../../play_session/presentation/widgets/play_session_section.dart';
import '../../domain/entities/live_stats.dart';
import '../../domain/entities/stabilizer_preflight.dart';
import '../bloc/call_health_cubit.dart';
import '../bloc/ping_stabilizer_cubit.dart';
import '../bloc/ping_stabilizer_state.dart';
import '../widgets/call_health_card.dart';
import '../widgets/dns_picker_section.dart';
import '../widgets/dns_verdict_card.dart';
import '../widgets/live_jitter_chart.dart';
import '../widgets/recommendation_banner.dart';
import '../widgets/stabilizer_explainer.dart';
import '../widgets/stabilizer_toggle_card.dart';

/// Games and calls first ([PlaySessionSection]: what acts on lag), the DNS
/// tunnel and its live view folded below.
class PingStabilizerPage extends StatelessWidget {
  const PingStabilizerPage({super.key, this.showDns = false});

  /// Opened for the DNS part (the slow-DNS guide): unfold it.
  final bool showDns;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<PingStabilizerCubit>.value(
          value: GetIt.I<PingStabilizerCubit>()..bootstrap(),
        ),
        BlocProvider<CallHealthCubit>(
          create: (_) => GetIt.I<CallHealthCubit>(),
        ),
        BlocProvider<PlaySessionCubit>(
          create: (_) => GetIt.I<PlaySessionCubit>(),
        ),
      ],
      child: _PingStabilizerView(showDns: showDns),
    );
  }
}

class _PingStabilizerView extends StatelessWidget {
  const _PingStabilizerView({required this.showDns});

  final bool showDns;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    final inSession = context.select(
      (PlaySessionCubit cubit) => cubit.state.step == PlayStep.running,
    );
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        // Named after what the user came for; whoever opened the DNS part
        // directly came for that.
        title: Text(showDns ? l10n.pingStabilizerTitle : l10n.playTitle),
      ),
      body: BlocBuilder<PingStabilizerCubit, PingStabilizerState>(
        builder: (context, state) {
          final stats = state.stats;
          final active = state.status == StabilizerStatus.active;
          final stopNotice = _stopNotice(context, state);
          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              16,
              16,
              16,
              16 + MediaQuery.viewPaddingOf(context).bottom,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                PlaySessionSection(
                  onFinished: () {
                    final cubit = context.read<PingStabilizerCubit>();
                    // The tunnel needs a moment to come back.
                    Future<void>.delayed(
                      const Duration(seconds: 2),
                      cubit.reattachIfRunning,
                    );
                  },
                ),
                const SizedBox(height: 16),
                FoldableNeonSection(
                  label: l10n.playLimitsTitle,
                  icon: Icons.help_outline_rounded,
                  child: const PlayLimits(),
                ),
                // One tunnel at a time: during a session the DNS one is set
                // aside, so its switch would only get in the way.
                if (!inSession) const SizedBox(height: 8),
                if (!inSession)
                  FoldableNeonSection(
                    // A tunnel that is on, or went off by itself, is not
                    // something to look for behind a fold.
                    key: ValueKey(showDns || active || stopNotice != null),
                    label: l10n.playDnsSection,
                    icon: Icons.dns_outlined,
                    initiallyExpanded: showDns || active || stopNotice != null,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const StabilizerToggleCard(),
                        const SizedBox(height: 12),
                        if (stopNotice != null) ...[
                          _Notice(
                            icon: Icons.info_outline_rounded,
                            color: context.semantic.warning,
                            title: l10n.stabilizerStoppedTitle,
                            body: stopNotice,
                            action: TextButton(
                              onPressed:
                                  () =>
                                      context
                                          .read<PingStabilizerCubit>()
                                          .dismissStopNotice(),
                              child: Text(l10n.dismissLabel),
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                        const DnsVerdictCard(),
                        const StabilizerExplainer(startCollapsed: true),
                        const SizedBox(height: 16),
                        if (state.errorMessage != null) ...[
                          _Notice(
                            icon: Icons.error_outline_rounded,
                            color: scheme.error,
                            body: FailureLabels.forKey(l10n, state.errorKey),
                          ),
                          const SizedBox(height: 12),
                        ],
                        if (state.notificationsBlocked) ...[
                          _Notice(
                            icon: Icons.notifications_off_rounded,
                            color: context.semantic.warning,
                            title: l10n.notificationsBlockedTitle,
                            body: l10n.notificationsBlockedDesc,
                            action: FilledButton.icon(
                              onPressed:
                                  () =>
                                      context
                                          .read<PingStabilizerCubit>()
                                          .openNotificationSettings(),
                              icon: const Icon(
                                Icons.settings_rounded,
                                size: 16,
                              ),
                              label: Text(l10n.openSettingsLabel),
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                        const RecommendationBanner(),
                        const SizedBox(height: 4),
                        NeonCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      l10n.liveLatencyLabel,
                                      style: context.type.section,
                                    ),
                                  ),
                                  if (active &&
                                      (stats.offline || stats.noResponse))
                                    Text(
                                      stats.offline
                                          ? l10n.stabilizerNoNetwork
                                          : l10n.stabilizerNoResponse,
                                      style: context.type.label.copyWith(
                                        color: context.semantic.warning,
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              LiveJitterChart(stats: stats),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  _Stat(
                                    label: l10n.latencyStatLabel,
                                    value: _ms(stats.ewmaLatencyMs, stats),
                                  ),
                                  _Stat(
                                    label: l10n.jitterStatLabel,
                                    value: _ms(
                                      stats.jitterMs,
                                      stats,
                                      decimals: 1,
                                    ),
                                  ),
                                  _Stat(
                                    label: l10n.lossStatLabel,
                                    value:
                                        stats.samples.isEmpty
                                            ? '—'
                                            : stats.lossPct.percent(),
                                  ),
                                ],
                              ),
                              if (state.baselineLatencyMs != null)
                                Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: Text(
                                    l10n.baselineLatencyLabel(
                                      state.baselineLatencyMs.toString(),
                                    ),
                                    style: context.type.caption.copyWith(
                                      color: scheme.onSurfaceVariant,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        const CallHealthCard(),
                        const SizedBox(height: 16),
                        const NeonCard(child: DnsPickerSection()),
                        const SizedBox(height: 16),
                        NeonCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.jitterThresholdLabel(
                                  state.jitterThresholdMs.toStringAsFixed(0),
                                ),
                                style: context.type.section,
                              ),
                              const SizedBox(height: 8),
                              Slider(
                                min: 5,
                                max: 100,
                                value: state.jitterThresholdMs.clamp(5, 100),
                                onChanged:
                                    (v) => context
                                        .read<PingStabilizerCubit>()
                                        .setJitterThreshold(v),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  /// "—" until there is an answered probe, so a fresh or broken session
  /// never shows a made-up 0 ms.
  static String _ms(double value, LiveStats stats, {int decimals = 0}) =>
      stats.answeredLatencies.isEmpty ? '—' : '${value.fixed(decimals)} ms';

  /// Why the tunnel is off although the user did not turn it off.
  static String? _stopNotice(BuildContext context, PingStabilizerState state) {
    final l10n = context.l10n;
    if (state.status == StabilizerStatus.active) return null;
    switch (state.stopReason) {
      case StabilizerStopReason.privateDns:
        return l10n.stabilizerStoppedPrivateDnsBody;
      case StabilizerStopReason.revoked:
        return l10n.stabilizerStoppedRevokedBody;
      case StabilizerStopReason.user:
      case StabilizerStopReason.error:
      case StabilizerStopReason.unknown:
      case null:
        break;
    }
    return state.unexpectedStop ? l10n.stabilizerUnexpectedStopBody : null;
  }
}

class _Notice extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String? title;
  final String body;
  final Widget? action;

  const _Notice({
    required this.icon,
    required this.color,
    required this.body,
    this.title,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child:
                    title == null
                        ? Text(body, style: context.type.bodySmall)
                        : Text(title!, style: context.type.section),
              ),
            ],
          ),
          if (title != null) ...[
            const SizedBox(height: 6),
            Text(
              body,
              style: context.type.bodySmall.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
          if (action != null)
            Align(alignment: Alignment.centerRight, child: action!),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final String value;

  const _Stat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: context.type.title.copyWith(
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        Text(label, style: context.type.caption),
      ],
    );
  }
}
