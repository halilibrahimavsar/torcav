import 'package:flutter/material.dart';

import 'package:torcav/core/extensions/context_extensions.dart';
import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/core/theme/app_typography.dart';
import 'package:torcav/features/heatmap/domain/entities/placement_suggestion.dart';

/// Turns the keys [HeatmapPlacementService] emits into words; the service is
/// language-agnostic by design.
String placementText(AppLocalizations l10n, String key) => switch (key) {
  'placementTooShort' => l10n.placementTooShort,
  'placementTooShortDetail' => l10n.placementTooShortDetail,
  'placementGoodCoverage' => l10n.placementGoodCoverage,
  'placementGoodCoverageDetail' => l10n.placementGoodCoverageDetail,
  'placementRelocate' => l10n.placementRelocate,
  'placementRelocateDetail' => l10n.placementRelocateDetail,
  'placementAddMesh' => l10n.placementAddMesh,
  'placementAddMeshDetail' => l10n.placementAddMeshDetail,
  _ => l10n.placementNoSurvey,
};

/// Under the finished map: the one thing to do about it, what that rests on,
/// and a way out.
class WalkResultPanel extends StatelessWidget {
  const WalkResultPanel({
    super.key,
    required this.suggestion,
    required this.onDone,
  });

  final PlacementSuggestion suggestion;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final detail = suggestion.suggestionKey;
    return SafeArea(
      top: false,
      minimum: EdgeInsets.only(
        bottom: MediaQuery.viewPaddingOf(context).bottom,
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        placementText(l10n, suggestion.headlineKey),
                        style: context.type.hero.copyWith(
                          fontSize: 24,
                          color: scheme.onSurface,
                        ),
                      ),
                    ),
                    if (detail != null) ...[
                      const SizedBox(height: 6),
                      Text(
                        placementText(l10n, detail),
                        style: context.type.body.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                    if (suggestion.totalPoints > 0) ...[
                      const SizedBox(height: 6),
                      Text(
                        l10n.placementDeadZoneCount(
                          suggestion.deadZoneCount,
                          suggestion.totalPoints,
                        ),
                        style: context.type.bodySmall.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              key: const ValueKey('walk-done'),
              onPressed: onDone,
              child: Text(l10n.walkDone),
            ),
          ],
        ),
      ),
    );
  }
}
