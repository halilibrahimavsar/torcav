import 'package:flutter/material.dart';

// ── Glow Box (retired) ───────────────────────────────────────────────

/// Pass-through wrapper.
///
/// Before the calm redesign (2026-11) this pulsed a coloured glow around its
/// child forever. Motion now has to mean something, so it renders [child]
/// as-is; the other parameters are accepted for source compatibility and
/// ignored.
class NeonGlowBox extends StatelessWidget {
  final Widget child;
  final Color? glowColor;
  final double minOpacity;
  final double maxOpacity;
  final Duration duration;

  const NeonGlowBox({
    super.key,
    required this.child,
    this.glowColor,
    this.minOpacity = 0.06,
    this.maxOpacity = 0.2,
    this.duration = const Duration(milliseconds: 2000),
  });

  @override
  Widget build(BuildContext context) => child;
}
