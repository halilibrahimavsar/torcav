import 'package:flutter/material.dart';

/// Runs a looping ambient animation only while it should actually run.
///
/// The animated backgrounds sit behind every screen and loop forever — the
/// default one on a 28-second cycle. Each of them called `..repeat()` in
/// `initState` and never asked whether the user wanted motion at all: the
/// shared widgets in `neon_widgets.dart` honour
/// `MediaQuery.disableAnimations`, but none of the nine backgrounds did, so
/// someone who had turned animations off at the OS level still got a
/// perpetually moving ground.
///
/// A `State` mixes this in, exposes its controller, and stops calling
/// `repeat()` itself. Frames stop on their own when the app is not visible,
/// so this only has to answer the accessibility question.
mixin AmbientAnimation<T extends StatefulWidget> on State<T> {
  /// The controller driving the ambient loop.
  AnimationController get ambientController;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncWithMotionPreference();
  }

  void _syncWithMotionPreference() {
    final muted = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (muted) {
      if (ambientController.isAnimating) {
        // Stop where it stands rather than resetting: the frame already on
        // screen is a valid composition, and snapping it to zero would be a
        // visible jump — motion, from a setting that asked for none.
        ambientController.stop();
      }
    } else if (!ambientController.isAnimating) {
      ambientController.repeat();
    }
  }
}

/// How often an ambient background is actually redrawn, per second.
///
/// The loops run 10 to 60 seconds. Repainting them at the display's rate
/// spends 60 frames a second on a movement that takes half a minute — the
/// default background redraws 60 objects that often, behind every screen, for
/// as long as the app is open. At this rate the motion is indistinguishable
/// and five sixths of the painting never happens.
const kAmbientFramesPerSecond = 10;

/// Whether an ambient painter has moved far enough to be worth redrawing.
///
/// Call from `shouldRepaint`, passing the loop's own duration: a 28-second
/// loop advances 1/280 of its progress between frames at
/// [kAmbientFramesPerSecond], so anything finer than that is invisible.
bool ambientProgressAdvanced(
  double oldProgress,
  double newProgress,
  Duration loop,
) {
  final steps = (loop.inMilliseconds * kAmbientFramesPerSecond / 1000).round();
  if (steps <= 0) return oldProgress != newProgress;
  return (oldProgress * steps).floor() != (newProgress * steps).floor();
}
