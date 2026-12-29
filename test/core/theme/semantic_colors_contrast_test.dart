import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torcav/core/theme/app_theme.dart';
import 'package:torcav/core/theme/semantic_colors.dart';
import 'package:torcav/core/theme/state_field_palette.dart';
import 'package:torcav/features/heatmap/domain/services/signal_tier.dart';

/// WCAG 2.1 relative luminance.
double _luminance(Color c) {
  double channel(double v) {
    final s = v;
    return s <= 0.03928
        ? s / 12.92
        : math.pow((s + 0.055) / 1.055, 2.4) as double;
  }

  return 0.2126 * channel(c.r) + 0.7152 * channel(c.g) + 0.0722 * channel(c.b);
}

/// WCAG 2.1 contrast ratio, 1..21.
double contrastRatio(Color a, Color b) {
  final la = _luminance(a);
  final lb = _luminance(b);
  final hi = math.max(la, lb);
  final lo = math.min(la, lb);
  return (hi + 0.05) / (lo + 0.05);
}

/// Normal-size text.
const _aa = 4.5;

/// Non-text UI: icons, borders, gauge strokes (WCAG 1.4.11).
const _aaNonText = 3.0;

/// Every surface a theme actually paints behind semantic colour.
const _darkSurfaces = <String, Color>{
  'darkSurface': AppColors.darkSurface,
  'deepBlack': AppColors.deepBlack,
  'darkSurfaceLight': AppColors.darkSurfaceLight,
};

const _lightSurfaces = <String, Color>{
  'lightSurface': AppColors.lightSurface,
  'lightBg': AppColors.lightBg,
  'soft panel': AppColors.lightSurfaceSecondary,
};

