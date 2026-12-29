import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/widgets/plain_row.dart';
import '../bloc/connection_compare_cubit.dart';

/// "Mobile data looks stronger right now" — said only when it is, because
/// only then is there something to do about it.
///
/// Says nothing unless both radios were actually read: a phone without a SIM
/// (or without the permission to read it) would otherwise be told about a
/// mobile link that was never measured.
///
/// Reads the [ConnectionCompareCubit] provided above it, so pulling the
/// screen down can refresh it together with everything else.
class ConnectionCompareLine extends StatelessWidget {
  const ConnectionCompareLine({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocBuilder<ConnectionCompareCubit, ConnectionCompareState>(
      builder: (context, state) {
        if (state.loading ||
            state.wifi == null ||
            !state.cellular.hasSignalInfo ||
            state.verdict != ConnectionVerdict.cellular) {
          return const SizedBox.shrink();
        }
        final cell = state.cellular;
        final mobile = [
          if (cell.operatorName != null) cell.operatorName!,
          if (cell.generation != null) cell.generation!,
        ].join(' · ');

        return PlainRow(
          title: l10n.connCompareCellStronger,
          subtitle:
              mobile.isEmpty
                  ? l10n.connCompareBasis
                  : '$mobile · ${l10n.connCompareBasis}',
        );
      },
    );
  }
}
