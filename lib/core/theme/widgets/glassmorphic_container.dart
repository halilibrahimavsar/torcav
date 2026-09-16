import 'dart:ui';
import 'package:flutter/material.dart';

// ── Glassmorphic Container ──────────────────────────────────────────

/// A frosted-glass container with optional neon border glow.
///
/// Optimizes render performance by bypassing [BackdropFilter] if [blurSigma] <= 0.
class GlassmorphicContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final BorderRadius borderRadius;
  final Color? borderColor;
  final double borderWidth;
  final double blurSigma;
  final Color? backgroundColor;
  final double? width;
  final double? height;

  const GlassmorphicContainer({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.borderRadius = const BorderRadius.all(Radius.circular(16)),
    this.borderColor,
    this.borderWidth = 1,
    this.blurSigma = 12,
    this.backgroundColor,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final effectiveBorder =
        borderColor ?? Theme.of(context).colorScheme.primary;
    final theme = Theme.of(context);
    final effectiveBg =
        backgroundColor ??
        (isDark
            ? theme.colorScheme.surfaceContainerLow.withValues(alpha: 0.15)
            : theme.colorScheme.surfaceContainerHigh.withValues(alpha: 0.35));

    final content = Container(
      width: width,
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        color: effectiveBg,
        borderRadius: borderRadius,
        border: Border.all(
          color: effectiveBorder.withValues(alpha: isDark ? 0.2 : 0.35),
          width: borderWidth,
        ),
        boxShadow: [
          BoxShadow(
            color: effectiveBorder.withValues(alpha: isDark ? 0.05 : 0.08),
            blurRadius: 20,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Material(type: MaterialType.transparency, child: child),
    );

    if (blurSigma <= 0) {
      return ClipRRect(borderRadius: borderRadius, child: content);
    }

    return ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: content,
      ),
    );
  }
}
