import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torcav/core/notifications/notification_severity.dart';
import 'package:torcav/core/theme/semantic_colors.dart';

double _luminance(Color c) {
  double channel(double v) =>
      v <= 0.03928 ? v / 12.92 : math.pow((v + 0.055) / 1.055, 2.4) as double;
  return 0.2126 * channel(c.r) + 0.7152 * channel(c.g) + 0.0722 * channel(c.b);
}

double _contrast(Color a, Color b) {
  final la = _luminance(a);
  final lb = _luminance(b);
  return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
}

/// A snackbar floats over whatever is behind it, so the fill composites onto
/// the page. Flatten it the way the compositor will.
Color _over(Color fill, Color ground) => Color.alphaBlend(fill, ground);

void main() {
  setUpAll(() {
    // textStyle resolves its face through AppTypography → GoogleFonts, which
    // needs a binding.
    TestWidgetsFlutterBinding.ensureInitialized();
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('severity maps to a verdict, not a fixed colour', () {
    test('each severity has its own tone', () {
      expect(NotificationSeverity.error.tone, SemanticTone.critical);
      expect(NotificationSeverity.warning.tone, SemanticTone.warning);
      expect(NotificationSeverity.success.tone, SemanticTone.good);
      expect(NotificationSeverity.info.tone, SemanticTone.info);
    });

    test('the fill follows the palette it is handed', () {
      for (final severity in NotificationSeverity.values) {
        expect(
          severity.backgroundColor(SemanticColors.dark),
          isNot(severity.backgroundColor(SemanticColors.light)),
          reason: '${severity.name} must not be one fixed colour',
        );
      }
    });

    test('the foreground is the better of the two candidates, measured', () {
      for (final palette in [SemanticColors.dark, SemanticColors.light]) {
        for (final severity in NotificationSeverity.values) {
          final fill = severity.backgroundColor(palette);
          final chosen = NotificationSeverityX.foregroundOn(fill);
          final other = chosen == Colors.black ? Colors.white : Colors.black;
          expect(
            _contrast(chosen, fill),
            greaterThanOrEqualTo(_contrast(other, fill)),
            reason: 'a worse-contrasting foreground was picked',
          );
        }
      }
    });
  });

  group('text on the fill clears AA', () {
    // The bug this replaces: white was hard-coded on every snackbar, which put
    // it on the bright neon green at 1.36:1 and cyan at 1.35:1.
    void check(SemanticColors palette, Color ground, String label) {
      for (final severity in NotificationSeverity.values) {
        final fill = _over(severity.backgroundColor(palette), ground);
        final ratio = _contrast(NotificationSeverityX.foregroundOn(fill), fill);
        expect(
          ratio,
          greaterThanOrEqualTo(4.5),
          reason:
              '$label ${severity.name}: ${ratio.toStringAsFixed(2)}:1 '
              'is below AA',
        );
      }
    }

    test('dark', () {
      check(SemanticColors.dark, const Color(0xFF0A0F1E), 'dark');
    });

    test('light', () {
      check(SemanticColors.light, const Color(0xFFE2E8F0), 'light');
    });

    test('white alone would have failed, which is why it is not used', () {
      final green = _over(
        NotificationSeverity.success.backgroundColor(SemanticColors.dark),
        const Color(0xFF0A0F1E),
      );
      expect(_contrast(Colors.white, green), lessThan(4.5));
      expect(
        _contrast(NotificationSeverityX.foregroundOn(green), green),
        greaterThanOrEqualTo(4.5),
      );
    });
  });

  group('the rest of the classifier', () {
    test('an error stays on screen longest', () {
      final durations = {
        for (final s in NotificationSeverity.values) s: s.defaultDuration(),
      };
      expect(
        durations[NotificationSeverity.error]!,
        greaterThan(durations[NotificationSeverity.info]!),
      );
    });

    test('every severity has a distinct icon', () {
      final icons = NotificationSeverity.values.map((s) => s.icon()).toSet();
      expect(icons, hasLength(NotificationSeverity.values.length));
    });

    testWidgets('the text style carries the foreground it was given', (
      tester,
    ) async {
      expect(
        NotificationSeverity.info.textStyle(Colors.black).color,
        Colors.black,
      );
    });
  });
}
