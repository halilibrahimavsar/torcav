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
/// One family does the work: Schibsted Grotesk, in sentence case. Hierarchy
/// comes from size and weight — [display] and [lead] carry each main screen's
/// one sentence — not from uppercase and letter-spacing. Only [data] — IPs, MACs, raw readings that
/// line up in a column — keeps a monospace face.
@immutable
class AppTypography extends ThemeExtension<AppTypography> {
  const AppTypography({
    required this.display,
    required this.lead,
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
  /// readable at arm's length.
  static const minimumSize = 12.0;

  /// The one sentence a screen exists to say.
  final TextStyle display;

  /// The line under [display]: what it rests on, what to do.
  final TextStyle lead;

  /// Big numeric statement: a score, a throughput reading.
  final TextStyle hero;

  /// Page and card titles.
  final TextStyle title;

  /// Section headers — sentence case, quieter than [title].
  final TextStyle section;

  /// Short labels: chips, tags, tab captions.
  final TextStyle label;

  /// Default reading size.
  final TextStyle body;

  /// Secondary prose, list sublines.
  final TextStyle bodySmall;

  /// The smallest role there is — timestamps, units, footnotes.
  final TextStyle caption;

  /// Measurements, identifiers, anything that lines up in a column.
  final TextStyle data;

  static TextStyle _face(
    double size,
    FontWeight weight, {
    double? height,
    double? spacing,
  }) => GoogleFonts.schibstedGrotesk(
    fontSize: size,
    fontWeight: weight,
    height: height,
    letterSpacing: spacing,
  );

  /// The scale itself. It does not vary by theme — colour does, size does not
  /// — but it lives as an extension so a widget reaches it the same way it
  /// reaches [SemanticColors], and so a future density setting has somewhere
  /// to go.
  static final standard = AppTypography(
    display: _face(34, FontWeight.w800, height: 1.08, spacing: -0.7),
    lead: _face(17, FontWeight.w400, height: 1.4),
    hero: _face(28, FontWeight.w800, height: 1.12, spacing: -0.5),
    title: _face(18, FontWeight.w700, height: 1.25),
    section: _face(16, FontWeight.w600, height: 1.3),
    label: _face(13, FontWeight.w600, height: 1.3),
    body: _face(16, FontWeight.w400, height: 1.42),
    bodySmall: _face(14, FontWeight.w400, height: 1.4),
    caption: _face(12, FontWeight.w500, height: 1.3),
    data: GoogleFonts.shareTechMono(fontSize: 13),
  );

  /// Every role, for tests and for anything that needs to walk the scale.
  List<TextStyle> get all => [
    display,
    lead,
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
    TextStyle? display,
    TextStyle? lead,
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
      display: display ?? this.display,
      lead: lead ?? this.lead,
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
      display: TextStyle.lerp(display, other.display, t)!,
      lead: TextStyle.lerp(lead, other.lead, t)!,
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
