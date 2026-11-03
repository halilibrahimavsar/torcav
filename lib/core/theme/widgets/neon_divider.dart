import 'package:flutter/material.dart';

// ── Divider ──────────────────────────────────────────────────────────

/// A hairline divider. [color] is accepted for source compatibility; the
/// calm theme draws every rule in the same quiet outline tone.
class NeonDivider extends StatelessWidget {
  final Color? color;
  final double height;

  const NeonDivider({super.key, this.color, this.height = 1});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      color: Theme.of(context).colorScheme.outlineVariant,
    );
  }
}
