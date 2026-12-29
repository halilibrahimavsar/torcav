import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/semantic_colors.dart';
import '../../domain/entities/speed_test_progress.dart';
import '../../domain/services/activity_fit.dart';

/// "What is this enough for?" — the result in things people do, before any
/// figure that needs explaining.
class ActivityFitCard extends StatelessWidget {
  const ActivityFitCard({super.key, required this.result});

  final SpeedTestProgress result;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final fits = const ActivityFitEvaluator().evaluate(result);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.activityFitTitle,
            style: context.type.title.copyWith(color: scheme.onSurface),
          ),
          const SizedBox(height: 6),
          for (final fit in fits) _FitRow(fit: fit),
          const SizedBox(height: 6),
          Text(
            l10n.activityFitNote,
            style: context.type.caption.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _FitRow extends StatelessWidget {
  const _FitRow({required this.fit});

  final ActivityFit fit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final (tone, mark, verdict) = switch (fit.level) {
      FitLevel.good => (
        SemanticTone.good,
        Icons.check_circle_rounded,
        l10n.activityFitGood,
      ),
      FitLevel.limited => (
        SemanticTone.warning,
        Icons.error_rounded,
        l10n.activityFitLimited,
      ),
      FitLevel.poor => (
        SemanticTone.critical,
        Icons.cancel_rounded,
        l10n.activityFitPoor,
      ),
    };
    final reason = _reason(l10n, fit.limit);
    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Icon(_icon(fit.activity), size: 22, color: scheme.onSurfaceVariant),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _name(l10n, fit.activity),
                    style: context.type.section.copyWith(
                      color: scheme.onSurface,
                    ),
                  ),
                  if (reason != null)
                    Text(
                      reason,
                      style: context.type.bodySmall.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(mark, size: 18, color: context.semantic.of(tone)),
            const SizedBox(width: 6),
            Text(
              verdict,
              style: context.type.label.copyWith(color: scheme.onSurface),
            ),
          ],
        ),
      ),
    );
  }

  static IconData _icon(OnlineActivity a) => switch (a) {
    OnlineActivity.video4k => Icons.live_tv_rounded,
    OnlineActivity.videoCall => Icons.videocam_outlined,
    OnlineActivity.gaming => Icons.sports_esports_outlined,
    OnlineActivity.largeFiles => Icons.download_for_offline_outlined,
  };

  static String _name(AppLocalizations l10n, OnlineActivity a) => switch (a) {
    OnlineActivity.video4k => l10n.activityVideo4k,
    OnlineActivity.videoCall => l10n.activityVideoCall,
    OnlineActivity.gaming => l10n.activityGaming,
    OnlineActivity.largeFiles => l10n.activityLargeFiles,
  };

  static String? _reason(AppLocalizations l10n, FitLimit? limit) =>
      switch (limit) {
        null => null,
        FitLimit.download => l10n.fitLimitDownload,
        FitLimit.upload => l10n.fitLimitUpload,
        FitLimit.latency => l10n.fitLimitLatency,
        FitLimit.stability => l10n.fitLimitStability,
      };
}
