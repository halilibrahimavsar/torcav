import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ── Neon Text ────────────────────────────────────────────────────────

/// Text with a subtle neon glow shadow behind it.
class NeonText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final Color? glowColor;
  final double glowRadius;
  final TextOverflow? overflow;
  final int? maxLines;

  const NeonText(
    this.text, {
    super.key,
    this.style,
    this.glowColor,
    this.glowRadius = 12,
    this.overflow,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final effectiveStyle =
        style ??
        GoogleFonts.orbitron(
          color: isDark ? scheme.primary : scheme.onSurface,
          fontSize: 18,
        );
    final effectiveGlow =
        glowColor ??
        (isDark ? scheme.primary : scheme.primary.withValues(alpha: 0.3));

    return Text(
      text,
      overflow: overflow,
      maxLines: maxLines,
      style: effectiveStyle.copyWith(
        shadows:
            isDark
                ? [
                  Shadow(
                    color: effectiveGlow.withValues(alpha: 0.8),
                    blurRadius: 2,
                  ),
                  Shadow(
                    color: effectiveGlow.withValues(alpha: 0.4),
                    blurRadius: 10,
                  ),
                  Shadow(
                    color: effectiveGlow.withValues(alpha: 0.2),
                    blurRadius: 24,
                  ),
                ]
                : [
                  Shadow(
                    color: effectiveGlow.withValues(alpha: 0.35),
                    blurRadius: 1,
                  ),
                  Shadow(
                    color: effectiveGlow.withValues(alpha: 0.1),
                    blurRadius: 2,
                  ),
                ],
      ),
    );
  }
}
