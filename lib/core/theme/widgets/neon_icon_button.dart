import 'package:flutter/material.dart';

// ── Neon Icon Button ─────────────────────────────────────────────────

/// An icon with neon glow that intensifies on tap.
class NeonIconButton extends StatelessWidget {
  final IconData icon;
  final Color? color;
  final double size;
  final VoidCallback? onTap;
  final String? tooltip;

  const NeonIconButton({
    super.key,
    required this.icon,
    this.color,
    this.size = 24,
    this.onTap,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveColor =
        color ?? Theme.of(context).colorScheme.onSurfaceVariant;
    final button = IconButton(
      onPressed: onTap,
      icon: Icon(icon, color: effectiveColor, size: size),
      splashColor: effectiveColor.withValues(alpha: 0.2),
      highlightColor: effectiveColor.withValues(alpha: 0.1),
    );

    if (tooltip != null) {
      return Tooltip(message: tooltip!, child: button);
    }

    return button;
  }
}
