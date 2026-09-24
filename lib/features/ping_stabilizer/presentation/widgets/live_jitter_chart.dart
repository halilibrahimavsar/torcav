import 'package:flutter/material.dart';

import '../../domain/entities/live_stats.dart';
import 'hud_oscilloscope_chart.dart';

/// Cyberpunk HUD live jitter and latency chart.
///
/// Delegates to hardware-accelerated [HudOscilloscopeChart] while preserving
/// backward-compatible props: [stats], [jitterHistory], [currentJitter], and [baselineJitter].
class LiveJitterChart extends StatelessWidget {
  final LiveStats stats;
  final List<double>? jitterHistory;
  final double? currentJitter;
  final double? baselineJitter;

  const LiveJitterChart({
    super.key,
    required this.stats,
    this.jitterHistory,
    this.currentJitter,
    this.baselineJitter,
  });

  @override
  Widget build(BuildContext context) {
    final values =
        jitterHistory ?? stats.samples.map((s) => s.latencyMs).toList();

    if (values.isEmpty) {
      final scheme = Theme.of(context).colorScheme;
      return SizedBox(
        height: 140,
        child: Center(
          child: Text('—', style: TextStyle(color: scheme.onSurfaceVariant)),
        ),
      );
    }

    final effectiveCurrentJitter =
        currentJitter ?? (stats.samples.isNotEmpty ? stats.ewmaJitterMs : null);

    return HudOscilloscopeChart(
      jitterHistory: values,
      currentJitter: effectiveCurrentJitter,
      baselineJitter: baselineJitter,
    );
  }
}
