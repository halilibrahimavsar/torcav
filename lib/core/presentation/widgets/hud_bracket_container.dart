import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:torcav/core/theme/app_theme.dart';

/// A cyberpunk tactical HUD container that frames any child widget with
/// L-shaped corner brackets, optional connecting borders, scanlines, and glow.
///
/// Complies with Torcav's tactical HUD design language:
/// - In dark mode: defaults to [AppColors.neonCyan].
/// - In light mode: defaults to [AppColors.inkCyan] to ensure WCAG AA (>= 4.5:1)
///   contrast compliance against light surfaces.
/// - Automatically clamps bracket arm lengths to guarantee zero graphical
///   overflow even in ultra-compact viewports.
class HudBracketContainer extends StatelessWidget {
  /// Creates a tactical HUD bracket container framing [child].
  const HudBracketContainer({
    required this.child,
    this.bracketColor,
    this.bracketSize = 12.0,
    this.borderWidth = 1.0,
    this.bracketStrokeWidth = 2.0,
    this.padding,
    this.showBorder = true,
    this.showGlow = false,
    this.showScanlines = false,
    this.showCornerDots = false,
    this.backgroundColor,
    this.cornerOffset = 0.0,
    super.key,
  });

  /// The inner widget wrapped by the HUD bracket frame.
  final Widget child;

  /// The color used for the corner brackets, borders, and glow accents.
  ///
  /// If null, resolves dynamically to [AppColors.neonCyan] in dark mode or
  /// [AppColors.inkCyan] in light mode for WCAG AA contrast compliance.
  final Color? bracketColor;

  /// The length of each L-bracket arm along the horizontal and vertical edges.
  /// Defaults to 12.0.
  final double bracketSize;

  /// The stroke width of the perimeter connecting border.
  /// Defaults to 1.0.
  final double borderWidth;

  /// The stroke width of the L-shaped corner brackets.
  /// Defaults to 2.0.
  final double bracketStrokeWidth;

  /// Internal padding between the bracket frame and the [child].
  ///
  /// If null, defaults to `EdgeInsets.all(AppSpacing.md)` (16.0).
  final EdgeInsetsGeometry? padding;

  /// Whether to draw subtle perimeter border lines between brackets.
  /// Defaults to true.
  final bool showBorder;

  /// Whether to render a neon glow filter around the brackets and borders.
  /// Defaults to false.
  final bool showGlow;

  /// Whether to draw subtle horizontal CRT scanlines across the background.
  /// Defaults to false.
  final bool showScanlines;

  /// Whether to draw tactical micro-dots at the interior of each corner bracket.
  /// Defaults to false.
  final bool showCornerDots;

  /// Optional background fill color inside the frame.
  final Color? backgroundColor;

  /// Inset offset of the corner brackets from the outer edge of the container.
  /// Defaults to 0.0.
  final double cornerOffset;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final effectiveBracketColor =
        bracketColor ?? (isDark ? AppColors.neonCyan : AppColors.inkCyan);
    final effectivePadding = padding ?? const EdgeInsets.all(AppSpacing.md);

    return CustomPaint(
      painter: HudBracketPainter(
        bracketColor: effectiveBracketColor,
        bracketSize: bracketSize,
        borderWidth: borderWidth,
        bracketStrokeWidth: bracketStrokeWidth,
        showBorder: showBorder,
        showGlow: showGlow,
        showScanlines: showScanlines,
        showCornerDots: showCornerDots,
        backgroundColor: backgroundColor,
        cornerOffset: cornerOffset,
        isDark: isDark,
      ),
      child: Padding(padding: effectivePadding, child: child),
    );
  }
}

/// A high-performance [CustomPainter] that renders tactical HUD corner brackets,
/// perimeter borders, and optional CRT scanlines.
class HudBracketPainter extends CustomPainter {
  /// Creates a [HudBracketPainter] configured with the given visual parameters.
  const HudBracketPainter({
    required this.bracketColor,
    required this.bracketSize,
    required this.borderWidth,
    required this.bracketStrokeWidth,
    required this.showBorder,
    required this.showGlow,
    required this.showScanlines,
    required this.showCornerDots,
    required this.backgroundColor,
    required this.cornerOffset,
    required this.isDark,
  });

  /// Resolved color for the corner brackets and accents.
  final Color bracketColor;

  /// Configured arm length of each bracket.
  final double bracketSize;

  /// Perimeter connecting border stroke width.
  final double borderWidth;

  /// Corner bracket stroke width.
  final double bracketStrokeWidth;

  /// Whether connecting perimeter borders are enabled.
  final bool showBorder;

  /// Whether neon glow filtering is enabled.
  final bool showGlow;

  /// Whether CRT scanline textures are rendered.
  final bool showScanlines;

  /// Whether interior corner dots are rendered.
  final bool showCornerDots;

  /// Optional background fill color.
  final Color? backgroundColor;

  /// Margin offset from the canvas bounds.
  final double cornerOffset;

