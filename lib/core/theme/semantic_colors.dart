import 'package:flutter/material.dart';

/// What a measurement *means*, independent of what colour says it.
///
/// Threshold functions return one of these rather than a `Color`, so the same
/// verdict reads the same everywhere and a theme change cannot leave a value
/// painted in a colour that does not exist on the surface behind it.
enum SemanticTone {
  /// Within healthy limits.
  good,

  /// Degraded but usable — worth telling the user about.
  warning,

  /// Breached; the thing the user should act on.
  critical,

  /// Neutral emphasis: a measured fact with no verdict attached.
  info,

  /// Deliberately de-emphasised — unknown, unavailable, not measured.
  neutral,
}

/// Palette for [SemanticTone], defined per theme.
///
/// Every value here clears WCAG AA (4.5:1) against every surface its own theme
/// paints — see `semantic_colors_contrast_test.dart`, which fails the build if
/// one stops doing so. That guarantee is why status colours belong here rather
/// than as raw `AppColors.neon*` constants at the call site: a neon that reads
/// at 14:1 on the dark surface reads at 1.1:1 on the light one.
@immutable
class SemanticColors extends ThemeExtension<SemanticColors> {
  const SemanticColors({
    required this.good,
    required this.warning,
    required this.critical,
    required this.info,
    required this.neutral,
  });

  final Color good;
  final Color warning;
  final Color critical;
  final Color info;
  final Color neutral;

  /// Dark theme. Neon where neon reads, adjusted where it did not: the stock
  /// `neonRed` sits at 4.29:1 on `darkSurfaceLight`, just under the bar.
  static const dark = SemanticColors(
    good: Color(0xFF39FF14),
    warning: Color(0xFFFF6E27),
    critical: Color(0xFFFF5C7A),
    info: Color(0xFF00F5FF),
    neutral: Color(0xFF98A2B3),
  );

  /// Light theme. The `ink*` family was written for exactly this and then
  /// never called; these are its members, darkened where they fell short
  /// (`inkOrange` was 3.49:1, `inkRed` 4.43:1).
  static const light = SemanticColors(
    good: Color(0xFF1B5E20),
    warning: Color(0xFF9A3412),
    critical: Color(0xFF991B1B),
    info: Color(0xFF006064),
    neutral: Color(0xFF4B5563),
  );

  Color of(SemanticTone tone) => switch (tone) {
    SemanticTone.good => good,
    SemanticTone.warning => warning,
    SemanticTone.critical => critical,
    SemanticTone.info => info,
    SemanticTone.neutral => neutral,
  };

  /// Tinted fill for the same tone — chip and tile backgrounds, gauge tracks.
  /// Decorative, so it carries no contrast guarantee of its own; text drawn on
  /// it must still come from [of].
  Color fillOf(SemanticTone tone, {double alpha = 0.12}) =>
      of(tone).withValues(alpha: alpha);

  /// Border tint at the same hue.
  Color borderOf(SemanticTone tone, {double alpha = 0.3}) =>
      of(tone).withValues(alpha: alpha);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SemanticColors &&
          other.good == good &&
          other.warning == warning &&
          other.critical == critical &&
          other.info == info &&
          other.neutral == neutral;

  @override
  int get hashCode => Object.hash(good, warning, critical, info, neutral);

  @override
  SemanticColors copyWith({
    Color? good,
    Color? warning,
    Color? critical,
    Color? info,
    Color? neutral,
  }) {
    return SemanticColors(
      good: good ?? this.good,
      warning: warning ?? this.warning,
      critical: critical ?? this.critical,
      info: info ?? this.info,
      neutral: neutral ?? this.neutral,
    );
  }

  @override
  SemanticColors lerp(ThemeExtension<SemanticColors>? other, double t) {
    if (other is! SemanticColors) return this;
    return SemanticColors(
      good: Color.lerp(good, other.good, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      critical: Color.lerp(critical, other.critical, t)!,
      info: Color.lerp(info, other.info, t)!,
      neutral: Color.lerp(neutral, other.neutral, t)!,
    );
  }
}

extension SemanticColorsContext on BuildContext {
  /// Semantic palette for the active theme.
  ///
  /// Falls back by brightness rather than to a fixed set, so a widget pumped
  /// under a bare [ThemeData] in a test still gets the right side of the
  /// palette instead of silently rendering dark colours on a light ground.
  SemanticColors get semantic {
    final theme = Theme.of(this);
    return theme.extension<SemanticColors>() ??
        (theme.brightness == Brightness.dark
            ? SemanticColors.dark
            : SemanticColors.light);
  }
}
