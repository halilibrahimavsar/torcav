import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'neon_divider.dart';

// ── Neon Section Header ──────────────────────────────────────────────

/// Section header used across pages with neon styling.
class NeonSectionHeader extends StatelessWidget {
  final String label;
  final IconData? icon;
  final Color? color;
  final Widget? leading;
  final Widget? trailing;

  const NeonSectionHeader({
    super.key,
    required this.label,
    this.icon,
    this.color,
    this.leading,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? Theme.of(context).colorScheme.primary;
    return Row(
      children: [
        if (icon != null) ...[
          Icon(icon, color: effectiveColor, size: 16),
          const SizedBox(width: 8),
        ],
        // Flexible, not fixed: the divider beside it can shrink to nothing,
        // but an unbounded label cannot — so a long header (or a longer
        // translation of a short one) pushed the whole row past the edge.
        Flexible(
          child: Text(
            label.toUpperCase(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.orbitron(
              color: effectiveColor.withValues(alpha: 0.7),
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
        ),
        if (leading != null) ...[const SizedBox(width: 8), leading!],
        const SizedBox(width: 12),
        Expanded(child: NeonDivider(color: effectiveColor)),
        if (trailing != null) ...[const SizedBox(width: 12), trailing!],
      ],
    );
  }
}
