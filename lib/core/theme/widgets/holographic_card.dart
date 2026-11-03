import 'package:flutter/material.dart';

// ── Card (formerly holographic) ──────────────────────────────────────

/// A plain card surface.
///
/// Before the calm redesign (2026-11) this drew CRT scanlines and a tinted
/// glow. [color] is accepted for source compatibility and ignored.
class HolographicCard extends StatelessWidget {
  final Widget child;
  final Color? color;

  const HolographicCard({super.key, required this.child, this.color});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: scheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }
}

/// Horizontal scanline texture. No longer used by [HolographicCard]; kept
/// for the one painter that still layers it.
class ScanlinePainter extends CustomPainter {
  final Color color;
  const ScanlinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = color
          ..strokeWidth = 1;

    for (double y = 0; y < size.height; y += 4) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
