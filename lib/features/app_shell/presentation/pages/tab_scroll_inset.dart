import 'package:flutter/widgets.dart';

/// Bottom padding a tab page's scroll view needs to clear the nav bar.
///
/// The bar is docked at the bottom and the shell uses `extendBody: true`, so
/// a page that stops at its own edge hides its last row underneath. Pages
/// were each guessing — 120 on the dashboard, 100 elsewhere — and the guesses
/// clipped on devices with a gesture inset.
///
/// [of] adds the device's own bottom inset on top, which is what the guesses
/// were missing.
class TabScrollInset {
  const TabScrollInset._();

  /// Height of the bar itself (content plus its own vertical padding),
  /// excluding the device inset.
  static const barHeight = 72.0;

  /// Kept for callers that size against the bar's full extent.
  static const barExtent = barHeight;

  /// Breathing room between the last row and the bar.
  static const _clearance = 16.0;

  static double of(BuildContext context) =>
      barExtent + _clearance + MediaQuery.viewPaddingOf(context).bottom;
}