  /// Whether dark theme is currently active.
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0.0 || size.height <= 0.0) return;

    // 1. Draw Background Fill (if present)
    if (backgroundColor != null && backgroundColor != Colors.transparent) {
      final bgPaint =
          Paint()
            ..style = PaintingStyle.fill
            ..color = backgroundColor!;
      canvas.drawRect(Offset.zero & size, bgPaint);
    }

    final halfStroke = bracketStrokeWidth / 2.0;
    final left = cornerOffset + halfStroke;
    final top = cornerOffset + halfStroke;
    final right = size.width - cornerOffset - halfStroke;
    final bottom = size.height - cornerOffset - halfStroke;

    if (right <= left || bottom <= top) return;

    // 2. Draw CRT Scanline Textures (behind content and borders)
    if (showScanlines) {
      final scanlinePath = Path();
      for (var y = top + 2.0; y < bottom; y += 4.0) {
        scanlinePath.moveTo(left, y);
        scanlinePath.lineTo(right, y);
      }
      final scanlinePaint =
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.0
            ..color = bracketColor.withValues(alpha: isDark ? 0.04 : 0.025);
      canvas.drawPath(scanlinePath, scanlinePaint);
    }

    // 3. Draw Connecting Perimeter Border
    if (showBorder) {
      final borderRect = Rect.fromLTRB(left, top, right, bottom);
      if (showGlow) {
        final borderGlowPaint =
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = borderWidth + 1.0
              ..color = bracketColor.withValues(alpha: isDark ? 0.10 : 0.06)
              ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.0);
        canvas.drawRect(borderRect, borderGlowPaint);
      }

      final borderPaint =
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = borderWidth
            ..color = bracketColor.withValues(alpha: isDark ? 0.18 : 0.25);
      canvas.drawRect(borderRect, borderPaint);
    }

    // Clamp bracket arm length to avoid overlapping in compact viewports
    final maxArmLength = math.min((right - left) / 2.0, (bottom - top) / 2.0);
    final arm = math.max(0.0, math.min(bracketSize, maxArmLength));
    if (arm <= 0.0) return;

    // 4. Construct Unified Corner Path (all 4 corners in 1 path)
    final cornerPath =
        Path()
          // Top-Left (TL)
          ..moveTo(left, top + arm)
          ..lineTo(left, top)
          ..lineTo(left + arm, top)
          // Top-Right (TR)
          ..moveTo(right - arm, top)
          ..lineTo(right, top)
          ..lineTo(right, top + arm)
          // Bottom-Right (BR)
          ..moveTo(right, bottom - arm)
          ..lineTo(right, bottom)
          ..lineTo(right - arm, bottom)
          // Bottom-Left (BL)
          ..moveTo(left + arm, bottom)
          ..lineTo(left, bottom)
          ..lineTo(left, bottom - arm);

    // 5. Pass 1: Hardware-Accelerated Neon Glow
    if (showGlow) {
      final glowPaint =
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = bracketStrokeWidth + 2.0
            ..strokeCap = StrokeCap.square
            ..strokeJoin = StrokeJoin.miter
            ..color = bracketColor.withValues(alpha: isDark ? 0.35 : 0.20)
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3.0);
      canvas.drawPath(cornerPath, glowPaint);
    }

    // 6. Pass 2: Crisp Core Bracket Stroke
    final bracketPaint =
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = bracketStrokeWidth
          ..strokeCap = StrokeCap.square
          ..strokeJoin = StrokeJoin.miter
          ..color = bracketColor;
    canvas.drawPath(cornerPath, bracketPaint);

    // 7. Draw Tactical Corner Dots (optional accent)
    if (showCornerDots && arm >= 8.0) {
      final dotPaint =
          Paint()
            ..style = PaintingStyle.fill
            ..color = bracketColor.withValues(alpha: isDark ? 0.8 : 0.9);
      const dotSize = 2.0;
      canvas.drawRect(
        Rect.fromLTWH(left + 2.5, top + 2.5, dotSize, dotSize),
        dotPaint,
      );
      canvas.drawRect(
        Rect.fromLTWH(right - 2.5 - dotSize, top + 2.5, dotSize, dotSize),
        dotPaint,
      );
      canvas.drawRect(
        Rect.fromLTWH(left + 2.5, bottom - 2.5 - dotSize, dotSize, dotSize),
        dotPaint,
      );
      canvas.drawRect(
        Rect.fromLTWH(
          right - 2.5 - dotSize,
          bottom - 2.5 - dotSize,
          dotSize,
          dotSize,
        ),
        dotPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant HudBracketPainter oldDelegate) {
    return oldDelegate.bracketColor != bracketColor ||
        oldDelegate.bracketSize != bracketSize ||
        oldDelegate.borderWidth != borderWidth ||
        oldDelegate.bracketStrokeWidth != bracketStrokeWidth ||
        oldDelegate.showBorder != showBorder ||
        oldDelegate.showGlow != showGlow ||
        oldDelegate.showScanlines != showScanlines ||
        oldDelegate.showCornerDots != showCornerDots ||
        oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.cornerOffset != cornerOffset ||
        oldDelegate.isDark != isDark;
  }
}
