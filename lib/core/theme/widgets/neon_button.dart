import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ── Primary Button ───────────────────────────────────────────────────

/// A filled primary button with an optional leading icon.
///
/// The name predates the calm redesign (2026-11), when this was an outlined
/// glowing uppercase button. The label is now shown as written.
class NeonButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String label;
  final IconData? icon;
  final Color? color;
  final double height;

  const NeonButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.icon,
    this.color,
    this.height = 52,
  });

  /// Whichever of white or near-black reads better on [fill] — measured, not
  /// guessed from a brightness estimate.
  static Color foregroundOn(Color fill) {
    const light = Color(0xFFFFFFFF);
    const dark = Color(0xFF0E1116);
    double ratio(Color a, Color b) {
      final la = a.computeLuminance();
      final lb = b.computeLuminance();
      final hi = la > lb ? la : lb;
      final lo = la > lb ? lb : la;
      return (hi + 0.05) / (lo + 0.05);
    }

    return ratio(light, fill) >= ratio(dark, fill) ? light : dark;
  }

  @override
  Widget build(BuildContext context) {
    final fill = color ?? Theme.of(context).colorScheme.primary;
    final fg = foregroundOn(fill);

    return Material(
      color: fill,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          height: height,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  Icon(icon, color: fg, size: 20),
                  const SizedBox(width: 10),
                ],
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.schibstedGrotesk(
                      color: fg,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
