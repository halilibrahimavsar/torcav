import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torcav/core/theme/app_typography.dart';

import 'neon_card.dart';

// ── Bento Stat Tile ──────────────────────────────────────────────────

/// A small square tile for the Bento grid displaying a label, value, and icon with neon styling.
class BentoStatTile extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color? color;
  final String? subValue;

  const BentoStatTile({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.color,
    this.subValue,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;
    final effectiveColor = color ?? theme.colorScheme.primary;
    return NeonCard(
      glowColor: effectiveColor,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(
                  icon,
                  color: effectiveColor.withValues(alpha: 0.7),
                  size: 18,
                ),
                if (subValue != null)
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Text(
                      subValue!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.type.caption.copyWith(
                        color: effectiveColor.withValues(alpha: 0.5),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 2),
            Text(
              value,
              maxLines: 1,
              style: GoogleFonts.orbitron(
                color: effectiveColor,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              label.toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.type.caption.copyWith(
                color:
                    isLight
                        ? theme.colorScheme.onSurfaceVariant
                        : Colors.white70,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
