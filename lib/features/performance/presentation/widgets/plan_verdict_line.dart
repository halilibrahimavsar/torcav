import 'package:flutter/material.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/settings/app_settings_store.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/semantic_colors.dart';
import '../../domain/entities/measured_on.dart';
import 'measured_on_label.dart';
import 'speed_tones.dart';

/// One line under the gauge: the result as a share of the plan, in the plan
/// card's colours. The first thing people look for after a test is "am I
/// getting what I pay for", not the Mbps figure on its own.
class PlanVerdictLine extends StatelessWidget {
  const PlanVerdictLine({
    super.key,
    required this.downloadMbps,
    required this.measuredOn,
  });

  final double downloadMbps;
  final MeasuredOn measuredOn;

  @override
  Widget build(BuildContext context) {
    // Over mobile data the home plan is not the yardstick: say what was
    // measured instead, so nobody reads a 4G result as their home line.
    if (!measuredOn.countsForPlan()) {
      if (measuredOn.link == MeasuredLink.unknown) {
        return const SizedBox.shrink();
      }
      final where = measuredOnLabel(context.l10n, measuredOn);
      return Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Row(
          key: const ValueKey('speed-measured-on'),
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              measuredOnIcon(measuredOn),
              size: 18,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                measuredOn.isMobile
                    ? context.l10n.speedMeasuredOnMobileNote(where)
                    : context.l10n.speedMeasuredOnOtherNote(where),
                style: context.type.body.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      );
    }
    final plan = getIt<AppSettingsStore>().value.planDownloadMbps;
    if (plan == null || plan <= 0 || downloadMbps <= 0) {
      return const SizedBox.shrink();
    }
    final tone = speedPlanTone(downloadMbps, plan)!;
    final color = context.semantic.of(tone);
    final pct = (downloadMbps / plan * 100).round();
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Row(
        key: const ValueKey('speed-plan-verdict'),
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            tone == SemanticTone.good
                ? Icons.check_circle_rounded
                : Icons.info_rounded,
            size: 18,
            color: color,
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              context.l10n.speedResultVsPlan(pct, plan.toStringAsFixed(0)),
              style: context.type.body.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
