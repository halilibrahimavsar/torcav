import 'package:flutter/material.dart';

import 'package:torcav/core/theme/app_typography.dart';
import 'package:torcav/core/theme/semantic_colors.dart';

/// Severity classifier for [AppNotifier] snackbars. Drives background color,
/// default duration, and icon. Kept as an enum (not a class) so it can be used
/// in switch expressions without boilerplate.
enum NotificationSeverity { error, warning, success, info }

extension NotificationSeverityX on NotificationSeverity {
  SemanticTone get tone => switch (this) {
    NotificationSeverity.error => SemanticTone.critical,
    NotificationSeverity.warning => SemanticTone.warning,
    NotificationSeverity.success => SemanticTone.good,
    NotificationSeverity.info => SemanticTone.info,
  };

  Color backgroundColor(SemanticColors semantic) =>
      semantic.of(tone).withValues(alpha: 0.94);

  /// Whichever of black or white actually reads on [background].
  ///
  /// These snackbars are a *filled* surface, so the pairing that matters is
  /// text against the fill — not fill against the page. White was hard-coded
  /// on every one of them, which put it on the bright neon green and cyan at
  /// 1.36:1 and 1.35:1.
  ///
  /// Measured rather than estimated: `ThemeData.estimateBrightnessForColor`
  /// calls the critical tone a dark background and picks white, which lands
  /// at 3.31:1 — under the bar. Comparing the two candidates directly cannot
  /// be wrong, and costs two luminance calculations.
  static Color foregroundOn(Color background) {
    final luminance = background.computeLuminance();
    final onWhite = 1.05 / (luminance + 0.05);
    final onBlack = (luminance + 0.05) / 0.05;
    return onBlack >= onWhite ? Colors.black : Colors.white;
  }

  Duration defaultDuration() => switch (this) {
    NotificationSeverity.error => const Duration(seconds: 6),
    NotificationSeverity.warning => const Duration(seconds: 4),
    NotificationSeverity.success => const Duration(seconds: 3),
    NotificationSeverity.info => const Duration(seconds: 3),
  };

  IconData icon() => switch (this) {
    NotificationSeverity.error => Icons.error_outline,
    NotificationSeverity.warning => Icons.warning_amber_rounded,
    NotificationSeverity.success => Icons.check_circle_outline,
    NotificationSeverity.info => Icons.info_outline,
  };

  TextStyle textStyle(Color foreground) =>
      AppTypography.standard.bodySmall.copyWith(
        color: foreground,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
      );
}
