import 'package:flutter/widgets.dart';

/// Bottom padding a tab page's scroll view needs to clear the floating nav bar.
///
/// The bar is 68 logical pixels tall with a 16 px margin below it, and it
/// floats over the content (`extendBody: true`), so a page that stops at its
/// own edge hides its last row underneath. Pages were each guessing — 120 on
/// the dashboard, 100 elsewhere — and the 100s clipped on devices with a
/// gesture inset.
///
/// [of] adds the device's own bottom inset on top, which is what the guesses
/// were missing.
class TabScrollInset {
  const TabScrollInset._();

  /// Height of the bar plus the gap beneath it.
  static const barExtent = 68.0 + 16.0;

  /// Breathing room between the last row and the bar.
  static const _clearance = 16.0;

  static double of(BuildContext context) =>
      barExtent + _clearance + MediaQuery.viewPaddingOf(context).bottom;
}
