import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';

/// Discrete RSSI quality tiers used by the map and any guidance copy.
///
/// Thresholds (dBm):
///   excellent ≥ -50
///   good      ≥ -60
///   fair      ≥ -70
///   weak      ≥ -80
///   poor      < -80
enum SignalTier { excellent, good, fair, weak, poor }

/// Maps a raw RSSI reading to a [SignalTier]. A null reading returns [SignalTier.poor]
/// so callers can safely render a disabled/empty state without special-casing.
SignalTier signalTierFor(int? rssi) {
  if (rssi == null) return SignalTier.poor;
  if (rssi >= -50) return SignalTier.excellent;
  if (rssi >= -60) return SignalTier.good;
  if (rssi >= -70) return SignalTier.fair;
  if (rssi >= -80) return SignalTier.weak;
  return SignalTier.poor;
}

/// Tier → accent color. Supports both dark (neon) and light (ink) themes.
Color signalTierColor(
  SignalTier tier, [
  Brightness brightness = Brightness.dark,
]) {
  final isLight = brightness == Brightness.light;
  switch (tier) {
    case SignalTier.excellent:
      return isLight ? AppColors.inkGreen : AppColors.neonGreen;
    case SignalTier.good:
      return isLight ? AppColors.inkCyan : AppColors.neonCyan;
    case SignalTier.fair:
      return isLight ? AppColors.inkYellow : AppColors.neonYellow;
    case SignalTier.weak:
      return isLight ? AppColors.inkOrange : AppColors.neonOrange;
    case SignalTier.poor:
      return isLight ? AppColors.inkRed : AppColors.neonRed;
  }
}

/// The map's colour for a reading, on one fixed scale: the same strength has
/// the same colour in every home. (Stretching the scale to each walk painted
/// the weakest corner red even where every corner was excellent.)
Color signalGradientColor(int rssi) {
  const stops = [
    (-80, Color(0xFFE5484D)),
    (-68, Color(0xFFF5A623)),
    (-55, Color(0xFF2EA66F)),
  ];
  if (rssi <= stops.first.$1) return stops.first.$2;
  for (var i = 1; i < stops.length; i++) {
    final (upper, color) = stops[i];
    if (rssi > upper) continue;
    final (lower, from) = stops[i - 1];
    return Color.lerp(from, color, (rssi - lower) / (upper - lower))!;
  }
  return stops.last.$2;
}
