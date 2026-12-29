import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../motion/layer_page_transitions.dart';
import 'app_typography.dart';
import 'semantic_colors.dart';
import 'state_field_palette.dart';

// ── Glow Tiers ────────────────────────────────────────────────────────
/// Kept for source compatibility. The calm design paints no glow; nothing in
/// the theme layer reads these any more.
enum GlowTier { low, med, high }

// ── Color Tokens ─────────────────────────────────────────────────────
/// The app palette.
///
/// The *names* predate two redesigns and still say neon/ink; the *values* are
/// the "colour means state" palette (2026-12-29). There is no brand accent:
/// buttons, links and selection are the text's own ink ([ColorScheme.primary]),
/// so the only colour on a screen is a verdict. These hues are for charts,
/// signal tiers and the signal map, where several things must be told apart.
///
/// Dark-theme hues (`neon*`) are tuned for the dark surfaces, light-theme
/// hues (`ink*`) for white and the light ground; neither set is legible on the
/// other theme's surfaces (see `semantic_colors_contrast_test.dart`).
class AppColors {
  const AppColors._();

  // ── Dark-theme hues ──
  static const Color neonCyan = Color(0xFF86C5DA);
  static const Color neonGreen = Color(0xFF5CCBB4);
  static const Color neonMagenta = Color(0xFFE58AD6);
  static const Color neonPurple = Color(0xFFC39BFF);
  static const Color neonOrange = Color(0xFFF0A23B);
  static const Color neonRed = Color(0xFFFF8A6E);
  static const Color neonYellow = Color(0xFFFFC24D);
  static const Color neonBlue = Color(0xFF66C2E6);

  // ── Light-theme hues ──
  static const Color inkCyan = Color(0xFF1A6780);
  static const Color inkPurple = Color(0xFF6D3FC0);
  static const Color inkGreen = Color(0xFF00594F);
  static const Color inkRed = Color(0xFFB3321A);
  static const Color inkBlue = Color(0xFF1F4FB8);
  static const Color inkOrange = Color(0xFFA84B05);
  static const Color inkYellow = Color(0xFF7A5600);

  /// The light theme's ink: text, buttons, selection.
  static Color get ink => textPrimaryLight;

  // ── Dark surfaces ──
  /// Page ground (dark).
  static const Color deepBlack = Color(0xFF0F1615);

  /// Cards (dark).
  static const Color darkSurface = Color(0xFF151D1C);

  /// Raised / nested surfaces (dark).
  static const Color darkSurfaceLight = Color(0xFF1C2625);

  static const Color glassWhite = Color(0x0DFFFFFF);
  static const Color glassWhiteBorder = Color(0x1AFFFFFF);

  // ── Dark text ──
  static const Color textPrimary = Color(0xFFEEF4F2);
  static const Color textSecondary = Color(0xFFA3B1AD);
  static const Color textMuted = Color(0xFF8E9C98);

  // ── Light surfaces ──
  /// Page ground (light).
  static const Color lightBg = Color(0xFFFFFFFF);

  /// Cards (light).
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceSecondary = Color(0xFFEFF2F0);
  static const Color lightSurfaceTertiary = Color(0xFFDDE3E0);
  static const Color softWhite = Color(0xFFFFFFFF);

  /// Hairline borders and dividers (light).
  static const Color lightGlassBorder = Color(0xFFDDE3E0);

  /// Hairline borders and dividers (dark).
  static const Color darkHairline = Color(0xFF2B3634);

  // ── Light text ──
  static const Color textPrimaryLight = Color(0xFF14201E);
  static const Color textSecondaryLight = Color(0xFF53605D);
  static const Color textMutedLight = Color(0xFF5F6C69);

  // ── Glow tiers (unused by the calm theme; kept for compatibility) ──
  static final Map<GlowTier, List<BoxShadow> Function(Color)> glowTiers = {
    GlowTier.low: (Color color) => const [],
    GlowTier.med: (Color color) => const [],
    GlowTier.high: (Color color) => const [],
  };

  // ── Legacy Aliases ──

  static const Color darkBackground = deepBlack;

