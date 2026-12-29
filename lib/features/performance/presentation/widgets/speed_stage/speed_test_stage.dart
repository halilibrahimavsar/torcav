import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../core/motion/motion.dart';
import '../../../domain/entities/speed_test_progress.dart';
import 'speed_dial.dart';
import 'speed_legs.dart';
import 'speed_ribbon.dart';
import 'speed_trace.dart';

/// Everything a running speed test shows: dial, curve and the three legs.
///
/// Used wherever a test runs — the speed page and the one-button check — so
/// a measurement always looks like the same thing happening.
class SpeedTestStage extends StatefulWidget {
  const SpeedTestStage({
    super.key,
    required this.progress,
    this.planMbps,
    this.onStart,
    this.maxDialSize = 340,
  });

  final SpeedTestProgress progress;
  final double? planMbps;

  /// Starts a test from the dial while it is idle.
  final VoidCallback? onStart;

  final double maxDialSize;

  @override
  State<SpeedTestStage> createState() => _SpeedTestStageState();
}

class _SpeedTestStageState extends State<SpeedTestStage> {
  late SpeedTrace _trace = const SpeedTrace().following(widget.progress);

  @override
  void didUpdateWidget(SpeedTestStage old) {
    super.didUpdateWidget(old);
    if (widget.progress == old.progress) return;
    _trace = _trace.following(widget.progress);
    _feedback(old.progress.phase, widget.progress.phase);
  }

  /// A light tick as each leg starts, a firmer one at the end: the result
  /// can be felt with the phone lying on the table.
  void _feedback(SpeedTestPhase before, SpeedTestPhase after) {
    if (before == after) return;
    switch (after) {
      case SpeedTestPhase.idle:
        break;
      case SpeedTestPhase.latency:
      case SpeedTestPhase.download:
      case SpeedTestPhase.upload:
        HapticFeedback.selectionClick();
      case SpeedTestPhase.done:
        HapticFeedback.mediumImpact();
    }
  }

  @override
  Widget build(BuildContext context) {
    final idle = widget.progress.phase == SpeedTestPhase.idle;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SpeedDial(
          progress: widget.progress,
          planMbps: widget.planMbps,
          onStart: widget.onStart,
          maxSize: widget.maxDialSize,
        ),
        AnimatedSize(
          duration: Motion.of(context, Motion.medium),
          curve: Motion.standard,
          alignment: Alignment.topCenter,
          child:
              idle
                  ? const SizedBox(width: double.infinity)
                  : Column(
                    children: [
                      SpeedLegs(progress: widget.progress),
                      if (!_trace.isEmpty) ...[
                        const SizedBox(height: 16),
                        SpeedRibbon(trace: _trace),
                      ],
                    ],
                  ),
        ),
      ],
    );
  }
}
