import 'package:flutter/material.dart';

/// Download and upload, wherever the speed test draws them.
///
/// Neither is a verdict, so neither borrows a traffic-light tone. The pair
/// keeps its distance for colour-blind readers too (ΔE ≥ 9.5 for protan and
/// deutan vision), and each is always next to its arrow or label.
class SpeedColors {
  const SpeedColors({required this.download, required this.upload});

  factory SpeedColors.of(BuildContext context) {
    final theme = Theme.of(context);
    return SpeedColors(
      download: theme.colorScheme.primary,
      upload: theme.brightness == Brightness.dark ? uploadDark : uploadLight,
    );
  }

  static const uploadLight = Color(0xFFA93A8C);
  static const uploadDark = Color(0xFFE583BF);

  final Color download;
  final Color upload;
}
