import 'package:flutter/material.dart';

import '../app_typography.dart';

// ── Neon Text ────────────────────────────────────────────────────────

/// Title text.
///
/// The name predates the calm redesign (2026-11), when this painted a glow
/// behind the text. It now renders plain text in the given style; [glowColor]
/// and [glowRadius] are accepted for source compatibility and ignored.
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
    final effectiveStyle =
        style ??
        context.type.title.copyWith(
          color: Theme.of(context).colorScheme.onSurface,
        );
    return Text(
      text,
      overflow: overflow,
      maxLines: maxLines,
      style: effectiveStyle,
    );
  }
}
