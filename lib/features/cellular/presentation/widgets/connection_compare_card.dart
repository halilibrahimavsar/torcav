import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/widgets/plain_row.dart';
import '../../../../core/utils/local_number.dart';
import '../bloc/connection_compare_cubit.dart';

/// Side-by-side Wi-Fi vs mobile snapshot with a one-line verdict.
///
/// The operator-network half of the product promise: the app can't manage
/// the carrier's network, but it can tell the user which of their two
/// links is worth being on right now.
class ConnectionCompareCard extends StatelessWidget {
  const ConnectionCompareCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ConnectionCompareCubit>()..refresh(),
      child: const _CardBody(),
    );
  }
}

class _CardBody extends StatelessWidget {
  const _CardBody();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;

    return BlocBuilder<ConnectionCompareCubit, ConnectionCompareState>(
      builder: (context, state) {
        final verdict = switch (state.verdict) {
          ConnectionVerdict.wifi => l10n.connCompareWifiStronger,
          ConnectionVerdict.cellular => l10n.connCompareCellStronger,
          ConnectionVerdict.bothWeak => l10n.connCompareBothWeak,
          ConnectionVerdict.even => l10n.connCompareEven,
          ConnectionVerdict.unknown => null,
        };
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(
                      l10n.connCompareTitle,
                      style: context.type.title.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  tooltip: l10n.refreshScanTooltip,
                  onPressed:
                      state.loading
                          ? null
                          : () =>
                              context.read<ConnectionCompareCubit>().refresh(),
                  icon: const Icon(Icons.refresh_rounded),
                ),
              ],
            ),
            _wifiRow(l10n, state),
            _mobileRow(l10n, state),
            if (verdict != null) ...[
              const SizedBox(height: 12),
              Text(
                '$verdict. ${l10n.connCompareBasis}',
                style: context.type.bodySmall.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  Widget _wifiRow(AppLocalizations l10n, ConnectionCompareState state) {
    final wifi = state.wifi;
    if (wifi == null) {
      return PlainRow(title: 'Wi-Fi', subtitle: l10n.connCompareNoWifi);
    }
    final band = _band(wifi.frequency);
    return PlainRow(
      title: 'Wi-Fi',
      value: '${wifi.rssi} dBm',
      subtitle: [
        if (wifi.ssid.isNotEmpty) wifi.ssid,
        if (band != null) band,
      ].join(' · '),
    );
  }

  Widget _mobileRow(AppLocalizations l10n, ConnectionCompareState state) {
    final cell = state.cellular;
    final headline = [
      if (cell.operatorName != null) cell.operatorName!,
      if (cell.generation != null) cell.generation!,
    ].join(' ');
    return PlainRow(
      title: l10n.connCompareCellular,
      value: cell.dbm == null ? null : '${cell.dbm} dBm',
      subtitle:
          cell.hasSignalInfo
              ? headline
              : cell.permissionMissing
              ? l10n.connCompareCellPermission
              : [
                if (headline.isNotEmpty) headline,
                l10n.connCompareNoCell,
              ].join(' · '),
    );
  }

  static String? _band(int mhz) {
    if (mhz >= 5925) return '6 GHz';
    if (mhz >= 4900) return '5 GHz';
    if (mhz >= 2400) return '${2.4.fixed(1)} GHz';
    return null;
  }
}
