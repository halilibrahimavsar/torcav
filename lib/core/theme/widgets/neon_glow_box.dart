import 'package:flutter/material.dart';

// ── Neon Glow Box ────────────────────────────────────────────────────

/// Wraps any child with a subtle pulsating neon glow.
class NeonGlowBox extends StatefulWidget {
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
  State<NeonGlowBox> createState() => _NeonGlowBoxState();
}

class _NeonGlowBoxState extends State<NeonGlowBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _animation = Tween<double>(
      begin: widget.minOpacity,
      end: widget.maxOpacity,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final effectiveGlowColor =
        widget.glowColor ?? Theme.of(context).colorScheme.primary;

    // Static glow when reduced motion is preferred
    if (MediaQuery.of(context).disableAnimations) {
      return Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: effectiveGlowColor.withValues(alpha: widget.minOpacity),
              blurRadius: 30,
              spreadRadius: 4,
            ),
          ],
        ),
        child: widget.child,
      );
    }

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: effectiveGlowColor.withValues(alpha: _animation.value),
                blurRadius: 30,
                spreadRadius: 4,
              ),
            ],
          ),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}
