import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_typography.dart';
import '../bloc/connection_compare_cubit.dart';

/// One-line Wi-Fi vs mobile verdict for the Status screen.
///
/// Says nothing unless both radios were actually read: a phone without a SIM
/// (or without the permission to read it) would otherwise be told that Wi-Fi
/// "looks stronger" than a mobile link that was never measured.
class ConnectionCompareLine extends StatelessWidget {
  const ConnectionCompareLine({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ConnectionCompareCubit>()..refresh(),
      child: const _LineBody(),
    );
  }
}

class _LineBody extends StatelessWidget {
  const _LineBody();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;

    return BlocBuilder<ConnectionCompareCubit, ConnectionCompareState>(
      builder: (context, state) {
        if (state.loading ||
            state.wifi == null ||
            !state.cellular.hasSignalInfo) {
          return const SizedBox.shrink();
        }
        final headline = switch (state.verdict) {
          ConnectionVerdict.wifi => l10n.connCompareWifiStronger,
          ConnectionVerdict.cellular => l10n.connCompareCellStronger,
          ConnectionVerdict.bothWeak => l10n.connCompareBothWeak,
          ConnectionVerdict.even => l10n.connCompareEven,
          ConnectionVerdict.unknown => null,
        };
        if (headline == null) return const SizedBox.shrink();

        final cell = state.cellular;
        final mobile = [
          if (cell.operatorName != null) cell.operatorName!,
          if (cell.generation != null) cell.generation!,
        ].join(' · ');

        return Padding(
          padding: const EdgeInsets.only(top: 14),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: scheme.outlineVariant),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.signal_cellular_alt_rounded,
                    size: 20,
                    color: scheme.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        headline,
                        style: context.type.section.copyWith(
                          color: scheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        mobile.isEmpty
                            ? l10n.connCompareBasis
                            : '$mobile · ${l10n.connCompareBasis}',
                        style: context.type.caption.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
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
