import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/core/theme/app_theme.dart';
import 'package:torcav/features/heatmap/domain/services/signal_tier.dart';

void main() {
  group('signalTierFor', () {
    test('returns poor for null rssi', () {
      expect(signalTierFor(null), SignalTier.poor);
    });

    test('classifies the documented thresholds', () {
      expect(signalTierFor(-49), SignalTier.excellent);
      expect(signalTierFor(-50), SignalTier.excellent);
      expect(signalTierFor(-55), SignalTier.good);
      expect(signalTierFor(-60), SignalTier.good);
      expect(signalTierFor(-65), SignalTier.fair);
      expect(signalTierFor(-70), SignalTier.fair);
      expect(signalTierFor(-75), SignalTier.weak);
      expect(signalTierFor(-80), SignalTier.weak);
      expect(signalTierFor(-85), SignalTier.poor);
      expect(signalTierFor(-90), SignalTier.poor);
    });
  });

  group('signalTierColor', () {
    test('returns the neon palette for dark brightness (default)', () {
      expect(signalTierColor(SignalTier.excellent), AppColors.neonGreen);
      expect(signalTierColor(SignalTier.fair), AppColors.neonYellow);
      expect(signalTierColor(SignalTier.poor), AppColors.neonRed);
    });

    test('returns the ink palette for light brightness', () {
      expect(
        signalTierColor(SignalTier.excellent, Brightness.light),
        AppColors.inkGreen,
      );
      expect(
        signalTierColor(SignalTier.poor, Brightness.light),
        AppColors.inkRed,
      );
    });
  });

  group('signalGradientColor', () {
    test('a dead spot and a good one keep their colour on every walk', () {
      expect(signalGradientColor(-120), signalGradientColor(-80));
      expect(signalGradientColor(-55), signalGradientColor(-30));
      expect(signalGradientColor(-55), isNot(signalGradientColor(-80)));
    });

    test('blends in between', () {
      final middle = signalGradientColor(-68);
      expect(signalGradientColor(-60), isNot(middle));
      expect(signalGradientColor(-60), isNot(signalGradientColor(-55)));
      expect(signalGradientColor(-75), isNot(signalGradientColor(-80)));
    });
  });
}
