import 'package:flutter/material.dart';

import '../app_typography.dart';

// ── Chip ─────────────────────────────────────────────────────────────

/// A small pill-shaped label on a soft tint of its colour.
class NeonChip extends StatelessWidget {
  final String label;
  final IconData? icon;
  final Color? color;
  final TextStyle? textStyle;

  const NeonChip({
    super.key,
    required this.label,
    this.icon,
    this.color,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? Theme.of(context).colorScheme.primary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: effectiveColor.withValues(alpha: 0.12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: effectiveColor),
            const SizedBox(width: 6),
          ],
          Flexible(
            child: Text(
              label,
              style:
                  textStyle ??
                  context.type.caption.copyWith(
                    color: effectiveColor,
                    fontWeight: FontWeight.w600,
                  ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }
}
