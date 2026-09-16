import 'package:flutter/material.dart';

// ── Pulsing Dot ──────────────────────────────────────────────────────

/// A small dot that gently pulses; used to indicate live status.
class PulsingDot extends StatefulWidget {
  final Color? color;
  final double size;

  const PulsingDot({super.key, this.color, this.size = 10});

  @override
  State<PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<PulsingDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;
    final effectiveColor = widget.color ?? theme.colorScheme.tertiary;

    // Static dot when reduced motion is preferred
    if (MediaQuery.of(context).disableAnimations) {
      return Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          color: effectiveColor,
          shape: BoxShape.circle,
        ),
      );
    }

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final opacity =
            isLight
                ? 0.6 + (_controller.value * 0.4)
                : 0.4 + (_controller.value * 0.6);
        final glowRadius =
            (isLight ? 2.0 : 4.0) + (_controller.value * (isLight ? 4.0 : 8.0));
        return Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            color: effectiveColor.withValues(alpha: opacity),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: effectiveColor.withValues(
                  alpha: opacity * (isLight ? 0.3 : 0.5),
                ),
                blurRadius: glowRadius,
                spreadRadius: isLight ? 0.5 : 1,
              ),
            ],
          ),
        );
      },
    );
  }
}
