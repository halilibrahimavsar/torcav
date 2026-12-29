import 'package:flutter/material.dart';

import '../../../../../core/extensions/context_extensions.dart';
import '../../../../../core/motion/motion.dart';
import '../../../../../core/theme/app_typography.dart';
import 'speed_colors.dart';
import 'speed_trace.dart';

/// The run as a curve: download on the left half, upload on the right.
///
/// It answers what one number cannot — was the line steady, or did it swing?
class SpeedRibbon extends StatelessWidget {
  const SpeedRibbon({super.key, required this.trace, this.height = 72});

  final SpeedTrace trace;
  final double height;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final colors = SpeedColors.of(context);
    final caption = context.type.caption.copyWith(
      color: scheme.onSurfaceVariant,
    );
    return Semantics(
      label: context.l10n.speedRibbonSemantics(trace.peak.toStringAsFixed(0)),
      child: ExcludeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(context.l10n.speedRibbonTitle, style: caption),
                ),
                Text(
                  context.l10n.speedRibbonPeak(trace.peak.toStringAsFixed(0)),
                  style: caption,
                ),
              ],
            ),
            const SizedBox(height: 6),
            SizedBox(
              height: height,
              // Readings come five times a second; the edge glides from one
              // to the next, and a new peak rescales instead of jumping.
              child: TweenAnimationBuilder<Offset>(
                tween: Tween(end: Offset(trace.head, trace.peak)),
                duration: Motion.of(context, const Duration(milliseconds: 220)),
                builder:
                    (context, at, _) => CustomPaint(
                      painter: _RibbonPainter(
                        trace: trace,
                        head: at.dx,
                        peak: at.dy,
                        download: colors.download,
                        upload: colors.upload,
                        grid: scheme.outlineVariant,
                        surface: scheme.surface,
                      ),
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RibbonPainter extends CustomPainter {
  const _RibbonPainter({
    required this.trace,
    required this.head,
    required this.peak,
    required this.download,
    required this.upload,
    required this.grid,
    required this.surface,
  });

  final SpeedTrace trace;
  final double head;
  final double peak;
  final Color download;
  final Color upload;
  final Color grid;
  final Color surface;

  @override
  void paint(Canvas canvas, Size size) {
    final base = size.height - 1;
    canvas.drawLine(
      Offset(0, base),
      Offset(size.width, base),
      Paint()
        ..color = grid
        ..strokeWidth = 1,
    );
    if (peak <= 0) return;
    canvas.save();
    canvas.clipRect(Rect.fromLTRB(0, 0, size.width * head, size.height));
    _leg(canvas, size, trace.download, 0, download);
    _leg(canvas, size, trace.upload, 0.5, upload);
    canvas.restore();
  }

  void _leg(
    Canvas canvas,
    Size size,
    List<TracePoint> points,
    double from,
    Color color,
  ) {
    if (points.length < 2) return;
    const top = 4.0;
    final bottom = size.height - 1;
    // A small gap keeps the two halves apart.
    final left = size.width * from + (from > 0 ? 3 : 0);
    final width = size.width / 2 - 3;
    Offset place(TracePoint p) => Offset(
      left + width * p.at,
      bottom - (bottom - top) * (p.mbps / peak).clamp(0.0, 1.0),
    );

    final line = Path();
    var last = place(points.first);
    line.moveTo(last.dx, last.dy);
    for (final p in points.skip(1)) {
      final next = place(p);
      // Level tangents: rounded, yet never above or below a real reading.
      final mid = (last.dx + next.dx) / 2;
      line.cubicTo(mid, last.dy, mid, next.dy, next.dx, next.dy);
      last = next;
    }
    final area =
        Path.from(line)
          ..lineTo(last.dx, bottom)
          ..lineTo(place(points.first).dx, bottom)
          ..close();
    canvas
      ..drawPath(area, Paint()..color = color.withValues(alpha: 0.14))
      ..drawPath(
        line,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..strokeJoin = StrokeJoin.round
          ..strokeCap = StrokeCap.round,
      );
  }

  @override
  bool shouldRepaint(_RibbonPainter old) =>
      old.trace != trace ||
      old.head != head ||
      old.peak != peak ||
      old.download != download ||
      old.upload != upload ||
      old.grid != grid;
}
