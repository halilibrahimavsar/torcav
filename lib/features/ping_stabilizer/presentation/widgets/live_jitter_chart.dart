import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/app_typography.dart';
import '../../domain/entities/live_stats.dart';

/// Live latency of answered probes as a plain line: no glow, no sweep, no
/// animation (the calm redesign). A dashed line marks this network's
/// baseline once the native engine trusts one. Unanswered probes are left
/// out rather than drawn as the last good value.
class LiveJitterChart extends StatelessWidget {
  final LiveStats stats;
  final double height;

  const LiveJitterChart({super.key, required this.stats, this.height = 140});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final values = stats.answeredLatencies;
    if (values.isEmpty) {
      return SizedBox(
        height: height,
        child: Center(
          child: Text('—', style: TextStyle(color: scheme.onSurfaceVariant)),
        ),
      );
    }
    final peak = values.reduce(math.max);
    final maxY = math.max(50.0, (peak * 1.2 / 10).ceil() * 10.0);
    final caption = context.type.caption.copyWith(
      color: scheme.onSurfaceVariant,
    );
    return SizedBox(
      height: height,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('${maxY.toStringAsFixed(0)} ms', style: caption),
              Text('0', style: caption),
            ],
          ),
          const SizedBox(width: 8),
          Expanded(
            child: CustomPaint(
              painter: _LatencyLinePainter(
                values: values,
                maxY: maxY,
                baseline: stats.baselineMs,
                line: scheme.primary,
                grid: scheme.outlineVariant,
                baselineColor: scheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LatencyLinePainter extends CustomPainter {
  final List<double> values;
  final double maxY;
  final double? baseline;
  final Color line;
  final Color grid;
  final Color baselineColor;

  _LatencyLinePainter({
    required this.values,
    required this.maxY,
    required this.baseline,
    required this.line,
    required this.grid,
    required this.baselineColor,
  });

  double _y(double v, Size size) =>
      size.height * (1 - (v / maxY).clamp(0.0, 1.0));

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint =
        Paint()
          ..color = grid
          ..strokeWidth = 1;
    for (final f in [0.0, 0.5, 1.0]) {
      final y = size.height * f;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final base = baseline;
    if (base != null && base > 0) {
      final paint =
          Paint()
            ..color = baselineColor
            ..strokeWidth = 1;
      final y = _y(base, size);
      for (var x = 0.0; x < size.width; x += 8) {
        canvas.drawLine(
          Offset(x, y),
          Offset(math.min(x + 4, size.width), y),
          paint,
        );
      }
    }

    final step =
        values.length > 1
            ? size.width / (LiveStats.windowSize - 1)
            : size.width;
    // Newest sample at the right edge.
    final start = size.width - step * (values.length - 1);
    final path = Path();
    for (var i = 0; i < values.length; i++) {
      final p = Offset(start + step * i, _y(values[i], size));
      if (i == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = line
        ..strokeWidth = 2
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(
      Offset(start + step * (values.length - 1), _y(values.last, size)),
      3,
      Paint()..color = line,
    );
  }

  @override
  bool shouldRepaint(covariant _LatencyLinePainter old) =>
      old.values != values ||
      old.maxY != maxY ||
      old.baseline != baseline ||
      old.line != line;
}
