import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// The app's type scale, as roles rather than sizes.
///
/// Measured before it was written: the interface carried **153 distinct
/// (family, size, weight) combinations across 765 sized calls**, on a scale
/// that ran 7, 7.5, 8, 9, 10, 10.5, 11, 12, 12.5, 13, 13.5, 14 … Nothing in
/// that spread means anything — a 12.5 next to a 13 is not a decision, it is
/// two people guessing. The eight roles below cover what the app actually
/// does, and a widget that reaches past them is making a claim it should
/// justify.
///
/// Two families do the work: Orbitron for anything that labels or titles,
/// Rajdhani for anything that is read. Orbitron is a display face — wide,
/// geometric, usually set uppercase with letter-spacing — so it belongs on
/// short labels and never on a paragraph.
@immutable
class AppTypography extends ThemeExtension<AppTypography> {
  const AppTypography({
    required this.hero,
    required this.title,
    required this.section,
    required this.label,
    required this.body,
    required this.bodySmall,
    required this.caption,
    required this.data,
  });

  /// Nothing smaller than this ships. Below ~12 the app's faces stop being
  /// readable at arm's length — and Orbitron, uppercase and letter-spaced,
  /// stops being text and becomes texture well before that.
  static const minimumSize = 12.0;

  /// Big numeric statement: a score, a throughput reading.
  final TextStyle hero;

  /// Page and card titles.
  final TextStyle title;

  /// Uppercase section headers.
  final TextStyle section;

  /// Short uppercase labels: chips, tags, tab captions.
  final TextStyle label;

  /// Default reading size.
  final TextStyle body;

  /// Secondary prose, list sublines.
  final TextStyle bodySmall;

  /// The smallest role there is — timestamps, units, footnotes.
  final TextStyle caption;

  /// Measurements, identifiers, anything that lines up in a column.
  final TextStyle data;

  static TextStyle _orbitron(double size, FontWeight weight, double spacing) =>
      GoogleFonts.orbitron(
        fontSize: size,
        fontWeight: weight,
        letterSpacing: spacing,
      );

  static TextStyle _rajdhani(double size, FontWeight weight, double height) =>
      GoogleFonts.rajdhani(fontSize: size, fontWeight: weight, height: height);

  /// The scale itself. It does not vary by theme — colour does, size does not
  /// — but it lives as an extension so a widget reaches it the same way it
  /// reaches [SemanticColors], and so a future density setting has somewhere
  /// to go.
  static final standard = AppTypography(
    hero: _orbitron(28, FontWeight.w900, -0.5),
    title: _orbitron(16, FontWeight.w700, 1.2),
    section: _orbitron(13, FontWeight.w700, 1.3),
    label: _orbitron(12, FontWeight.w700, 1.1),
    body: _rajdhani(15, FontWeight.w500, 1.4),
    bodySmall: _rajdhani(13, FontWeight.w500, 1.4),
    caption: _rajdhani(12, FontWeight.w600, 1.3),
    data: GoogleFonts.shareTechMono(fontSize: 13),
  );

  /// Every role, for tests and for anything that needs to walk the scale.
  List<TextStyle> get all => [
    hero,
    title,
    section,
    label,
    body,
    bodySmall,
    caption,
    data,
  ];

  @override
  AppTypography copyWith({
    TextStyle? hero,
    TextStyle? title,
    TextStyle? section,
    TextStyle? label,
    TextStyle? body,
    TextStyle? bodySmall,
    TextStyle? caption,
    TextStyle? data,
  }) {
    return AppTypography(
      hero: hero ?? this.hero,
      title: title ?? this.title,
      section: section ?? this.section,
      label: label ?? this.label,
      body: body ?? this.body,
      bodySmall: bodySmall ?? this.bodySmall,
      caption: caption ?? this.caption,
      data: data ?? this.data,
    );
  }

  @override
  AppTypography lerp(ThemeExtension<AppTypography>? other, double t) {
    if (other is! AppTypography) return this;
    return AppTypography(
      hero: TextStyle.lerp(hero, other.hero, t)!,
      title: TextStyle.lerp(title, other.title, t)!,
      section: TextStyle.lerp(section, other.section, t)!,
      label: TextStyle.lerp(label, other.label, t)!,
      body: TextStyle.lerp(body, other.body, t)!,
      bodySmall: TextStyle.lerp(bodySmall, other.bodySmall, t)!,
      caption: TextStyle.lerp(caption, other.caption, t)!,
      data: TextStyle.lerp(data, other.data, t)!,
    );
  }
}

extension AppTypographyContext on BuildContext {
  /// The active type scale.
  AppTypography get type =>
      Theme.of(this).extension<AppTypography>() ?? AppTypography.standard;
}
