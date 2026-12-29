import 'package:flutter/material.dart';

/// The app's motion vocabulary: one set of durations and curves, so a page,
/// a tab and a card all move as if they belonged to the same object.
///
/// The "calm assistant" rule applies to motion too: things arrive with a
/// decelerating ease (fast response, soft landing), nothing bounces, nothing
/// loops for decoration, and every animation steps aside when the user has
/// asked the system for less motion ([reduced]).
abstract final class Motion {
  /// Small state changes: a chip's colour, an icon swap.
  static const Duration short = Duration(milliseconds: 160);

  /// A component changing shape or content: a card's body, a list entry.
  static const Duration medium = Duration(milliseconds: 280);

  /// A page arriving on top of another.
  static const Duration pageEnter = Duration(milliseconds: 420);

  /// A page leaving, and the settle after a back gesture.
  static const Duration pageExit = Duration(milliseconds: 340);

  /// Switching between the three tabs.
  static const Duration tabSwitch = Duration(milliseconds: 300);

  /// Arrivals: quick start, long soft landing (M3 emphasized decelerate).
  static const Curve enter = Easing.emphasizedDecelerate;

  /// Reverse of [enter] when an arrival is undone (a page popped): still
  /// reacts immediately, and lands the page underneath softly.
  static final Curve enterReverse = Easing.emphasizedDecelerate.flipped;

  /// Things that already sit on screen and change in place.
  static const Curve standard = Easing.standard;

  /// Whether the user asked the system for less motion.
  static bool reduced(BuildContext context) =>
      MediaQuery.maybeDisableAnimationsOf(context) ?? false;

  /// [duration], or zero when the user asked for less motion.
  static Duration of(BuildContext context, Duration duration) =>
      reduced(context) ? Duration.zero : duration;
}
