import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Visualization mode for [HudTelemetryWave].
enum HudWaveMode {
  /// Continuous oscilloscope trace with Catmull-Rom cubic Bezier spline.
  oscilloscope,

  /// Linear segmented telemetry polyline.
  linear,
}

/// A reusable cyberpunk HUD oscilloscope telemetry wave widget.
///
/// Visualizes discrete telemetry samples with hardware-accelerated cubic Bezier
/// splines, multi-tier neon glow strokes, and vertical phosphor fade fills.
class HudTelemetryWave extends StatefulWidget {
  /// Creates a [HudTelemetryWave] widget.
  const HudTelemetryWave({
    required this.values,
    required this.waveColor,
    this.isAnimated = true,
    this.height = 60.0,
    this.width,
    this.minValue,
    this.maxValue,
    this.strokeWidth = 2.0,
    this.glowIntensity = 1.0,
    this.showFill = true,
    this.showGlow = true,
    this.showGrid = true,
    this.showLeadDot = true,
    this.mode = HudWaveMode.oscilloscope,
    this.animationDuration = const Duration(milliseconds: 2400),
    super.key,
  });

  /// Telemetry sample values to render.
  final List<double> values;

  /// Primary neon color of the waveform trace.
  final Color waveColor;

  /// Whether the wave animates with live horizontal sweep and harmonic flutter.
  final bool isAnimated;

  /// Height constraint for the waveform canvas (default: 60.0).
  final double height;

  /// Optional width constraint (defaults to expanding to available width).
  final double? width;

  /// Explicit floor value for vertical normalization.
  /// If omitted, automatically computed from [values].
  final double? minValue;

  /// Explicit ceiling value for vertical normalization.
  /// If omitted, automatically computed from [values].
  final double? maxValue;

  /// Thickness of the primary core beam line (default: 2.0).
  final double strokeWidth;

  /// Multiplier for the multi-tier neon halo bloom (0.0 = no glow, 1.0 = standard HUD).
  final double glowIntensity;

  /// Whether to render the phosphor fade vertical gradient fill below the wave.
  final bool showFill;

  /// Whether to render outer neon blur glow passes.
  final bool showGlow;

  /// Whether to draw subtle background HUD amplitude graticule lines.
  final bool showGrid;

  /// Whether to render a pulsating beacon dot at the newest sample point.
  final bool showLeadDot;

  /// Interpolation mode (smooth spline oscilloscope vs linear).
  final HudWaveMode mode;

  /// Duration of one complete animation cycle.
  final Duration animationDuration;

  @override
  State<HudTelemetryWave> createState() => _HudTelemetryWaveState();
}

