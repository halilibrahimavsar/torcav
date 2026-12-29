import 'package:flutter/material.dart';

/// Keeps Android's three navigation buttons readable over scrolling content.
///
/// Android paints its own scrim there, but in the *phone's* theme: with the
/// app set to light on a dark phone (or the phone switching at sunset) that
/// left dark buttons on a dark strip. The app draws the strip instead, in
/// the theme it is actually showing. The thin gesture bar needs none.
class SystemButtonsGround extends StatelessWidget {
  const SystemButtonsGround({super.key, required this.child});

  final Widget child;

  /// Three-button bars are 48 dp tall, the gesture bar at most 24-32.
  static const _buttonsFrom = 40.0;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.viewPaddingOf(context).bottom;
    return Stack(
      fit: StackFit.passthrough,
      children: [
        child,
        if (height >= _buttonsFrom)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: height,
            child: IgnorePointer(
              child: ColoredBox(
                color: Theme.of(
                  context,
                ).colorScheme.surface.withValues(alpha: 0.92),
              ),
            ),
          ),
      ],
    );
  }
}
