import 'dart:math' as math;
import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/presentation/widgets/hud_telemetry_wave.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/entities/live_stats.dart';

/// Hardware-accelerated cyberpunk HUD oscilloscope chart for real-time
/// latency and jitter telemetry visualization.
///
/// Features Catmull-Rom cubic Bezier splines, phosphor persistence trails,
/// neon glow bloom, calibrated voltage graticule lines, and lead beacon tracking.
class HudOscilloscopeChart extends StatelessWidget {
  /// Telemetry latency/jitter sample series.
  final List<double> jitterHistory;

  /// Current EWMA or immediate jitter reading in milliseconds.
  final double? currentJitter;

  /// Optional baseline reference latency/jitter to draw as a dashed graticule.
  final double? baselineJitter;

  /// Primary neon color for the oscilloscope beam.
  final Color? waveColor;

  /// Total height constraint for the chart (default 140.0).
  final double height;

  /// Whether the beam animates with active horizontal sweep and flutter.
  final bool isAnimated;

  const HudOscilloscopeChart({
    super.key,
    required this.jitterHistory,
    this.currentJitter,
    this.baselineJitter,
    this.waveColor,
    this.height = 140.0,
    this.isAnimated = true,
  });

  /// Convenience factory constructing [HudOscilloscopeChart] directly from [LiveStats].
  factory HudOscilloscopeChart.fromStats({
    Key? key,
    required LiveStats stats,
    double? baselineJitter,
    Color? waveColor,
    double height = 140.0,
    bool isAnimated = true,
  }) => HudOscilloscopeChart(
    key: key,
    jitterHistory: stats.samples.map((s) => s.latencyMs).toList(),
    currentJitter: stats.samples.isNotEmpty ? stats.ewmaJitterMs : null,
    baselineJitter: baselineJitter,
    waveColor: waveColor,
    height: height,
    isAnimated: isAnimated,
  );

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    if (jitterHistory.isEmpty) {
      return SizedBox(
        height: height,
        child: Center(
          child: Text('—', style: TextStyle(color: scheme.onSurfaceVariant)),
        ),
      );
    }

    final activeColor = waveColor ?? scheme.primary;
    final maxSample = jitterHistory.reduce(math.max);
    final calculatedMaxY = maxSample * 1.25;
    final effectiveMaxY = calculatedMaxY < 50.0 ? 50.0 : calculatedMaxY;

    return SizedBox(
      height: height,
      child: Container(
        padding: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: scheme.outlineVariant),
        ),
        child: Stack(
          children: [
            // ── Background Waveform with Phosphor Trails & Graticules ──
            Positioned.fill(
              child: HudTelemetryWave(
                values: jitterHistory,
                waveColor: activeColor,
                height: height,
                isAnimated: isAnimated,
                minValue: 0.0,
                maxValue: effectiveMaxY,
                strokeWidth: 2.2,
                glowIntensity: 1.2,
              ),
            ),

            // ── Baseline Reference Marker ──
            if (baselineJitter != null && baselineJitter! > 0)
              Positioned.fill(
                child: CustomPaint(
                  painter: _BaselineMarkerPainter(
                    baseline: baselineJitter!,
                    maxY: effectiveMaxY,
                    color: scheme.tertiary.withValues(alpha: 0.7),
                  ),
                ),
              ),

            // ── Top HUD Telemetry Readout Header ──
            Positioned(
              top: 0,
              left: 4,
              right: 4,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      context.l10n.latencyLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.type.label.copyWith(
                        color: scheme.onSurface.withValues(alpha: 0.7),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: activeColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                        color: activeColor.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 5,
                          height: 5,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: activeColor,
                            boxShadow: [
                              BoxShadow(
                                color: activeColor.withValues(alpha: 0.8),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          '±${currentJitter != null ? currentJitter!.toStringAsFixed(1) : '—'} ms',
                          style: context.type.data.copyWith(
                            fontWeight: FontWeight.bold,
                            color: activeColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BaselineMarkerPainter extends CustomPainter {
  final double baseline;
  final double maxY;
  final Color color;

  _BaselineMarkerPainter({
    required this.baseline,
    required this.maxY,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final normalized = (baseline / maxY).clamp(0.0, 1.0);
    final y = size.height * (1.0 - normalized);

    final paint =
        Paint()
          ..color = color
          ..strokeWidth = 1.0
          ..style = PaintingStyle.stroke;

    // Draw dashed baseline
    const dashWidth = 4.0;
    const dashSpace = 4.0;
    var startX = 0.0;
    while (startX < size.width) {
      canvas.drawLine(
        Offset(startX, y),
        Offset(math.min(startX + dashWidth, size.width), y),
        paint,
      );
      startX += dashWidth + dashSpace;
    }

    // Baseline text badge
    final textPainter = TextPainter(
      text: TextSpan(
        text: 'BL ${baseline.toStringAsFixed(1)}ms',
        style: AppTypography.standard.caption.copyWith(color: color),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    textPainter.paint(
      canvas,
      Offset(size.width - textPainter.width - 4, y - textPainter.height - 2),
    );
  }

  @override
  bool shouldRepaint(covariant _BaselineMarkerPainter oldDelegate) =>
      oldDelegate.baseline != baseline ||
      oldDelegate.maxY != maxY ||
      oldDelegate.color != color;
}
