import 'package:flutter/material.dart';
import '../app_theme.dart';

// ── Neon Card ────────────────────────────────────────────────────────

/// A card with a subtle neon border glow and dark glassmorphic surface.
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
    this.borderRadius = 16,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final effectiveGlowColor =
        glowColor ?? Theme.of(context).colorScheme.primary;
    final card = Container(
      padding: padding,
      decoration: BoxDecoration(
        color:
            isDark
                ? AppColors.darkSurface.withValues(alpha: 0.8)
                : Theme.of(context).colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: effectiveGlowColor.withValues(alpha: 0.2)),
        boxShadow:
            isDark
                ? AppColors.glowTiers[GlowTier.low]!(effectiveGlowColor)
                : [
                  BoxShadow(
                    color: effectiveGlowColor.withValues(alpha: 0.12),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
      ),
      child: Material(type: MaterialType.transparency, child: child),
    );

    if (onTap != null) {
      return Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(borderRadius),
          splashColor: effectiveGlowColor.withValues(alpha: 0.1),
          highlightColor: effectiveGlowColor.withValues(alpha: 0.05),
          child: card,
        ),
      );
    }

    return card;
  }
}
