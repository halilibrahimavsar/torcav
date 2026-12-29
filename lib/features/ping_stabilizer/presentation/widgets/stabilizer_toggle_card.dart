import 'package:torcav/core/utils/local_number.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_typography.dart';
import '../bloc/ping_stabilizer_cubit.dart';
import '../bloc/ping_stabilizer_state.dart';
import 'stabilizer_start_flow.dart';

/// Compact toggle used both on the Dashboard quick-access tile and on the
/// PingStabilizerPage hero section.
///
/// With [onTap] (dashboard) a tap on the card opens the stabilizer page;
/// without it (the page itself) a tap on the card flips the switch, so the
/// whole card does what it looks like it does.
class StabilizerToggleCard extends StatelessWidget {
  final VoidCallback? onTap;

  const StabilizerToggleCard({super.key, this.onTap});

  static Future<void> _toggle(BuildContext context, bool on) async {
    final cubit = context.read<PingStabilizerCubit>();
    if (!on) {
      unawaited(cubit.stopStabilizer());
      return;
    }
    await startStabilizerFlow(context);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    return BlocBuilder<PingStabilizerCubit, PingStabilizerState>(
      builder: (context, state) {
        final isActive = state.status == StabilizerStatus.active;
        final isBusy =
            state.status == StabilizerStatus.starting ||
            state.status == StabilizerStatus.requestingPermission ||
            state.status == StabilizerStatus.stopping;
        final stats = state.stats;

        final String subtitle;
        if (!isActive) {
          subtitle = l10n.pingStabilizerToggleHint;
        } else if (stats.offline) {
          subtitle = l10n.stabilizerNoNetwork;
        } else if (stats.noResponse) {
          subtitle = l10n.stabilizerNoResponse;
        } else if (stats.answeredLatencies.isEmpty) {
          subtitle = l10n.stabilizerHudMeasuring;
        } else {
          subtitle =
              '${stats.ewmaLatencyMs.toStringAsFixed(0)} ms · '
              '${l10n.jitterLabel.toLowerCase()} ${stats.jitterMs.fixed(1)} ms';
        }

        return Card(
          color: scheme.surfaceContainerHighest.withValues(alpha: 0.6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: (isActive ? scheme.primary : scheme.outline).withValues(
                alpha: 0.3,
              ),
            ),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: onTap ?? (isBusy ? null : () => _toggle(context, !isActive)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(
                    isActive ? Icons.shield_rounded : Icons.shield_outlined,
                    color: isActive ? scheme.primary : scheme.onSurfaceVariant,
                    size: 32,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.pingStabilizerDrawerLabel,
                          style: context.type.label.copyWith(
                            fontSize: 14,
                            color: scheme.onSurface,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          subtitle,
                          style: context.type.caption.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isBusy)
                    const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  else
                    Switch(
                      value: isActive,
                      onChanged: (v) => _toggle(context, v),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
