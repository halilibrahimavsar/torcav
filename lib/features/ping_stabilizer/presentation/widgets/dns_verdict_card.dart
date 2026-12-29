import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/semantic_colors.dart';
import '../../domain/services/dns_verdict.dart';
import '../bloc/ping_stabilizer_cubit.dart';
import '../bloc/ping_stabilizer_state.dart';

/// Title and body explaining a [DnsVerdict], or null when there is nothing
/// to say (fast public resolver, or not measured yet).
(String, String)? dnsVerdictText(AppLocalizations l10n, DnsVerdict v) {
  String ms(double? value) => value?.toStringAsFixed(0) ?? '—';
  final best = v.bestPublic;
  final system = v.system;
  return switch (v.kind) {
    DnsVerdictKind.unreachable => (
      l10n.stabilizerDnsUnreachableTitle,
      l10n.stabilizerDnsUnreachableBody,
    ),
    DnsVerdictKind.allSlow => (
      l10n.stabilizerDnsAllSlowTitle,
      l10n.stabilizerDnsAllSlowBody(best?.label ?? '—', ms(best?.lastRttMs)),
    ),
    DnsVerdictKind.allSlowSystemFaster => (
      l10n.stabilizerDnsAllSlowTitle,
      l10n.stabilizerDnsAllSlowSystemFasterBody(
        ms(system?.lastRttMs),
        ms(best?.lastRttMs),
      ),
    ),
    DnsVerdictKind.systemFaster => (
      l10n.stabilizerDnsSystemFasterTitle,
      l10n.stabilizerDnsSystemFasterBody(
        ms(system?.lastRttMs),
        ms(best?.lastRttMs),
      ),
    ),
    DnsVerdictKind.ok || DnsVerdictKind.unknown => null,
  };
}

/// What the DNS measurement means on this network, in plain words: the
/// "none under 50 ms" warning, "your own DNS is already fast", or "no
/// resolver answers". Hidden when a public resolver is fast.
class DnsVerdictCard extends StatelessWidget {
  const DnsVerdictCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PingStabilizerCubit, PingStabilizerState>(
      buildWhen:
          (a, b) =>
              a.dnsVerdict != b.dnsVerdict || a.benchmarking != b.benchmarking,
      builder: (context, state) {
        final text = dnsVerdictText(context.l10n, state.dnsVerdict);
        if (text == null) return const SizedBox.shrink();
        final scheme = Theme.of(context).colorScheme;
        final warning =
            state.dnsVerdict.blocksStart || state.dnsVerdict.warnsBeforeStart;
        final tone = warning ? context.semantic.warning : context.semantic.info;
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: tone.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: tone.withValues(alpha: 0.35)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      warning
                          ? Icons.info_outline_rounded
                          : Icons.check_circle_outline_rounded,
                      color: tone,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Expanded(child: Text(text.$1, style: context.type.section)),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  text.$2,
                  style: context.type.bodySmall.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed:
                        state.benchmarking
                            ? null
                            : () =>
                                context
                                    .read<PingStabilizerCubit>()
                                    .remeasureDns(),
                    child: Text(
                      state.benchmarking
                          ? context.l10n.stabilizerMeasuringDns
                          : context.l10n.stabilizerRemeasureDns,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
