import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// Bottom padding a tab page's scroll view needs to clear the nav bar.
///
/// The bar is docked at the bottom and the shell uses `extendBody: true`, so
/// a page that stops at its own edge hides its last row underneath. Pages
/// were each guessing — 120 on the dashboard, 100 elsewhere — and the guesses
/// clipped on devices with a gesture inset.
///
/// Inside the shell the scaffold already reports the bar's real extent,
/// device inset included, as bottom *padding* and zeroes the view padding.
/// Reading only the latter hid the last row on phones with a button bar.
class TabScrollInset {
  const TabScrollInset._();

  /// Height of the bar itself (content plus its own vertical padding),
  /// excluding the device inset.
  static const barHeight = 72.0;

  /// The tab label's size at normal text scale.
  static const _labelSize = 14.0;

  /// What the bar grows by when the user enlarges text — a fixed height cut
  /// the labels off. Capped, as [maxLabelScale] caps the labels.
  static double textGrowth(BuildContext context) {
    final scale = MediaQuery.textScalerOf(
      context,
    ).clamp(maxScaleFactor: maxLabelScale);
    final extra = scale.scale(_labelSize) - _labelSize;
    return extra > 0 ? extra * 1.3 : 0;
  }

  /// Tab labels stop growing here: three of them share one row.
  static const maxLabelScale = 1.6;

  /// Kept for callers that size against the bar's full extent.
  static const barExtent = barHeight;

  /// Breathing room between the last row and the bar.
  static const _clearance = 16.0;

  static double of(BuildContext context) =>
      math.max(
        MediaQuery.paddingOf(context).bottom,
        barExtent +
            textGrowth(context) +
            MediaQuery.viewPaddingOf(context).bottom,
      ) +
      _clearance;
}
