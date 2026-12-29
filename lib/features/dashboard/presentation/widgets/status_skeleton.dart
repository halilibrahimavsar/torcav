import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/state_field_palette.dart';
import '../../../../core/theme/widgets/state_field.dart';
import '../../domain/services/path_verdict.dart';
import 'connection_path.dart';

/// The Status screen in the moment before its first reading: the same field
/// and the same path, still dashed — nothing has been looked at yet, and the
/// drawing says exactly that.
class StatusSkeleton extends StatelessWidget {
  const StatusSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return StateField(
      tone: FieldTone.none,
      builder:
          (context, colors) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: 48,
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    l10n.appTitle,
                    style: context.type.section.copyWith(color: colors.ink),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 94),
                child: Text(
                  l10n.statusLoading,
                  style: context.type.display.copyWith(color: colors.ink),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: ConnectionPath(
                  verdict: const PathVerdict(
                    radio: LegCondition.unknown,
                    line: LegCondition.unknown,
                  ),
                  color: colors.ink,
                  ground: colors.ground,
                  phoneLabel: l10n.pathPhone,
                  middleLabel: l10n.deviceRouter,
                  internetLabel: l10n.pathInternet,
                  semanticsLabel: l10n.statusLoading,
                ),
              ),
            ],
          ),
    );
  }
}
