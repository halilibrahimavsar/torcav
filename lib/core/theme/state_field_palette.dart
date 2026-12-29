import 'package:flutter/material.dart';

/// What the colour field at the top of a screen says. Not a decoration: the
/// ground colour IS the verdict, readable before any word is.
enum FieldTone {
  /// Measured, and nothing needs doing.
  good,

  /// Works, but something slows it down or needs a look.
  slow,

  /// It does not work.
  off,

  /// Not known: nothing was measured, or there is nothing to measure.
  none,
}

/// One tone's colours. Everything on the field is drawn in these.
@immutable
class FieldColors {
  const FieldColors({
    required this.ground,
    required this.ink,
    required this.muted,
    required this.button,
    required this.onButton,
    required this.chip,
  });

  final Color ground;
  final Color ink;
  final Color muted;
  final Color button;
  final Color onButton;

  /// Translucent fill for the controls sitting on the field.
  final Color chip;

  /// Icons in the system status bar over [ground].
  Brightness get statusBarIcons =>
      ThemeData.estimateBrightnessForColor(ground) == Brightness.dark
          ? Brightness.light
          : Brightness.dark;

  static FieldColors lerp(FieldColors a, FieldColors b, double t) =>
      FieldColors(
        ground: Color.lerp(a.ground, b.ground, t)!,
        ink: Color.lerp(a.ink, b.ink, t)!,
        muted: Color.lerp(a.muted, b.muted, t)!,
        button: Color.lerp(a.button, b.button, t)!,
        onButton: Color.lerp(a.onButton, b.onButton, t)!,
        chip: Color.lerp(a.chip, b.chip, t)!,
      );
}

/// Interpolates between two tones, so a verdict that changes under the
/// user's eyes (a check finishing) reads as one field changing its mind.
class FieldColorsTween extends Tween<FieldColors> {
  FieldColorsTween({super.begin, super.end});

  @override
  FieldColors lerp(double t) => FieldColors.lerp(begin!, end!, t);
}

/// The four fields, per theme. Contrast is checked in
/// `semantic_colors_contrast_test.dart`.
@immutable
class StateFieldPalette extends ThemeExtension<StateFieldPalette> {
  const StateFieldPalette({
    required this.good,
    required this.slow,
    required this.off,
    required this.none,
  });

  final FieldColors good;
  final FieldColors slow;
  final FieldColors off;
  final FieldColors none;

  static const light = StateFieldPalette(
    good: FieldColors(
      ground: Color(0xFF00594F),
      ink: Color(0xFFFFFFFF),
      muted: Color(0xFFCFE8E3),
      button: Color(0xFFFFFFFF),
      onButton: Color(0xFF00473F),
      chip: Color(0x24FFFFFF),
    ),
    slow: FieldColors(
      ground: Color(0xFFFFB83D),
      ink: Color(0xFF1D1600),
      muted: Color(0xFF4A3800),
      button: Color(0xFF1D1600),
      onButton: Color(0xFFFFFFFF),
      chip: Color(0x1A1D1600),
    ),
    off: FieldColors(
      ground: Color(0xFFFF7A5C),
      ink: Color(0xFF250600),
      muted: Color(0xFF4A1508),
      button: Color(0xFF250600),
      onButton: Color(0xFFFFFFFF),
      chip: Color(0x1A250600),
    ),
    none: FieldColors(
      ground: Color(0xFFDBE3DF),
      ink: Color(0xFF14201E),
      muted: Color(0xFF46524F),
      button: Color(0xFF14201E),
      onButton: Color(0xFFFFFFFF),
      chip: Color(0x1414201E),
    ),
  );

  static const dark = StateFieldPalette(
    good: FieldColors(
      ground: Color(0xFF003F38),
      ink: Color(0xFFD9FFF7),
      muted: Color(0xFF9FD0C6),
      button: Color(0xFFD9FFF7),
      onButton: Color(0xFF003F38),
      chip: Color(0x1FD9FFF7),
    ),
    slow: FieldColors(
      ground: Color(0xFF3D2C00),
      ink: Color(0xFFFFD27A),
      muted: Color(0xFFE3C48A),
      button: Color(0xFFFFC24D),
      onButton: Color(0xFF1D1600),
      chip: Color(0x24FFD27A),
    ),
    off: FieldColors(
      ground: Color(0xFF4A1206),
      ink: Color(0xFFFFC9BB),
      muted: Color(0xFFF0A794),
      button: Color(0xFFFF8A6E),
      onButton: Color(0xFF250600),
      chip: Color(0x21FFC9BB),
    ),
    none: FieldColors(
      ground: Color(0xFF222D2B),
      ink: Color(0xFFEEF4F2),
      muted: Color(0xFFA9B7B3),
      button: Color(0xFFEEF4F2),
      onButton: Color(0xFF14201E),
      chip: Color(0x1AEEF4F2),
    ),
  );

  FieldColors of(FieldTone tone) => switch (tone) {
    FieldTone.good => good,
    FieldTone.slow => slow,
    FieldTone.off => off,
    FieldTone.none => none,
  };

  @override
  StateFieldPalette copyWith({
    FieldColors? good,
    FieldColors? slow,
    FieldColors? off,
    FieldColors? none,
  }) => StateFieldPalette(
    good: good ?? this.good,
    slow: slow ?? this.slow,
    off: off ?? this.off,
    none: none ?? this.none,
  );

  @override
  StateFieldPalette lerp(ThemeExtension<StateFieldPalette>? other, double t) {
    if (other is! StateFieldPalette) return this;
    return StateFieldPalette(
      good: FieldColors.lerp(good, other.good, t),
      slow: FieldColors.lerp(slow, other.slow, t),
      off: FieldColors.lerp(off, other.off, t),
      none: FieldColors.lerp(none, other.none, t),
    );
  }
}

extension StateFieldContext on BuildContext {
  /// Field colours for the active theme, by brightness when a test pumps a
  /// bare [ThemeData].
  StateFieldPalette get fields {
    final theme = Theme.of(this);
    return theme.extension<StateFieldPalette>() ??
        (theme.brightness == Brightness.dark
            ? StateFieldPalette.dark
            : StateFieldPalette.light);
  }
}
