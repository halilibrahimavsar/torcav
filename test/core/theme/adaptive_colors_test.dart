import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/core/theme/app_theme.dart';
import 'package:torcav/features/monitoring/presentation/widgets/spectrum_colors.dart';
import 'package:torcav/features/wifi_scan/domain/entities/wifi_band.dart';

double _ratio(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final hi = la > lb ? la : lb;
  final lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

const _light = [AppColors.lightSurface, AppColors.lightBg];
const _dark = [AppColors.darkSurface, AppColors.deepBlack];

void main() {
  const neons = [
    AppColors.neonCyan,
    AppColors.neonGreen,
    AppColors.neonRed,
    AppColors.neonOrange,
    AppColors.neonYellow,
    AppColors.neonPurple,
    AppColors.neonMagenta,
    AppColors.neonBlue,
  ];

  test('adaptive keeps the dark tone on a dark theme', () {
    for (final c in neons) {
      expect(AppColors.adaptive(c, Brightness.dark), c);
    }
  });

  test('adaptive swaps every dark tone for one that reads on light', () {
    for (final c in neons) {
      final light = AppColors.adaptive(c, Brightness.light);
      for (final surface in _light) {
        expect(
          _ratio(light, surface),
          greaterThanOrEqualTo(3),
          reason: '$c → $light on $surface',
        );
      }
    }
  });

  test('band accents read on both themes without a brightness switch', () {
    for (final band in WifiBand.values) {
      final c = bandAccentColor(band);
      for (final surface in [..._light, ..._dark]) {
        expect(
          _ratio(c, surface),
          greaterThanOrEqualTo(3),
          reason: '$band on $surface',
        );
      }
    }
  });
}