  /// [darkTone] (one of the `neon*` hues) on a dark theme, its `ink*` twin
  /// on a light one — for widgets and painters that name a hue directly
  /// rather than reading it from the scheme.
  static Color adaptive(Color darkTone, Brightness brightness) {
    if (brightness == Brightness.dark) return darkTone;
    if (darkTone == neonCyan) return inkCyan;
    if (darkTone == neonGreen) return inkGreen;
    if (darkTone == neonRed) return inkRed;
    if (darkTone == neonOrange) return inkOrange;
    if (darkTone == neonYellow) return inkYellow;
    if (darkTone == neonPurple || darkTone == neonMagenta) return inkPurple;
    if (darkTone == neonBlue) return inkBlue;
    return darkTone;
  }

  /// Returns a theme-aware color for coverage health.
  static Color getCoverageColor(
    bool hasSamples,
    int? averageRssi,
    int weakZoneCount,
    int sampleCount,
    Brightness brightness,
  ) {
    final isDark = brightness == Brightness.dark;
    if (!hasSamples) return isDark ? textMuted : textMutedLight;

    final avg = averageRssi ?? -80;
    // Critical failure
    if (weakZoneCount >= (sampleCount / 3).floor().clamp(2, 100) || avg < -72) {
      return isDark ? neonRed : inkRed;
    }
    // Warning state
    if (weakZoneCount > 0 || avg < -63) {
      return isDark ? neonOrange : inkOrange;
    }
    // Healthy state
    return isDark ? neonGreen : inkGreen;
  }
}

// ── Spacing Tokens ───────────────────────────────────────────────────
/// Named spacing constants to eliminate magic numbers.
class AppSpacing {
  const AppSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
}

// ── Radius Tokens ────────────────────────────────────────────────────
/// Standardized corner radius tokens for cards, buttons, and sheets.
class AppRadius {
  const AppRadius._();

  static const double sm = 8;
  static const double md = 14;
  static const double lg = 20;
  static const double xl = 24;
  static const double full = 999;

  static const BorderRadius roundedSm = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius roundedMd = BorderRadius.all(Radius.circular(md));
  static const BorderRadius roundedLg = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius roundedXl = BorderRadius.all(Radius.circular(xl));
}

/// The two app themes.
///
/// One builder for both: the themes differ in colour only, so every
/// component theme reads the [ColorScheme] it is given instead of carrying a
/// second, hand-copied light variant that drifts.
class AppTheme {
  const AppTheme._();

  static const Color darkBackground = AppColors.deepBlack;
  static const Color darkSurface = AppColors.darkSurface;

