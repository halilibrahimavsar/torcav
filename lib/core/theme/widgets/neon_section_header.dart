import 'package:flutter/material.dart';

import '../app_typography.dart';

// ── Section Header ───────────────────────────────────────────────────

/// A section header: optional icon, the label in sentence case, optional
/// leading badge and trailing widget pushed to the end.
///
/// The name predates the calm redesign (2026-11), when the label was forced
/// to uppercase and followed by a glowing rule. [color] now tints the icon
/// only; the label stays in the theme's secondary ink.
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
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        if (icon != null) ...[
          Icon(icon, color: color ?? scheme.onSurfaceVariant, size: 18),
          const SizedBox(width: 8),
        ],
        // The label takes the free space so [trailing] sits at the end; inside
        // it the text is Flexible, not fixed, so a long label (or a longer
        // translation of a short one) ellipsizes instead of pushing the row
        // past the edge, and [leading] stays right after the text.
        Expanded(
          child: Row(
            children: [
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.type.section.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
              if (leading != null) ...[const SizedBox(width: 8), leading!],
            ],
          ),
        ),
        if (trailing != null) ...[const SizedBox(width: 12), trailing!],
      ],
    );
  }
}
