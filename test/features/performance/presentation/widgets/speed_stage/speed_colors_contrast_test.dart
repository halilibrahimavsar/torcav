import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torcav/core/theme/app_theme.dart';
import 'package:torcav/features/performance/presentation/widgets/speed_stage/speed_colors.dart';

double _contrast(Color a, Color b) {
  final la = a.computeLuminance() + 0.05;
  final lb = b.computeLuminance() + 0.05;
  return la > lb ? la / lb : lb / la;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;

  test('the upload colour is readable as text on both grounds', () {
    for (final (theme, color) in [
      (AppTheme.lightTheme, SpeedColors.uploadLight),
      (AppTheme.darkTheme, SpeedColors.uploadDark),
    ]) {
      for (final ground in [
        theme.colorScheme.surface,
        theme.scaffoldBackgroundColor,
      ]) {
        if (ground.a < 1) continue;
        expect(_contrast(color, ground), greaterThanOrEqualTo(4.5));
      }
    }
  });
}
