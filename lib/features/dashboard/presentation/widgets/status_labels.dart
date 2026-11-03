import 'package:flutter/material.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/semantic_colors.dart';
import '../../domain/entities/status_summary.dart';

/// How a [StatusLevel] reads and which semantic tone paints it.
extension StatusLevelLabels on StatusLevel {
  String word(AppLocalizations l10n) => switch (this) {
    StatusLevel.good => l10n.statusLevelGood,
    StatusLevel.attention => l10n.statusLevelAttention,
    StatusLevel.problem => l10n.statusLevelProblem,
    StatusLevel.unknown => l10n.statusLevelUnknown,
  };

  SemanticTone get tone => switch (this) {
    StatusLevel.good => SemanticTone.good,
    StatusLevel.attention => SemanticTone.warning,
    StatusLevel.problem => SemanticTone.critical,
    StatusLevel.unknown => SemanticTone.neutral,
  };

  IconData get icon => switch (this) {
    StatusLevel.good => Icons.check_circle_outline_rounded,
    StatusLevel.attention => Icons.error_outline_rounded,
    StatusLevel.problem => Icons.warning_amber_rounded,
    StatusLevel.unknown => Icons.help_outline_rounded,
  };
}
