import 'package:torcav/core/utils/local_number.dart';
import 'package:flutter/material.dart';

import '../../../../../core/extensions/context_extensions.dart';
import '../../../../../core/motion/motion.dart';
import '../../../../../core/theme/app_typography.dart';
import '../../../domain/entities/speed_test_progress.dart';
import 'speed_colors.dart';

/// The three measurements of a run, in order: what is done, what is running
/// and what is still to come — with each result landing where it stays.
class SpeedLegs extends StatelessWidget {
  const SpeedLegs({super.key, required this.progress});

  final SpeedTestProgress progress;

  /// How far [leg] has come, 0..1.
  double _fill(SpeedTestPhase leg) {
    final phase = progress.phase;
    if (phase == SpeedTestPhase.idle || phase.index < leg.index) return 0;
    if (phase == leg) return progress.phaseProgress.clamp(0.0, 1.0);
    return 1;
  }

  /// The leg's result, once it has one.
  String? _result(SpeedTestPhase leg, double value, String unit, int digits) {
    if (progress.phase.index <= leg.index || value <= 0) return null;
    return '${value.fixed(value >= 100 ? 0 : digits)} $unit';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = SpeedColors.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _Leg(
            icon: Icons.sync_alt_rounded,
            label: l10n.latencyLabel,
            color: scheme.onSurfaceVariant,
            fill: _fill(SpeedTestPhase.latency),
            result: _result(
              SpeedTestPhase.latency,
              progress.latencyMs,
              'ms',
              0,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _Leg(
            icon: Icons.arrow_downward_rounded,
            label: l10n.downloadLabel,
            color: colors.download,
            fill: _fill(SpeedTestPhase.download),
            result: _result(
              SpeedTestPhase.download,
              progress.downloadMbps,
              l10n.mbps,
              1,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _Leg(
            icon: Icons.arrow_upward_rounded,
            label: l10n.uploadLabel,
            color: colors.upload,
            fill: _fill(SpeedTestPhase.upload),
            result: _result(
              SpeedTestPhase.upload,
              progress.uploadMbps,
              l10n.mbps,
              1,
            ),
          ),
        ),
      ],
    );
  }
}

class _Leg extends StatelessWidget {
  const _Leg({
    required this.icon,
    required this.label,
    required this.color,
    required this.fill,
    required this.result,
  });

  final IconData icon;
  final String label;
  final Color color;
  final double fill;
  final String? result;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: SizedBox(
              height: 4,
              child: ColoredBox(
                color: scheme.onSurface.withValues(alpha: 0.08),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(end: fill),
                  duration: Motion.of(
                    context,
                    const Duration(milliseconds: 220),
                  ),
                  builder:
                      (context, value, child) => FractionallySizedBox(
                        alignment: AlignmentDirectional.centerStart,
                        widthFactor: value,
                        child: child,
                      ),
                  child: ColoredBox(color: color),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(icon, size: 14, color: color),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.type.caption.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          // The figure drops in from the dial above and settles here.
          AnimatedSwitcher(
            duration: Motion.of(context, Motion.pageEnter),
            switchInCurve: Motion.enter,
            layoutBuilder:
                (current, previous) => Stack(
                  alignment: AlignmentDirectional.centerStart,
                  children: [...previous, if (current != null) current],
                ),
            transitionBuilder:
                (child, animation) => FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween(
                      begin: const Offset(0, -0.9),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  ),
                ),
            child: FittedBox(
              key: ValueKey(result),
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                result ?? '–',
                maxLines: 1,
                style: context.type.title.copyWith(
                  color:
                      result == null
                          ? scheme.onSurfaceVariant
                          : scheme.onSurface,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