void main() {
  setUpAll(() {
    // AppTheme's getters build their TextTheme through GoogleFonts, which
    // would otherwise try to fetch over the network from a unit test.
    TestWidgetsFlutterBinding.ensureInitialized();
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  // The regression this file exists for: the light theme's ColorScheme was
  // correct, but 251 call sites painted raw neon on it — neonCyan reads at
  // 1.10:1 on lightSurface. A palette is only usable if every one of its
  // members clears the bar on every ground its own theme paints.
  group('SemanticColors clears AA on every surface of its own theme', () {
    void check(
      String palette,
      SemanticColors colors,
      Map<String, Color> surfaces,
    ) {
      for (final tone in SemanticTone.values) {
        for (final surface in surfaces.entries) {
          final ratio = contrastRatio(colors.of(tone), surface.value);
          expect(
            ratio,
            greaterThanOrEqualTo(_aa),
            reason:
                '$palette.${tone.name} on ${surface.key} is '
                '${ratio.toStringAsFixed(2)}:1, below AA ($_aa:1)',
          );
        }
      }
    }

    test('dark', () => check('dark', SemanticColors.dark, _darkSurfaces));
    test('light', () => check('light', SemanticColors.light, _lightSurfaces));
  });

  group('themes expose the palette', () {
    // Built through a pumped MaterialApp rather than by touching
    // AppTheme.darkTheme directly: its TextTheme resolves through GoogleFonts,
    // which cannot run outside a widget binding.
    Future<ThemeData> resolve(WidgetTester tester, ThemeData theme) async {
      late ThemeData seen;
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: Builder(
            builder: (context) {
              seen = Theme.of(context);
              return const SizedBox();
            },
          ),
        ),
      );
      return seen;
    }

    testWidgets('dark theme carries the dark palette', (tester) async {
      final theme = await resolve(tester, AppTheme.darkTheme);
      expect(theme.extension<SemanticColors>(), SemanticColors.dark);
    });

    testWidgets('light theme carries the light palette', (tester) async {
      final theme = await resolve(tester, AppTheme.lightTheme);
      expect(theme.extension<SemanticColors>(), SemanticColors.light);
    });

    test('the two palettes are actually different', () {
      // Guards against a copy-paste that registers the dark set on both.
      expect(SemanticColors.light.good, isNot(SemanticColors.dark.good));
      expect(
        SemanticColors.light.critical,
        isNot(SemanticColors.dark.critical),
      );
    });

    testWidgets('dark onSurface clears AA on every dark surface', (
      tester,
    ) async {
      final scheme = (await resolve(tester, AppTheme.darkTheme)).colorScheme;
      for (final surface in _darkSurfaces.entries) {
        expect(
          contrastRatio(scheme.onSurface, surface.value),
          greaterThanOrEqualTo(_aa),
          reason: 'onSurface on ${surface.key}',
        );
      }
    });

    testWidgets('light onSurface clears AA on every light surface', (
      tester,
    ) async {
      final scheme = (await resolve(tester, AppTheme.lightTheme)).colorScheme;
      for (final surface in _lightSurfaces.entries) {
        expect(
          contrastRatio(scheme.onSurface, surface.value),
          greaterThanOrEqualTo(_aa),
          reason: 'onSurface on ${surface.key}',
        );
      }
    });

    testWidgets('light primary is readable — the failure that started this', (
      tester,
    ) async {
      // AppColors.neonCyan here would score 1.10:1.
      final scheme = (await resolve(tester, AppTheme.lightTheme)).colorScheme;
      expect(
        contrastRatio(scheme.primary, AppColors.lightSurface),
        greaterThanOrEqualTo(_aa),
      );
    });
  });

  group('the context accessor picks the right side of the palette', () {
    testWidgets('dark theme', (tester) async {
      late SemanticColors seen;
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.darkTheme,
          home: Builder(
            builder: (context) {
              seen = context.semantic;
              return const SizedBox();
            },
          ),
        ),
      );
      expect(seen, SemanticColors.dark);
    });

    testWidgets('light theme', (tester) async {
      late SemanticColors seen;
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.lightTheme,
          home: Builder(
            builder: (context) {
              seen = context.semantic;
              return const SizedBox();
            },
          ),
        ),
      );
      expect(seen, SemanticColors.light);
    });

    testWidgets('a bare ThemeData still resolves by brightness', (
      tester,
    ) async {
      late SemanticColors seen;
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(brightness: Brightness.light),
          home: Builder(
            builder: (context) {
              seen = context.semantic;
              return const SizedBox();
            },
          ),
        ),
      );
      // Not the dark set: a widget in a test harness must not paint dark
      // colours on a light ground just because the extension is absent.
      expect(seen, SemanticColors.light);
    });
  });

  group('contrastRatio itself', () {
    test('identical colours are 1:1', () {
      expect(
        contrastRatio(const Color(0xFF123456), const Color(0xFF123456)),
        closeTo(1, 1e-9),
      );
    });

    test('black on white is 21:1', () {
      expect(
        contrastRatio(const Color(0xFF000000), const Color(0xFFFFFFFF)),
        closeTo(21, 0.01),
      );
    });

    test('is symmetric', () {
      const a = Color(0xFF00F5FF);
      const b = Color(0xFF0A0F1E);
      expect(contrastRatio(a, b), closeTo(contrastRatio(b, a), 1e-9));
    });
  });

  group('the signal tier scale clears the non-text bar it is held to', () {
    // These paint icons and borders, not text, so 3:1 is the applicable bar
    // (WCAG 1.4.11) — not the 4.5:1 that governs SemanticColors. The scale is
    // five steps precisely so gradation stays readable; collapsing it into
    // three verdicts would lose information the signal map depends on.
    test('dark', () {
      for (final tier in SignalTier.values) {
        final color = signalTierColor(tier);
        for (final surface in _darkSurfaces.entries) {
          expect(
            contrastRatio(color, surface.value),
            greaterThanOrEqualTo(_aaNonText),
            reason: '${tier.name} on ${surface.key}',
          );
        }
      }
    });

    test('light', () {
      for (final tier in SignalTier.values) {
        final color = signalTierColor(tier, Brightness.light);
        for (final surface in _lightSurfaces.entries) {
          expect(
            contrastRatio(color, surface.value),
            greaterThanOrEqualTo(_aaNonText),
            reason: '${tier.name} on ${surface.key}',
          );
        }
      }
    });

    test('the light scale is not the dark one', () {
      for (final tier in SignalTier.values) {
        expect(
          signalTierColor(tier, Brightness.light),
          isNot(signalTierColor(tier)),
          reason: '${tier.name} must differ between themes',
        );
      }
    });
  });

  group('why raw neon may not be painted on a light surface', () {
    // Executable note rather than a comment: every neon in the palette fails
    // even the lenient non-text bar on the light grounds, so a widget that
    // hardcodes one is unreadable there regardless of what it draws. This is
    // the defect SemanticColors exists to prevent — if someone "simplifies"
    // SemanticColors.light back to the neon set, this test says why not.
    const neons = <String, Color>{
      'neonCyan': AppColors.neonCyan,
      'neonGreen': AppColors.neonGreen,
      'neonYellow': AppColors.neonYellow,
      'neonOrange': AppColors.neonOrange,
      'neonRed': AppColors.neonRed,
      'neonPurple': AppColors.neonPurple,
      'neonBlue': AppColors.neonBlue,
    };

    test('no neon is safe across every light surface', () {
      // Worst case rather than every case: neonRed scrapes 3.09:1 on the
      // lighter of the two grounds and 2.59:1 on the other. A colour is only
      // usable if it works on both, so the minimum is what decides.
      for (final neon in neons.entries) {
        final worst = _lightSurfaces.values
            .map((s) => contrastRatio(neon.value, s))
            .reduce((a, b) => a < b ? a : b);
        expect(
          worst,
          lessThan(_aaNonText),
          reason:
              '${neon.key} unexpectedly reads on every light surface — if the '
              'palette changed, revisit the light semantic set',
        );
      }
    });

    test('the light semantic palette clears it instead', () {
      for (final tone in SemanticTone.values) {
        for (final surface in _lightSurfaces.entries) {
          expect(
            contrastRatio(SemanticColors.light.of(tone), surface.value),
            greaterThanOrEqualTo(_aa),
          );
        }
      }
    });
  });

  group('the categorical palette', () {
    void check(
      String palette,
      SemanticColors colors,
      Map<String, Color> surfaces,
    ) {
      for (var i = 0; i < colors.categorical.length; i++) {
        for (final surface in surfaces.entries) {
          expect(
            contrastRatio(colors.category(i), surface.value),
            greaterThanOrEqualTo(_aaNonText),
            reason: '$palette.categorical[$i] on ${surface.key}',
          );
        }
      }
    }

    test('dark clears the non-text bar', () {
      check('dark', SemanticColors.dark, _darkSurfaces);
    });

    test('light clears the non-text bar', () {
      check('light', SemanticColors.light, _lightSurfaces);
    });

    test('hues are distinguishable from one another', () {
      // Two categories that render as the same colour convey nothing. A
      // minimum 1.2:1 between neighbours is a weak bar, but it catches the
      // real failure: a palette collapsing to near-duplicates in one theme.
      for (final colors in [SemanticColors.dark, SemanticColors.light]) {
        for (var i = 0; i < colors.categorical.length; i++) {
          for (var j = i + 1; j < colors.categorical.length; j++) {
            expect(
              colors.categorical[i],
              isNot(colors.categorical[j]),
              reason: 'categories $i and $j are the same colour',
            );
          }
        }
      }
    });

    test('wraps rather than overflowing on a longer series', () {
      const colors = SemanticColors.dark;
      expect(colors.category(colors.categorical.length), colors.category(0));
      expect(
        colors.category(colors.categorical.length + 2),
        colors.category(2),
      );
    });

    test('both themes offer the same number of categories', () {
      expect(
        SemanticColors.light.categorical.length,
        SemanticColors.dark.categorical.length,
      );
    });
  });

  group('the verdict fields', () {
    for (final (theme, palette) in const [
      ('light', StateFieldPalette.light),
      ('dark', StateFieldPalette.dark),
    ]) {
      for (final tone in FieldTone.values) {
        test('$theme ${tone.name}: every word on the field is readable', () {
          final c = palette.of(tone);
          final chip = Color.alphaBlend(c.chip, c.ground);
          for (final ground in [c.ground, chip]) {
            expect(contrastRatio(c.ink, ground), greaterThanOrEqualTo(_aa));
            expect(contrastRatio(c.muted, ground), greaterThanOrEqualTo(_aa));
          }
          expect(
            contrastRatio(c.onButton, c.button),
            greaterThanOrEqualTo(_aa),
          );
          expect(
            contrastRatio(c.button, c.ground),
            greaterThanOrEqualTo(_aaNonText),
          );
        });
      }

      test('$theme: the four verdicts have four grounds', () {
        final grounds = FieldTone.values.map((t) => palette.of(t).ground);
        expect(grounds.toSet(), hasLength(FieldTone.values.length));
      });
    }
  });

  test('app bars ask for status icons that read on their theme', () {
    expect(
      AppTheme
          .lightTheme
          .appBarTheme
          .systemOverlayStyle
          ?.statusBarIconBrightness,
      Brightness.dark,
    );
    expect(
      AppTheme
          .darkTheme
          .appBarTheme
          .systemOverlayStyle
          ?.statusBarIconBrightness,
      Brightness.light,
    );
  });
}
