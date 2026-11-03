import 'package:flutter/material.dart';

// ── Card ─────────────────────────────────────────────────────────────

/// A tappable-or-static card surface.
///
/// The name predates the calm redesign (2026-11). [glowColor] now only tints
/// the ink ripple, and [glowIntensity] is accepted for source compatibility
/// and ignored — the card itself is a solid surface with a hairline border.
class NeonCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final Color? glowColor;
  final double glowIntensity;
  final double borderRadius;
  final VoidCallback? onTap;

  const NeonCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.glowColor,
    this.glowIntensity = 0.15,
    this.borderRadius = 20,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final radius = BorderRadius.circular(borderRadius);
    final card = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: radius,
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Material(type: MaterialType.transparency, child: child),
    );

    if (onTap != null) {
      final ripple = glowColor ?? scheme.primary;
      return Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          splashColor: ripple.withValues(alpha: 0.08),
          highlightColor: ripple.withValues(alpha: 0.04),
          child: card,
        ),
      );
    }

    return card;
  }
}
