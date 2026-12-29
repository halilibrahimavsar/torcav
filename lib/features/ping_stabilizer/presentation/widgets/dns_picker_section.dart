import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_typography.dart';
import '../bloc/ping_stabilizer_cubit.dart';
import '../bloc/ping_stabilizer_state.dart';

/// Resolver choice: the auto switch (on by default), the measured public
/// candidates, and the network's own resolver as a non-selectable reference
/// so the user can see whether switching helps at all.
class DnsPickerSection extends StatelessWidget {
  const DnsPickerSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PingStabilizerCubit, PingStabilizerState>(
      builder: (context, state) {
        final scheme = Theme.of(context).colorScheme;
        final cubit = context.read<PingStabilizerCubit>();
        String rtt(double? ms) =>
            ms == null ? '—' : '${ms.toStringAsFixed(0)} ms';
        final system = state.systemDns;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    context.l10n.dnsLabel,
                    style: context.type.section,
                  ),
                ),
                Text(context.l10n.autoLabel, style: context.type.label),
                const SizedBox(width: 4),
                Switch(
                  value: state.autoSwitchDns,
                  onChanged: cubit.setAutoSwitchDns,
                ),
              ],
            ),
            Text(
              context.l10n.stabilizerAutoDnsHint,
              style: context.type.caption.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8),
            ...state.dnsCandidates.map((c) {
              final isActive = state.activeDns?.ip == c.ip;
              return ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  isActive ? Icons.check_circle : Icons.circle_outlined,
                  color: isActive ? scheme.primary : scheme.onSurfaceVariant,
                ),
                title: Text('${c.label} · ${c.ip}'),
                subtitle: Text(rtt(c.lastRttMs)),
                onTap: () => cubit.selectDns(c),
              );
            }),
            if (system != null)
              ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                enabled: false,
                leading: Icon(
                  Icons.router_outlined,
                  color: scheme.onSurfaceVariant,
                ),
                title: Text(
                  '${context.l10n.stabilizerSystemDnsLabel} · ${system.ip}',
                ),
                subtitle: Text(
                  '${rtt(system.lastRttMs)} · ${context.l10n.stabilizerSystemDnsHint}',
                ),
              ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: state.benchmarking ? null : cubit.remeasureDns,
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: Text(
                  state.benchmarking
                      ? context.l10n.stabilizerMeasuringDns
                      : context.l10n.stabilizerRemeasureDns,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
