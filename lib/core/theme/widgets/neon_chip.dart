import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ── Neon Chip ────────────────────────────────────────────────────────

/// A small pill-shaped label with neon border.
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
        borderRadius: BorderRadius.circular(20),
        color: effectiveColor.withValues(alpha: 0.1),
        border: Border.all(color: effectiveColor.withValues(alpha: 0.35)),
        boxShadow: [
          BoxShadow(
            color: effectiveColor.withValues(alpha: 0.08),
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: effectiveColor.withValues(alpha: 0.8)),
            const SizedBox(width: 6),
          ],
          Flexible(
            child: Text(
              label,
              style:
                  textStyle ??
                  GoogleFonts.outfit(
                    color: effectiveColor.withValues(alpha: 0.9),
                    fontSize: 12,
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
