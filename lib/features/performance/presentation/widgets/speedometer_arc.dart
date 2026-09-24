import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/neon_widgets.dart';
import '../../domain/entities/speed_test_progress.dart';
import 'package:torcav/core/theme/app_typography.dart';

class SpeedometerArc extends StatefulWidget {
  final double download;
  final double upload;
  final double? value;
  final double maxSpeed;
  final double? maxValue;
  final String unit;
  final String? quality;
  final double aspectRatio;
  final SpeedTestPhase phase;
  final Color? downloadColor;
  final Color? uploadColor;
  final VoidCallback? onTap;

  const SpeedometerArc({
    super.key,
    this.download = 0.0,
    this.upload = 0.0,
    this.value,
    this.maxSpeed = 100.0,
    this.maxValue,
    this.unit = 'MBPS',
    this.quality,
    this.aspectRatio = 1.0,
    this.phase = SpeedTestPhase.idle,
    this.downloadColor,
    this.uploadColor,
    this.onTap,
  });

  @override
  State<SpeedometerArc> createState() => _SpeedometerArcState();
}

class _SpeedometerArcState extends State<SpeedometerArc>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  bool get _isRunning =>
      widget.phase != SpeedTestPhase.idle &&
      widget.phase != SpeedTestPhase.done;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );
    if (_isRunning) _controller.repeat();
  }

  @override
  void didUpdateWidget(covariant SpeedometerArc oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_isRunning && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!_isRunning && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final dlColor = widget.downloadColor ?? scheme.primary;
    final ulColor = widget.uploadColor ?? scheme.secondary;

    final effectiveDl = widget.value ?? widget.download;
    final effectiveMaxSpeed = widget.maxValue ?? widget.maxSpeed;

    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeOutCubic,
      tween: Tween<double>(begin: 0, end: effectiveDl),
      builder: (context, dlValue, _) {
        return TweenAnimationBuilder<double>(
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeOutCubic,
          tween: Tween<double>(begin: 0, end: widget.upload),
          builder: (context, ulValue, _) {
            final l10n = context.l10n;
            final isRunning =
                widget.phase != SpeedTestPhase.idle &&
                widget.phase != SpeedTestPhase.done;
            final semanticLabel =
                widget.phase == SpeedTestPhase.idle
                    ? l10n.speedTestSemanticsIdle
                    : isRunning
                    ? l10n.speedTestSemanticsRunning(
                      effectiveDl.toStringAsFixed(1),
                    )
                    : l10n.speedTestSemanticsComplete(
                      effectiveDl.toStringAsFixed(1),
                      widget.upload.toStringAsFixed(1),
                    );
            return Semantics(
              label: semanticLabel,
              button: widget.onTap != null,
              child: GestureDetector(
                onTap: widget.onTap,
                child: AspectRatio(
                  aspectRatio: widget.aspectRatio,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // ── Solid Backing Disc (occludes the animated bg) ──
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: scheme.surface,
                            border: Border.all(
                              color: scheme.primary.withValues(alpha: 0.18),
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),

                      // ── Gauge Base ──
                      AnimatedBuilder(
                        animation: _controller,
                        builder: (context, _) {
                          return CustomPaint(
                            size: Size.infinite,
                            painter: _SpeedometerPainter(
                              download: dlValue,
                              upload: ulValue,
                              maxSpeed: effectiveMaxSpeed,
                              animationValue: _controller.value,
                              phase: widget.phase,
                              dlColor: dlColor,
                              ulColor: ulColor,
                              isDark:
                                  Theme.of(context).brightness ==
                                  Brightness.dark,
                              trackBaseColor:
                                  Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? Colors.white
                                      : scheme.onSurface,
                            ),
                          );
                        },
                      ),

                      // ── Needle Pointer ──
                      AnimatedBuilder(
                        animation: _controller,
                        builder: (context, _) {
                          final isUpload =
                              widget.phase == SpeedTestPhase.upload;
                          final centerValue = isUpload ? ulValue : dlValue;
                          final centerColor = isUpload ? ulColor : dlColor;

                          return CustomPaint(
                            size: Size.infinite,
                            painter: _SpeedometerNeedlePainter(
                              value: centerValue,
                              maxSpeed: effectiveMaxSpeed,
                              animationValue: _controller.value,
                              phase: widget.phase,
                              color: centerColor,
                              isDark:
                                  Theme.of(context).brightness ==
                                  Brightness.dark,
                            ),
                          );
                        },
                      ),

                      // ── Metric Content ──
                      _buildMetricContent(dlValue, ulValue, dlColor, ulColor),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildMetricContent(
    double dl,
    double ul,
    Color dlColor,
    Color ulColor,
  ) {
    final isIdle = widget.phase == SpeedTestPhase.idle;
    final isUpload = widget.phase == SpeedTestPhase.upload;
    final isDone = widget.phase == SpeedTestPhase.done;
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final centerValue = isUpload ? ul : dl;
    final centerColor = isUpload ? ulColor : dlColor;
    final centerLabel =
        isUpload ? context.l10n.uploadLabel : context.l10n.downloadLabel;

    if (isIdle) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.speed_rounded,
            size: 48,
            color: dlColor.withValues(alpha: 0.6),
          ),
          const SizedBox(height: 12),
          Text(
            context.l10n.tapToStart,
            style: GoogleFonts.orbitron(
              fontSize: 14,
              fontWeight: FontWeight.w900,
              color: dlColor.withValues(alpha: 0.8),
              letterSpacing: 3,
            ),
          ),
        ],
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        NeonText(
          centerValue.toStringAsFixed(1),
          style: GoogleFonts.orbitron(
            fontSize: 56,
            fontWeight: FontWeight.w900,
            color: isDark ? Colors.white : scheme.onSurface,
          ),
          glowColor: centerColor,
          glowRadius: 6,
        ),
        Text(
          '${widget.unit} $centerLabel',
          style: context.type.label.copyWith(
            fontWeight: FontWeight.bold,
            color: centerColor.withValues(alpha: 0.8),
          ),
        ),
        if (!isDone) ...[
          const SizedBox(height: 20),
          _buildMiniStats(dl, ul, dlColor, ulColor),
          const SizedBox(height: 12),
          Text(
            context.l10n.tapToStop,
            style: context.type.label.copyWith(
              color:
                  isDark
                      ? Colors.white.withValues(alpha: 0.35)
                      : scheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildMiniStats(double dl, double ul, Color dlColor, Color ulColor) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _miniStatItem('DL', dl.toStringAsFixed(1), dlColor),
        Container(
          height: 24,
          width: 1,
          margin: const EdgeInsets.symmetric(horizontal: 16),
          color:
              isDark
                  ? Colors.white.withValues(alpha: 0.1)
                  : scheme.outlineVariant,
        ),
        _miniStatItem('UL', ul.toStringAsFixed(1), ulColor),
      ],
    );
  }

  Widget _miniStatItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          label,
          style: context.type.label.copyWith(
            color: color.withValues(alpha: 0.6),
          ),
        ),
        Text(
          value,
          style: GoogleFonts.shareTechMono(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}

class _SpeedometerPainter extends CustomPainter {
  final double download;
  final double upload;
  final double maxSpeed;
  final double animationValue;
  final SpeedTestPhase phase;
  final Color dlColor;
  final Color ulColor;
  final bool isDark;
  final Color trackBaseColor;

  _SpeedometerPainter({
    required this.download,
    required this.upload,
    required this.maxSpeed,
    required this.animationValue,
    required this.phase,
    required this.dlColor,
    required this.ulColor,
    required this.isDark,
    required this.trackBaseColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;
    const startAngle = math.pi * 0.75;
    const sweepAngle = math.pi * 1.5;

    final dlProgress = (download / maxSpeed).clamp(0.0, 1.0);
    final ulProgress = (upload / maxSpeed).clamp(0.0, 1.0);

    // ── Outer Track Base ──
    final trackPaint =
        Paint()
          ..color = trackBaseColor.withValues(alpha: isDark ? 0.05 : 0.15)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 16
          ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - 15),
      startAngle,
      sweepAngle,
      false,
      trackPaint,
    );

    // ── Progress Arcs ──
    if (dlProgress > 0) {
      _drawProgressArc(
        canvas: canvas,
        center: center,
        radius: radius - 15,
        startAngle: startAngle,
        sweepAngle: sweepAngle * dlProgress,
        color: dlColor,
        isSecondary: false,
      );
    }

    // ── Inner Track (Upload) ──
    final innerTrackPaint =
        Paint()
          ..color = trackBaseColor.withValues(alpha: isDark ? 0.03 : 0.08)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 6
          ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - 45),
      startAngle,
      sweepAngle,
      false,
      innerTrackPaint,
    );

    if (ulProgress > 0) {
      _drawProgressArc(
        canvas: canvas,
        center: center,
        radius: radius - 45,
        startAngle: startAngle,
        sweepAngle: sweepAngle * ulProgress,
        color: ulColor,
        isSecondary: true,
      );
    }

    // ── Liquid Pulses ──
    if (phase != SpeedTestPhase.idle && phase != SpeedTestPhase.done) {
      _drawLiquidPulse(
        canvas,
        center,
        radius,
        animationValue,
        phase == SpeedTestPhase.upload ? ulColor : dlColor,
      );
    }

    // ── Tick Marks & Scale ──
    _drawScale(canvas, center, radius, startAngle, sweepAngle);
  }

  void _drawProgressArc({
    required Canvas canvas,
    required Offset center,
    required double radius,
    required double startAngle,
    required double sweepAngle,
    required Color color,
    required bool isSecondary,
  }) {
    final strokeWidth = isSecondary ? 6.0 : 16.0;

    // 1. Shadow/Glow base
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      Paint()
        ..color = color.withValues(alpha: 0.22)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth + 10
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
    );

    // 2. Main Gradient Arc
    final rect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawArc(
      rect,
      startAngle,
      sweepAngle,
      false,
      Paint()
        ..shader = SweepGradient(
          colors: [color.withValues(alpha: 0.2), color],
          stops: const [0.0, 1.0],
          transform: GradientRotation(startAngle),
        ).createShader(rect)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round,
    );

    // 3. Flare "Comet" Head
    final headAngle = startAngle + sweepAngle;
    final headPos = Offset(
      center.dx + radius * math.cos(headAngle),
      center.dy + radius * math.sin(headAngle),
    );

    // Bright core
    canvas.drawCircle(
      headPos,
      strokeWidth / 2,
      Paint()
        ..color = Colors.white
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2),
    );

    // Outer flare
    canvas.drawCircle(
      headPos,
      strokeWidth * 1.1,
      Paint()
        ..color = color.withValues(alpha: 0.5)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
    );
  }

  void _drawLiquidPulse(
    Canvas canvas,
    Offset center,
    double radius,
    double anim,
    Color color,
  ) {
    for (int i = 0; i < 2; i++) {
      final pAnim = (anim + (i * 0.5)) % 1.0;
      final pPaint =
          Paint()
            ..color = color.withValues(alpha: (1.0 - pAnim) * 0.2)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.0 - (pAnim * 1.5);

      canvas.drawCircle(
        center,
        (radius * 0.4) + (pAnim * radius * 0.8),
        pPaint,
      );
    }
  }

  void _drawScale(
    Canvas canvas,
    Offset center,
    double radius,
    double startAngle,
    double sweepAngle,
  ) {
    final tickPaint = Paint()..strokeCap = StrokeCap.round;

    for (int i = 0; i <= 40; i++) {
      final angle = startAngle + (sweepAngle * (i / 40));
      final isMajor = i % 10 == 0;
      final isMinor = i % 5 == 0;

      final tLen = isMajor ? 12.0 : (isMinor ? 8.0 : 4.0);
      final opacity = isMajor ? 0.4 : (isMinor ? 0.2 : 0.1);

      final p1 = Offset(
        center.dx + (radius - 30) * math.cos(angle),
        center.dy + (radius - 30) * math.sin(angle),
      );
      final p2 = Offset(
        center.dx + (radius - 30 - tLen) * math.cos(angle),
        center.dy + (radius - 30 - tLen) * math.sin(angle),
      );

      canvas.drawLine(
        p1,
        p2,
        tickPaint
          ..color = trackBaseColor.withValues(
            alpha: isDark ? opacity : opacity * 1.5,
          )
          ..strokeWidth = isMajor ? 2 : 1,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _SpeedometerPainter oldDelegate) => true;
}

class _SpeedometerNeedlePainter extends CustomPainter {
  final double value;
  final double maxSpeed;
  final double animationValue;
  final SpeedTestPhase phase;
  final Color color;
  final bool isDark;

  _SpeedometerNeedlePainter({
    required this.value,
    required this.maxSpeed,
    required this.animationValue,
    required this.phase,
    required this.color,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (phase == SpeedTestPhase.idle && value == 0) return;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;
    const startAngle = math.pi * 0.75;
    const sweepAngle = math.pi * 1.5;

    final rawProgress = (value / maxSpeed).clamp(0.0, 1.0);
    // Micro-tremor dynamics during active live transfers
    final tremor =
        (phase == SpeedTestPhase.download || phase == SpeedTestPhase.upload)
            ? math.sin(animationValue * math.pi * 8) * 0.003
            : 0.0;
    final progress = (rawProgress + tremor).clamp(0.0, 1.0);
    final needleAngle = startAngle + (sweepAngle * progress);

    final needleLength = radius - 26;
    final hubRadius = radius * 0.30;

    final cosA = math.cos(needleAngle);
    final sinA = math.sin(needleAngle);
    final normCos = math.cos(needleAngle - math.pi / 2);
    final normSin = math.sin(needleAngle - math.pi / 2);

    final tip = Offset(
      center.dx + needleLength * cosA,
      center.dy + needleLength * sinA,
    );
    final shoulderLeft = Offset(
      center.dx + hubRadius * cosA + 3.8 * normCos,
      center.dy + hubRadius * sinA + 3.8 * normSin,
    );
    final shoulderRight = Offset(
      center.dx + hubRadius * cosA - 3.8 * normCos,
      center.dy + hubRadius * sinA - 3.8 * normSin,
    );
    final tail = Offset(
      center.dx - (hubRadius * 0.18) * cosA,
      center.dy - (hubRadius * 0.18) * sinA,
    );

    // 1. Neon flare ambient glow
    canvas.drawLine(
      Offset(center.dx + hubRadius * cosA, center.dy + hubRadius * sinA),
      tip,
      Paint()
        ..color = color.withValues(alpha: 0.45)
        ..strokeWidth = 6.0
        ..strokeCap = StrokeCap.round
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
    );

    // 2. Tapered needle blade polygon
    final needlePath =
        Path()
          ..moveTo(tail.dx, tail.dy)
          ..lineTo(shoulderLeft.dx, shoulderLeft.dy)
          ..lineTo(tip.dx, tip.dy)
          ..lineTo(shoulderRight.dx, shoulderRight.dy)
          ..close();

    final bladePaint =
        Paint()
          ..shader = LinearGradient(
            colors: [color.withValues(alpha: 0.65), Colors.white],
            begin: Alignment.center,
            end: Alignment(cosA, sinA),
          ).createShader(Rect.fromCircle(center: center, radius: radius))
          ..style = PaintingStyle.fill;
    canvas.drawPath(needlePath, bladePaint);

    // 3. Central luminous spine
    canvas.drawLine(
      Offset(center.dx + hubRadius * cosA, center.dy + hubRadius * sinA),
      tip,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.9)
        ..strokeWidth = 1.2
        ..strokeCap = StrokeCap.round,
    );

    // 4. Tactical flare head / reticle at tip
    canvas.drawCircle(tip, 2.2, Paint()..color = Colors.white);
    canvas.drawCircle(
      tip,
      5.0,
      Paint()
        ..color = color.withValues(alpha: 0.8)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
    );

    // 5. Pivot cap rim
    canvas.drawCircle(
      center,
      hubRadius + 2.0,
      Paint()
        ..color = color.withValues(alpha: 0.15)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0,
    );
  }

  @override
  bool shouldRepaint(covariant _SpeedometerNeedlePainter oldDelegate) =>
      oldDelegate.value != value ||
      oldDelegate.maxSpeed != maxSpeed ||
      oldDelegate.animationValue != animationValue ||
      oldDelegate.phase != phase ||
      oldDelegate.color != color ||
      oldDelegate.isDark != isDark;
}

