import 'package:flutter/material.dart';

// ── Surface Container ───────────────────────────────────────────────

/// A card surface: solid fill, hairline border, rounded corners.
///
/// The name predates the calm redesign (2026-11), when this was frosted glass
/// with a tinted glow. [blurSigma] is accepted for source compatibility and
/// ignored; [borderColor] no longer tints the edge — every card shares the
/// same quiet hairline so emphasis comes from content, not from the frame.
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
    this.borderRadius = const BorderRadius.all(Radius.circular(20)),
    this.borderColor,
    this.borderWidth = 1,
    this.blurSigma = 0,
    this.backgroundColor,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: width,
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor ?? scheme.surface,
        borderRadius: borderRadius,
        border: Border.all(color: scheme.outlineVariant, width: borderWidth),
      ),
      child: Material(type: MaterialType.transparency, child: child),
    );
  }
}
