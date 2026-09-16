import 'package:flutter/material.dart';

// ── Neon Divider ─────────────────────────────────────────────────────

/// A horizontal divider with neon gradient glow.
class NeonDivider extends StatelessWidget {
  final Color? color;
  final double height;

  const NeonDivider({super.key, this.color, this.height = 1});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final effectiveColor = color ?? Theme.of(context).colorScheme.primary;
    return Container(
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            effectiveColor.withValues(alpha: 0.5),
            effectiveColor.withValues(alpha: 0.8),
            effectiveColor.withValues(alpha: 0.5),
            Colors.transparent,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: effectiveColor.withValues(alpha: isDark ? 0.3 : 0.15),
            blurRadius: isDark ? 8 : 4,
          ),
        ],
      ),
    );
  }
}
