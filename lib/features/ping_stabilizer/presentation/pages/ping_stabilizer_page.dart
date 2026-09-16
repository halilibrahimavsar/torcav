import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/neon_widgets.dart';
import '../bloc/call_health_cubit.dart';
import '../bloc/ping_stabilizer_cubit.dart';
import '../bloc/ping_stabilizer_state.dart';
import '../widgets/call_health_card.dart';
import '../widgets/dns_picker_section.dart';
import '../widgets/live_jitter_chart.dart';
import '../widgets/profile_picker_section.dart';
import '../widgets/qos_stats_card.dart';
import '../widgets/recommendation_banner.dart';
import '../widgets/stabilizer_explainer.dart';
import '../widgets/stabilizer_toggle_card.dart';
import 'package:torcav/core/theme/app_typography.dart';
import 'package:torcav/core/theme/semantic_colors.dart';

class PingStabilizerPage extends StatelessWidget {
  const PingStabilizerPage({super.key});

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
      ],
      child: const _PingStabilizerView(),
    );
  }
}

class _PingStabilizerView extends StatelessWidget {
  const _PingStabilizerView();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          context.l10n.pingStabilizerTitle,
          style: GoogleFonts.orbitron(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
            color: scheme.primary,
          ),
        ),
      ),
      body: BlocBuilder<PingStabilizerCubit, PingStabilizerState>(
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const StabilizerToggleCard(),
                const SizedBox(height: 12),
                const StabilizerExplainer(startCollapsed: true),
                const SizedBox(height: 16),
                if (state.errorMessage != null)
                  NeonCard(
                    glowColor: scheme.error,
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      state.errorMessage!,
                      style: TextStyle(color: scheme.error),
                    ),
                  ),
                if (state.notificationsBlocked)
                  NeonCard(
                    glowColor: context.semantic.warning,
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.notifications_off_rounded,
                              color: context.semantic.warning,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                context.l10n.notificationsBlockedTitle,
                                style: GoogleFonts.orbitron(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          context.l10n.notificationsBlockedDesc,
                          style: GoogleFonts.rajdhani(
                            fontSize: 14,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerRight,
                          child: FilledButton.icon(
                            onPressed:
                                () =>
                                    context
                                        .read<PingStabilizerCubit>()
                                        .openNotificationSettings(),
                            icon: const Icon(Icons.settings_rounded, size: 16),
                            label: Text(
                              context.l10n.openSettingsLabel,
                              style: context.type.label.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                const RecommendationBanner(),
                const SizedBox(height: 16),
                NeonCard(
                  glowColor: scheme.primary,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.liveLatencyLabel,
                        style: GoogleFonts.orbitron(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                          color: scheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 12),
                      LiveJitterChart(stats: state.stats),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _Stat(
                            label: context.l10n.latencyStatLabel,
                            value:
                                '${state.stats.ewmaLatencyMs.toStringAsFixed(0)} ms',
                          ),
                          _Stat(
                            label: context.l10n.jitterStatLabel,
                            value:
                                '${state.stats.ewmaJitterMs.toStringAsFixed(1)} ms',
                          ),
                          _Stat(
                            label: context.l10n.lossStatLabel,
                            value: '${state.stats.lossPct.toStringAsFixed(1)}%',
                          ),
                        ],
                      ),
                      if (state.baselineLatencyMs != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            context.l10n.baselineLatencyLabel(
                              state.baselineLatencyMs.toString(),
                            ),
                            style: GoogleFonts.rajdhani(
                              fontSize: 12,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const QosStatsCard(),
                const SizedBox(height: 16),
                const CallHealthCard(),
                const SizedBox(height: 16),
                NeonCard(
                  glowColor: scheme.secondary,
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ProfilePickerSection(),
                      SizedBox(height: 16),
                      DnsPickerSection(),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                NeonCard(
                  glowColor: scheme.tertiary,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.jitterThresholdLabel(
                          state.jitterThresholdMs.toStringAsFixed(0),
                        ),
                        style: GoogleFonts.orbitron(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                          color: scheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Slider(
                        min: 5,
                        max: 100,
                        value: state.jitterThresholdMs,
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
          );
        },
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
          style: GoogleFonts.shareTechMono(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