class _HudTelemetryWaveState extends State<HudTelemetryWave>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateAnimationState();
  }

  @override
  void didUpdateWidget(covariant HudTelemetryWave oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.animationDuration != oldWidget.animationDuration) {
      _controller.duration = widget.animationDuration;
    }
    if (widget.isAnimated != oldWidget.isAnimated) {
      _updateAnimationState();
    }
  }

  void _updateAnimationState() {
    final disableAnimations =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final shouldAnimate = widget.isAnimated && !disableAnimations;
    if (shouldAnimate) {
      if (!_controller.isAnimating) {
        _controller.repeat();
      }
    } else {
      if (_controller.isAnimating) {
        _controller.stop();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final disableAnimations =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    final effectivelyAnimated = widget.isAnimated && !disableAnimations;

    Widget content = RepaintBoundary(
      child: CustomPaint(
        painter: _TelemetryWavePainter(
          values: widget.values,
          waveColor: widget.waveColor,
          progress: 0.0,
          minValue: widget.minValue,
          maxValue: widget.maxValue,
          strokeWidth: widget.strokeWidth,
          glowIntensity: widget.glowIntensity,
          showFill: widget.showFill,
          showGlow: widget.showGlow,
          showGrid: widget.showGrid,
          showLeadDot: widget.showLeadDot,
          mode: widget.mode,
        ),
        size: Size(widget.width ?? double.infinity, widget.height),
      ),
    );

    if (effectivelyAnimated) {
      content = AnimatedBuilder(
        animation: _controller,
        builder:
            (context, _) => RepaintBoundary(
              child: CustomPaint(
                painter: _TelemetryWavePainter(
                  values: widget.values,
                  waveColor: widget.waveColor,
                  progress: _controller.value,
                  minValue: widget.minValue,
                  maxValue: widget.maxValue,
                  strokeWidth: widget.strokeWidth,
                  glowIntensity: widget.glowIntensity,
                  showFill: widget.showFill,
                  showGlow: widget.showGlow,
                  showGrid: widget.showGrid,
                  showLeadDot: widget.showLeadDot,
                  mode: widget.mode,
                ),
                size: Size(widget.width ?? double.infinity, widget.height),
              ),
            ),
      );
    }

    return SizedBox(height: widget.height, width: widget.width, child: content);
  }
}

class _TelemetryWavePainter extends CustomPainter {
  const _TelemetryWavePainter({
    required this.values,
    required this.waveColor,
    required this.progress,
    required this.minValue,
    required this.maxValue,
    required this.strokeWidth,
    required this.glowIntensity,
    required this.showFill,
    required this.showGlow,
    required this.showGrid,
    required this.showLeadDot,
    required this.mode,
  });

  final List<double> values;
  final Color waveColor;
  final double progress;
  final double? minValue;
  final double? maxValue;
  final double strokeWidth;
  final double glowIntensity;
  final bool showFill;
  final bool showGlow;
  final bool showGrid;
  final bool showLeadDot;
  final HudWaveMode mode;

  static const double _kVerticalPadding = 4.0;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0) {
      return;
    }

    if (showGrid) {
      _paintGraticuleGrid(canvas, size);
    }

    if (values.isEmpty) {
      _paintStandbyWave(canvas, size);
      return;
    }

    if (values.length == 1) {
      _paintSingleValueWave(canvas, size);
      return;
    }

    _paintMultiValueWave(canvas, size);
  }

  void _paintGraticuleGrid(Canvas canvas, Size size) {
    final gridPaint =
        Paint()
          ..color = waveColor.withValues(alpha: 0.08)
          ..strokeWidth = 0.8
          ..style = PaintingStyle.stroke;

    // Horizontal graticules (25%, 50%, 75%)
    for (var i = 1; i <= 3; i++) {
      final y = size.height * (i * 0.25);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Subtle moving vertical sweep scanline
    final sweepX = progress * size.width;
    final sweepPaint =
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              waveColor.withValues(alpha: 0.0),
              waveColor.withValues(alpha: 0.22),
              waveColor.withValues(alpha: 0.0),
            ],
          ).createShader(Rect.fromLTWH(sweepX, 0, 1.2, size.height))
          ..strokeWidth = 1.2;
    canvas.drawLine(Offset(sweepX, 0), Offset(sweepX, size.height), sweepPaint);
  }

  void _paintStandbyWave(Canvas canvas, Size size) {
    final centerY = size.height * 0.5;
    final path = Path();
    const steps = 36;
    for (var s = 0; s <= steps; s++) {
      final frac = s / steps;
      final x = frac * size.width;
      final y =
          centerY + 2.5 * math.sin(frac * 4 * math.pi + progress * 2 * math.pi);
      if (s == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    _renderWavePaints(canvas, size, path, Offset(size.width, centerY));
  }

  void _paintSingleValueWave(Canvas canvas, Size size) {
    final val = values.first;
    final availableHeight = size.height - (2 * _kVerticalPadding);
    var y = size.height * 0.5;
    if (minValue != null &&
        maxValue != null &&
        (maxValue! - minValue!).abs() > 1e-6) {
      final norm =
          ((val.isFinite ? val : minValue!) - minValue!) /
          (maxValue! - minValue!);
      y = _kVerticalPadding + (1.0 - norm.clamp(0.0, 1.0)) * availableHeight;
    }
    final path = Path();
    const steps = 36;
    for (var s = 0; s <= steps; s++) {
      final frac = s / steps;
      final x = frac * size.width;
      final waveY =
          y + 1.2 * math.sin(frac * 6 * math.pi + progress * 2 * math.pi);
      if (s == 0) {
        path.moveTo(x, waveY);
      } else {
        path.lineTo(x, waveY);
      }
    }
    _renderWavePaints(canvas, size, path, Offset(size.width, y));
  }

  void _paintMultiValueWave(Canvas canvas, Size size) {
    double? computedMin = minValue;
    double? computedMax = maxValue;

    for (final val in values) {
      if (val.isFinite) {
        if (computedMin == null || val < computedMin) computedMin = val;
        if (computedMax == null || val > computedMax) computedMax = val;
      }
    }

    computedMin ??= 0.0;
    computedMax ??= (computedMin + 1.0);

    final range = computedMax - computedMin;
    final availableHeight = size.height - (2 * _kVerticalPadding);
    final count = values.length;
    final stepX = size.width / (count - 1);

    final points = <Offset>[];
    for (var i = 0; i < count; i++) {
      final rawVal = values[i];
      final safeVal = rawVal.isFinite ? rawVal : computedMin;
      final norm = range.abs() > 1e-6 ? (safeVal - computedMin) / range : 0.5;
      final x = i * stepX;

      // Micro harmonic flutter for organic oscilloscope oscillation
      final flutter =
          1.2 *
          math.sin((i / count) * 4 * math.pi + progress * 2 * math.pi) *
          math.sin(progress * 2 * math.pi);

      final y = _kVerticalPadding + (1.0 - norm) * availableHeight + flutter;
      points.add(Offset(x, y.clamp(0.0, size.height)));
    }

    final strokePath = Path();
    strokePath.moveTo(points.first.dx, points.first.dy);

    if (mode == HudWaveMode.linear || count <= 2) {
      for (var i = 1; i < count; i++) {
        strokePath.lineTo(points[i].dx, points[i].dy);
      }
    } else {
      // Catmull-Rom cubic Bezier interpolation
      for (var i = 0; i < count - 1; i++) {
        final p0 =
            i > 0
                ? points[i - 1]
                : Offset(
                  2 * points[0].dx - points[1].dx,
                  2 * points[0].dy - points[1].dy,
                );
        final p1 = points[i];
        final p2 = points[i + 1];
        final p3 =
            i + 2 < count
                ? points[i + 2]
                : Offset(
                  2 * points[count - 1].dx - points[count - 2].dx,
                  2 * points[count - 1].dy - points[count - 2].dy,
                );

        final c1X = p1.dx + (p2.dx - p0.dx) / 6.0;
        final c1Y = (p1.dy + (p2.dy - p0.dy) / 6.0).clamp(0.0, size.height);
        final c2X = p2.dx - (p3.dx - p1.dx) / 6.0;
        final c2Y = (p2.dy - (p3.dy - p1.dy) / 6.0).clamp(0.0, size.height);

        strokePath.cubicTo(c1X, c1Y, c2X, c2Y, p2.dx, p2.dy);
      }
    }

    _renderWavePaints(canvas, size, strokePath, points.last);
  }

  void _renderWavePaints(
    Canvas canvas,
    Size size,
    Path strokePath,
    Offset leadPoint,
  ) {
    // 1. Phosphor fade vertical gradient fill
    if (showFill) {
      final fillPath =
          Path.from(strokePath)
            ..lineTo(size.width, size.height)
            ..lineTo(0, size.height)
            ..close();

      final fillShader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          waveColor.withValues(alpha: 0.26),
          waveColor.withValues(alpha: 0.08),
          waveColor.withValues(alpha: 0.0),
        ],
        stops: const [0.0, 0.55, 1.0],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

      canvas.drawPath(
        fillPath,
        Paint()
          ..shader = fillShader
          ..style = PaintingStyle.fill,
      );
    }

    // 2. Outer ambient halo glow pass
    if (showGlow && glowIntensity > 0.0) {
      final outerGlowPaint =
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = strokeWidth * 3.5
            ..color = waveColor.withValues(
              alpha: (0.18 * glowIntensity).clamp(0.0, 1.0),
            )
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5.0);
      canvas.drawPath(strokePath, outerGlowPaint);

      // Mid bloom glow pass
      final midGlowPaint =
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = strokeWidth * 2.0
            ..color = waveColor.withValues(
              alpha: (0.35 * glowIntensity).clamp(0.0, 1.0),
            )
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.0);
      canvas.drawPath(strokePath, midGlowPaint);
    }

    // 3. Core neon beam
    final corePaint =
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = strokeWidth
          ..color = waveColor
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(strokePath, corePaint);

    // 4. White-hot center core
    final whiteCorePaint =
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = math.max(0.6, strokeWidth * 0.4)
          ..color = Colors.white.withValues(alpha: 0.65)
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(strokePath, whiteCorePaint);

    // 5. Pulsing lead telemetry beacon
    if (showLeadDot) {
      final pulseRadius = 3.0 + 5.0 * progress;
      final pulseAlpha = ((1.0 - progress) * 0.6).clamp(0.0, 1.0);
      final ripplePaint =
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.0
            ..color = waveColor.withValues(alpha: pulseAlpha);
      canvas.drawCircle(leadPoint, pulseRadius, ripplePaint);

      canvas.drawCircle(
        leadPoint,
        strokeWidth * 1.5,
        Paint()..color = waveColor,
      );
      canvas.drawCircle(
        leadPoint,
        strokeWidth * 0.75,
        Paint()..color = Colors.white,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _TelemetryWavePainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.waveColor != waveColor ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.glowIntensity != glowIntensity ||
        oldDelegate.showFill != showFill ||
        oldDelegate.showGlow != showGlow ||
        oldDelegate.showGrid != showGrid ||
        oldDelegate.showLeadDot != showLeadDot ||
        oldDelegate.mode != mode ||
        oldDelegate.minValue != minValue ||
        oldDelegate.maxValue != maxValue ||
        !_listEquals(oldDelegate.values, values);
  }

  bool _listEquals(List<double> a, List<double> b) {
    if (identical(a, b)) return true;
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}
