import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/state_field_palette.dart';
import '../../../../core/utils/local_number.dart';
import '../../domain/services/plan_pattern.dart';

/// Recent results as bars under the line the plan promises.
///
/// One series in the field's own ink; the plan is a dashed line with its
/// value written on it, so nothing depends on telling two colours apart.
class PlanBars extends StatelessWidget {
  const PlanBars({super.key, required this.pattern, required this.colors});

  final PlanPattern pattern;
  final FieldColors colors;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final peak = math.max(pattern.planMbps, pattern.best);
    return Semantics(
      label: l10n.guidePlanBarsSemantics(
        pattern.downloads.map((d) => d.fixed(0)).join(', '),
        pattern.planMbps.fixed(0),
      ),
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.guidePlanLine(pattern.planMbps.fixed(0)),
            style: context.type.label.copyWith(color: colors.ink),
          ),
          const SizedBox(height: 4),
          SizedBox(
            height: 96,
            child: Stack(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (final (i, value) in pattern.downloads.indexed) ...[
                      if (i > 0) const SizedBox(width: 6),
                      Expanded(
                        child: Tooltip(
                          message: '${value.fixed(0)} Mbps',
                          triggerMode: TooltipTriggerMode.tap,
                          child: SizedBox(
                            height: double.infinity,
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              child: FractionallySizedBox(
                                heightFactor: (value / peak).clamp(0.02, 1.0),
                                widthFactor: 1,
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: colors.ink,
                                    borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(4),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                Positioned.fill(
                  child: IgnorePointer(
                    child: CustomPaint(
                      painter: _PlanLinePainter(
                        fraction: pattern.planMbps / peak,
                        color: colors.ink,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PlanLinePainter extends CustomPainter {
  const _PlanLinePainter({required this.fraction, required this.color});

  final double fraction;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final y = math.max(1.0, size.height * (1 - fraction));
    final paint =
        Paint()
          ..color = color
          ..strokeWidth = 2;
    for (var x = 0.0; x < size.width; x += 9) {
      canvas.drawLine(
        Offset(x, y),
        Offset(math.min(x + 5, size.width), y),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_PlanLinePainter old) =>
      old.fraction != fraction || old.color != color;
}
