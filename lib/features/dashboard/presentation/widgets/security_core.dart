import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:torcav/core/theme/app_typography.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/backgrounds/ambient_animation.dart';
import '../../../../core/theme/neon_widgets.dart';

/// A dynamic, animated "Security Core" that represents the real-time
/// security state with rotation, pulse, and glow effects.
class SecurityCore extends StatefulWidget {
  final Color? statusColor;
  final String label;
  final String subLabel;
  final bool isLoading;
  final double size;
  final Widget? child;

  const SecurityCore({
    super.key,
    // Null means "use the theme's primary" — a fixed neon default was
    // unreadable on the light theme for any caller that did not pass one.
    this.statusColor,
    this.label = '',
    this.subLabel = '',
    this.isLoading = false,
    this.size = 280.0,
    this.child,
  });

  @override
  State<SecurityCore> createState() => _SecurityCoreState();
}

class _SecurityCoreState extends State<SecurityCore>
    with TickerProviderStateMixin {
  late final AnimationController _rotationController;
  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    );

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncAnimations();
  }

  @override
  void didUpdateWidget(covariant SecurityCore oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncAnimations();
  }

  void _syncAnimations() {
    final muted = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (muted) {
      if (_rotationController.isAnimating) {
        _rotationController.stop();
      }
      if (_pulseController.isAnimating) {
        _pulseController.stop();
      }
    } else {
      if (!_rotationController.isAnimating) {
        _rotationController.repeat();
      }
      if (!_pulseController.isAnimating) {
        _pulseController.repeat(reverse: true);
      }
    }
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final status = widget.statusColor ?? Theme.of(context).colorScheme.primary;
    final scale = widget.size / 280.0;
    final outerGlowBase = 220.0 * scale;
    final outerGlowPulse = 20.0 * scale;
    final canvasSize = Size(260.0 * scale, 260.0 * scale);
    final innerCoreSize = 160.0 * scale;

    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outer Glow
          AnimatedBuilder(
            animation: _pulseController,
            builder:
                (context, _) => Container(
                  width:
                      outerGlowBase + (_pulseController.value * outerGlowPulse),
                  height:
                      outerGlowBase + (_pulseController.value * outerGlowPulse),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: status.withValues(
                          alpha: 0.1 * (1 - _pulseController.value),
                        ),
                        blurRadius: 40 * scale,
                        spreadRadius: 10 * scale,
                      ),
                    ],
                  ),
                ),
          ),

          // Custom Painted Rings
          AnimatedBuilder(
            animation: Listenable.merge([
              _rotationController,
              _pulseController,
            ]),
            builder:
                (context, _) => RepaintBoundary(
                  child: CustomPaint(
                    size: canvasSize,
                    painter: _CorePainter(
                      rotation: _rotationController.value,
                      pulse: _pulseController.value,
                      color: status,
                    ),
                  ),
                ),
          ),

          // Inner Glassy Core
          GlassmorphicContainer(
            borderRadius: BorderRadius.circular(innerCoreSize / 2),
            padding: EdgeInsets.zero,
            blurSigma: math.max(4.0, 15 * scale),
            borderColor: status.withValues(alpha: 0.3),
            backgroundColor: Theme.of(
              context,
            ).colorScheme.surfaceContainerHigh.withValues(alpha: 0.4),
            child: Container(
              width: innerCoreSize,
              height: innerCoreSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [status.withValues(alpha: 0.15), Colors.transparent],
                ),
              ),
              child:
                  widget.child ??
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (widget.isLoading)
                        SizedBox(
                          width: 24 * scale,
                          height: 24 * scale,
                          child: CircularProgressIndicator(
                            strokeWidth: math.max(1.0, 2 * scale),
                            valueColor: AlwaysStoppedAnimation(status),
                          ),
                        )
                      else
                        PulsingDot(color: status),
                      SizedBox(height: 12 * scale),
                      Text(
                        widget.label.toUpperCase(),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.type.label.copyWith(
                          color: status,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4 * scale),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20 * scale),
                        child: Text(
                          widget.subLabel,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.orbitron(
                            color: Theme.of(context).colorScheme.onSurface,
                            fontSize: math.max(12.0, 16 * scale),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CorePainter extends CustomPainter {
  final double rotation;
  final double pulse;
  final Color color;

  _CorePainter({
    required this.rotation,
    required this.pulse,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint =
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round;

    final scale = size.width / 260.0;

    // ── Outer Dashed Ring ──────────────────────────────────────────────
    paint.strokeWidth = math.max(1.0, 1.5 * scale);
    paint.color = color.withValues(alpha: 0.2 + (pulse * 0.1));
    final outerRadius = size.width * 0.46;

    _drawDashedArc(
      canvas,
      center,
      outerRadius,
      0 + (rotation * 2 * math.pi),
      0.8 * math.pi,
      paint,
      12,
    );
    _drawDashedArc(
      canvas,
      center,
      outerRadius,
      math.pi + (rotation * 2 * math.pi),
      0.8 * math.pi,
      paint,
      12,
    );

    // ── Middle Solid Accent Ring ───────────────────────────────────────
    paint.strokeWidth = math.max(1.0, 3.0 * scale);
    paint.color = color.withValues(alpha: 0.4);
    final midRadius = size.width * 0.38;

    // Rotating accent arcs
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: midRadius),
      -math.pi / 2 - (rotation * 4 * math.pi),
      math.pi / 3,
      false,
      paint,
    );
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: midRadius),
      math.pi / 2 - (rotation * 4 * math.pi),
      math.pi / 3,
      false,
      paint,
    );

    // ── Inner Scanner Line ─────────────────────────────────────────────
    paint.strokeWidth = math.max(0.75, 1.0 * scale);
    paint.color = color.withValues(alpha: 0.6);
    final innerRadius = size.width * 0.32;

    final scannerX = center.dx + math.cos(rotation * 8 * math.pi) * innerRadius;
    final scannerY = center.dy + math.sin(rotation * 8 * math.pi) * innerRadius;

    canvas.drawLine(
      center,
      Offset(scannerX, scannerY),
      paint..color = color.withValues(alpha: 0.3),
    );
    canvas.drawCircle(
      Offset(scannerX, scannerY),
      math.max(1.5, 3.0 * scale),
      paint
        ..style = PaintingStyle.fill
        ..color = color,
    );
  }

  void _drawDashedArc(
    Canvas canvas,
    Offset center,
    double radius,
    double startAngle,
    double sweepAngle,
    Paint paint,
    int dashCount,
  ) {
    final dashSweep = sweepAngle / (dashCount * 2 - 1);
    for (int i = 0; i < dashCount; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle + (i * 2 * dashSweep),
        dashSweep,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _CorePainter oldDelegate) {
    return oldDelegate.color != color ||
        ambientProgressAdvanced(
          oldDelegate.rotation,
          rotation,
          const Duration(seconds: 10),
        ) ||
        ambientProgressAdvanced(
          oldDelegate.pulse,
          pulse,
          const Duration(milliseconds: 2000),
        );
  }
}
