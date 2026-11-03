import 'package:flutter/material.dart';

import '../../../wifi_scan/domain/entities/wifi_band.dart';
import 'package:torcav/core/theme/semantic_colors.dart';

/// Shared color helpers for the Spectrum / Channel feature. Keeping these in
/// one place means the rating bar chart, history line chart, hour-of-day
/// heatmap and the band chips on the page header all stay visually aligned.

// Mid tones: each clears the 3:1 non-text bar on white cards and on the dark
// surface alike, so one value serves both themes.
const Color _band24Color = Color(0xFF3B82F6); // blue
const Color _band5Color = Color(0xFF22A06B); // green
const Color _band6Color = Color(0xFFC27C0E); // amber

/// Per-band accent color used on chips, headers, and tab tints.
Color bandAccentColor(WifiBand band) => switch (band) {
  WifiBand.ghz24 => _band24Color,
  WifiBand.ghz5 => _band5Color,
  WifiBand.ghz6 => _band6Color,
};

/// Verdict for a channel rating score (0..10): clear (>=8), marginal (>=5),
/// crowded below.
SemanticTone ratingScoreTone(double rating) {
  if (rating >= 8) return SemanticTone.good;
  if (rating >= 5) return SemanticTone.warning;
  return SemanticTone.critical;
}

/// Continuous heatmap color for a rating in [0..10]. The mid stop is theme
/// aware — the fluorescent yellow used in dark mode disappears on a white
/// background so we substitute a saturated orange for light mode.
Color ratingHeatmapColor(double rating, {required bool isDark}) {
  final t = (rating / 10).clamp(0.0, 1.0);
  const low = Color(0xFFE5484D);
  final mid = isDark ? const Color(0xFFF0C43B) : const Color(0xFFC27C0E);
  final high = isDark ? const Color(0xFF4CC38A) : const Color(0xFF12703A);
  if (t < 0.5) return Color.lerp(low, mid, t * 2)!;
  return Color.lerp(mid, high, (t - 0.5) * 2)!;
}
