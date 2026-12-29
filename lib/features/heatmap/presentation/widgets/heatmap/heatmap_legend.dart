import 'package:flutter/material.dart';

import 'package:torcav/core/extensions/context_extensions.dart';
import 'package:torcav/core/theme/app_typography.dart';
import 'package:torcav/features/heatmap/domain/services/signal_tier.dart';

/// What the map's colours mean, in two words.
class HeatmapLegend extends StatelessWidget {
  const HeatmapLegend({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final style = context.type.bodySmall.copyWith(
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    );
    return Row(
      children: [
        Text(l10n.signalTierWeak, style: style),
        const SizedBox(width: 10),
        Expanded(
          child: Container(
            height: 8,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              gradient: LinearGradient(
                colors: [
                  for (var rssi = -80; rssi <= -55; rssi += 5)
                    signalGradientColor(rssi),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text(l10n.signalTierGood, style: style),
      ],
    );
  }
}
