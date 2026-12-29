import 'package:flutter/material.dart';

import 'package:torcav/core/extensions/context_extensions.dart';
import 'package:torcav/core/theme/app_typography.dart';

/// Before the first walk: what comes out of it, said once.
class HeatmapIntro extends StatelessWidget {
  const HeatmapIntro({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
      children: [
        Semantics(
          header: true,
          child: Text(
            l10n.heatmapNoSurveyYetTitle,
            style: context.type.display.copyWith(color: scheme.onSurface),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.heatmapNoSurveyYetBody,
          style: context.type.lead.copyWith(color: scheme.onSurfaceVariant),
        ),
      ],
    );
  }
}