  static const ColorScheme _darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: AppColors.textPrimary,
    onPrimary: AppColors.textPrimaryLight,
    primaryContainer: AppColors.darkSurfaceLight,
    onPrimaryContainer: AppColors.textPrimary,
    secondary: AppColors.textSecondary,
    onSecondary: AppColors.deepBlack,
    secondaryContainer: AppColors.darkHairline,
    onSecondaryContainer: AppColors.textPrimary,
    tertiary: AppColors.neonGreen,
    onTertiary: AppColors.deepBlack,
    tertiaryContainer: Color(0xFF003F38),
    onTertiaryContainer: Color(0xFFD9FFF7),
    error: AppColors.neonRed,
    onError: Color(0xFF250600),
    errorContainer: Color(0xFF4A1206),
    onErrorContainer: Color(0xFFFFC9BB),
    surface: AppColors.darkSurface,
    onSurface: AppColors.textPrimary,
    onSurfaceVariant: AppColors.textSecondary,
    surfaceContainerLowest: AppColors.deepBlack,
    surfaceContainerLow: Color(0xFF131B1A),
    surfaceContainer: AppColors.darkSurfaceLight,
    surfaceContainerHigh: Color(0xFF232E2C),
    surfaceContainerHighest: AppColors.darkHairline,
    surfaceTint: Colors.transparent,
    outline: AppColors.textMuted,
    outlineVariant: AppColors.darkHairline,
    inverseSurface: AppColors.textPrimary,
    onInverseSurface: AppColors.textPrimaryLight,
    inversePrimary: AppColors.textPrimaryLight,
    shadow: Colors.black,
    scrim: Colors.black,
  );

  static const ColorScheme _lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.textPrimaryLight,
    onPrimary: AppColors.softWhite,
    primaryContainer: AppColors.lightSurfaceSecondary,
    onPrimaryContainer: AppColors.textPrimaryLight,
    secondary: AppColors.textSecondaryLight,
    onSecondary: AppColors.softWhite,
    secondaryContainer: Color(0xFFE4E9E6),
    onSecondaryContainer: AppColors.textPrimaryLight,
    tertiary: AppColors.inkGreen,
    onTertiary: AppColors.softWhite,
    tertiaryContainer: Color(0xFFD5E8E4),
    onTertiaryContainer: Color(0xFF00473F),
    error: AppColors.inkRed,
    onError: AppColors.softWhite,
    errorContainer: Color(0xFFFFE3DB),
    onErrorContainer: Color(0xFF6B1A0A),
    surface: AppColors.lightSurface,
    onSurface: AppColors.textPrimaryLight,
    onSurfaceVariant: AppColors.textSecondaryLight,
    surfaceContainerLowest: AppColors.lightSurface,
    surfaceContainerLow: Color(0xFFF7F9F8),
    surfaceContainer: AppColors.lightSurfaceSecondary,
    surfaceContainerHigh: Color(0xFFE8ECEA),
    surfaceContainerHighest: AppColors.lightSurfaceTertiary,
    surfaceTint: Colors.transparent,
    outline: AppColors.textMutedLight,
    outlineVariant: AppColors.lightGlassBorder,
    inverseSurface: AppColors.textPrimaryLight,
    onInverseSurface: AppColors.softWhite,
    inversePrimary: AppColors.softWhite,
    shadow: Colors.black,
    scrim: Colors.black,
  );

  static ThemeData get darkTheme =>
      _build(_darkScheme, SemanticColors.dark, StateFieldPalette.dark);

  static ThemeData get lightTheme =>
      _build(_lightScheme, SemanticColors.light, StateFieldPalette.light);

  /// Page ground behind every scaffold (scaffolds stay transparent so the
  /// shell can paint one ground for the whole app).
  static Color groundOf(Brightness brightness) =>
      brightness == Brightness.dark ? AppColors.deepBlack : AppColors.lightBg;

  static ThemeData _build(
    ColorScheme scheme,
    SemanticColors semantic,
    StateFieldPalette fields,
  ) {
    final text = _textTheme(scheme);
    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    );
    const buttonMinSize = Size(64, 56);
    final buttonText = GoogleFonts.schibstedGrotesk(
      fontSize: 17,
      fontWeight: FontWeight.w700,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      brightness: scheme.brightness,
      extensions: [semantic, fields, AppTypography.standard],
      scaffoldBackgroundColor: Colors.transparent,
      canvasColor: scheme.surface,
      textTheme: text,
      fontFamily: GoogleFonts.schibstedGrotesk().fontFamily,
      // Pages are layers laid on top of each other, with an interactive
      // predictive back. iOS keeps its native edge-swipe transition.
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: LayerPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.linux: LayerPageTransitionsBuilder(),
          TargetPlatform.windows: LayerPageTransitionsBuilder(),
          TargetPlatform.fuchsia: LayerPageTransitionsBuilder(),
        },
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: scheme.onSurface,
        centerTitle: false,
        // Its own ground is transparent, which an app bar reads as black and
        // answers with white status icons — invisible on the light theme.
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness:
              scheme.brightness == Brightness.dark
                  ? Brightness.light
                  : Brightness.dark,
          statusBarBrightness: scheme.brightness,
        ),
        titleTextStyle: GoogleFonts.schibstedGrotesk(
          color: scheme.onSurface,
          fontSize: 20,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.2,
        ),
        iconTheme: IconThemeData(color: scheme.onSurface),
        actionsIconTheme: IconThemeData(color: scheme.onSurfaceVariant),
      ),
      cardTheme: CardThemeData(
        color: scheme.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          side: BorderSide(color: scheme.outlineVariant),
        ),
        titleTextStyle: GoogleFonts.schibstedGrotesk(
          color: scheme.onSurface,
          fontSize: 22,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.3,
        ),
        contentTextStyle: GoogleFonts.schibstedGrotesk(
          color: scheme.onSurfaceVariant,
          fontSize: 15,
          height: 1.45,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        modalBackgroundColor: scheme.surface,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        dragHandleColor: scheme.outline,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: GoogleFonts.schibstedGrotesk(
          color: scheme.onInverseSurface,
          fontSize: 15,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        behavior: SnackBarBehavior.floating,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 72,
        indicatorColor: Colors.transparent,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? scheme.primary : scheme.onSurfaceVariant,
            size: 24,
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return GoogleFonts.schibstedGrotesk(
            color: selected ? scheme.primary : scheme.onSurfaceVariant,
            fontSize: 13,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
          );
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainer,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.primary, width: 1.5),
        ),
        labelStyle: GoogleFonts.schibstedGrotesk(
          color: scheme.onSurfaceVariant,
        ),
        hintStyle: GoogleFonts.schibstedGrotesk(color: scheme.outline),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          elevation: 0,
          minimumSize: buttonMinSize,
          shape: buttonShape,
          textStyle: buttonText,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: buttonMinSize,
          shape: buttonShape,
          textStyle: buttonText,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: scheme.onSurface,
          minimumSize: buttonMinSize,
          shape: buttonShape,
          side: BorderSide(color: scheme.outline, width: 1.2),
          textStyle: buttonText,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: scheme.primary,
          textStyle: GoogleFonts.schibstedGrotesk(
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        elevation: 2,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? scheme.onPrimary
              : scheme.outline;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? scheme.primary
              : scheme.surfaceContainerHighest;
        }),
        trackOutlineColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? Colors.transparent
              : scheme.outline;
        }),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.primary,
        linearTrackColor: scheme.surfaceContainerHighest,
        circularTrackColor: Colors.transparent,
      ),
      tabBarTheme: TabBarThemeData(
        indicatorColor: scheme.primary,
        labelColor: scheme.primary,
        unselectedLabelColor: scheme.onSurfaceVariant,
        dividerColor: scheme.outlineVariant,
        labelStyle: GoogleFonts.schibstedGrotesk(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: GoogleFonts.schibstedGrotesk(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: scheme.surfaceContainer,
        selectedColor: scheme.primaryContainer,
        side: BorderSide.none,
        shape: const StadiumBorder(),
        labelStyle: GoogleFonts.schibstedGrotesk(
          color: scheme.onSurface,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: scheme.onSurfaceVariant,
        titleTextStyle: GoogleFonts.schibstedGrotesk(
          color: scheme.onSurface,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
        subtitleTextStyle: GoogleFonts.schibstedGrotesk(
          color: scheme.onSurfaceVariant,
          fontSize: 13,
          height: 1.35,
        ),
      ),
      expansionTileTheme: const ExpansionTileThemeData(
        shape: Border(),
        collapsedShape: Border(),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────
  //  Text Theme — one family (Schibsted Grotesk), sentence case
  // ─────────────────────────────────────────────────────────────────
  static TextTheme _textTheme(ColorScheme scheme) {
    final primaryText = scheme.onSurface;
    final secondaryText = scheme.onSurfaceVariant;
    final mutedText = scheme.outline;

    return TextTheme(
      headlineLarge: GoogleFonts.schibstedGrotesk(
        fontSize: 30,
        fontWeight: FontWeight.w700,
        color: primaryText,
        letterSpacing: -0.3,
        height: 1.15,
      ),
      headlineMedium: GoogleFonts.schibstedGrotesk(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: primaryText,
        height: 1.2,
      ),
      headlineSmall: GoogleFonts.schibstedGrotesk(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: primaryText,
      ),
      titleLarge: GoogleFonts.schibstedGrotesk(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: primaryText,
      ),
      titleMedium: GoogleFonts.schibstedGrotesk(
        fontSize: 17,
        fontWeight: FontWeight.w600,
        color: primaryText,
      ),
      titleSmall: GoogleFonts.schibstedGrotesk(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: primaryText,
      ),
      bodyLarge: GoogleFonts.schibstedGrotesk(
        fontSize: 16,
        color: primaryText,
        height: 1.45,
      ),
      bodyMedium: GoogleFonts.schibstedGrotesk(
        fontSize: 15,
        color: secondaryText,
        height: 1.45,
      ),
      bodySmall: GoogleFonts.schibstedGrotesk(fontSize: 13, color: mutedText),
      labelLarge: GoogleFonts.schibstedGrotesk(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: scheme.primary,
      ),
      labelMedium: GoogleFonts.schibstedGrotesk(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: secondaryText,
      ),
      labelSmall: GoogleFonts.schibstedGrotesk(
        fontSize: AppTypography.minimumSize,
        fontWeight: FontWeight.w600,
        color: mutedText,
      ),
    );
  }
}
