import 'package:torcav/core/utils/local_number.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/neon_widgets.dart';
import '../../domain/entities/speed_test_result.dart';
import '../../domain/repositories/speed_test_history_repository.dart';
import 'measured_on_label.dart';
import 'speed_stage/speed_colors.dart';

/// The last ten results, each with where it was measured.
class SpeedTestHistorySection extends StatefulWidget {
  /// Flipping this from false→true triggers a reload (called after a new result).
  final bool refreshKey;
  const SpeedTestHistorySection({super.key, required this.refreshKey});

  @override
  State<SpeedTestHistorySection> createState() =>
      _SpeedTestHistorySectionState();
}

class _SpeedTestHistorySectionState extends State<SpeedTestHistorySection> {
  List<SpeedTestResult> _results = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(SpeedTestHistorySection old) {
    super.didUpdateWidget(old);
    if (widget.refreshKey != old.refreshKey && widget.refreshKey) _load();
  }

  Future<void> _load() async {
    final repo = getIt<SpeedTestHistoryRepository>();
    final results = await repo.getRecent(limit: 10);
    if (mounted) {
      setState(() {
        _results = results;
        _loading = false;
      });
    }
  }

  Future<void> _deleteOne(int id) async {
    await getIt<SpeedTestHistoryRepository>().deleteById(id);
    unawaited(_load());
  }

  Future<void> _deleteAll(BuildContext context) async {
    final l10n = context.l10n;
    final confirm = await showDialog<bool>(
      context: context,
      builder:
          (ctx) => AlertDialog(
            backgroundColor: Theme.of(ctx).colorScheme.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: Text(
              l10n.clearAllHistoryAction,
              style: GoogleFonts.schibstedGrotesk(
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
            content: Text(
              l10n.deleteAllHistoryConfirm,
              style: GoogleFonts.schibstedGrotesk(fontSize: 14),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(l10n.cancel, style: context.type.label),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(
                  l10n.deleteAllAction,
                  style: context.type.label.copyWith(
                    color: Theme.of(ctx).colorScheme.error,
                  ),
                ),
              ),
            ],
          ),
    );
    if (confirm == true) {
      await getIt<SpeedTestHistoryRepository>().deleteAll();
      unawaited(_load());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: NeonSectionHeader(
                label: l10n.speedTestHistory,
                icon: Icons.history_rounded,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
            if (_results.isNotEmpty)
              IconButton(
                icon: Icon(
                  Icons.delete_sweep_rounded,
                  size: 18,
                  color: Theme.of(context).colorScheme.error,
                ),
                tooltip: l10n.clearHistoryTooltip,
                onPressed: () => _deleteAll(context),
              ),
          ],
        ),
        const SizedBox(height: 12),
        if (_loading)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          )
        else if (_results.isEmpty)
          NeonCard(
            glowColor: Theme.of(context).colorScheme.secondary,
            glowIntensity: 0.03,
            padding: const EdgeInsets.all(20),
            child: Center(
              child: Text(
                l10n.noSpeedTestHistory,
                style: GoogleFonts.schibstedGrotesk(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  fontSize: 13,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          )
        else
          ..._results.map(
            (r) => _HistoryRow(
              result: r,
              onDelete: r.id != null ? () => _deleteOne(r.id!) : null,
            ),
          ),
      ],
    );
  }
}

class _HistoryRow extends StatelessWidget {
  final SpeedTestResult result;
  final VoidCallback? onDelete;
  const _HistoryRow({required this.result, this.onDelete});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ts = result.recordedAt;
    final label =
        '${ts.day.toString().padLeft(2, '0')}.${ts.month.toString().padLeft(2, '0')} '
        '${ts.hour.toString().padLeft(2, '0')}:${ts.minute.toString().padLeft(2, '0')}';

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: NeonCard(
        glowColor: scheme.secondary,
        glowIntensity: 0.04,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          children: [
            Icon(
              measuredOnIcon(result.measuredOn),
              size: 16,
              color: scheme.onSurfaceVariant,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    label,
                    style: context.type.label.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    measuredOnLabel(context.l10n, result.measuredOn),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.type.label.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            _Stat('↓', result.downloadMbps, SpeedColors.of(context).download),
            const SizedBox(width: 12),
            _Stat('↑', result.uploadMbps, SpeedColors.of(context).upload),
            const SizedBox(width: 12),
            _Stat('ms', result.latencyMs, scheme.onSurfaceVariant),
            if (onDelete != null) ...[
              IconButton(
                onPressed: onDelete,
                tooltip: context.l10n.deleteEntryTooltip,
                visualDensity: VisualDensity.compact,
                icon: Icon(
                  Icons.delete_outline_rounded,
                  size: 18,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final double value;
  final Color color;
  const _Stat(this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: context.type.label.copyWith(color: color)),
        Text(
          // 0: that figure was not measured.
          value <= 0
              ? '—'
              : value < 1000
              ? value.fixed(1)
              : '${(value / 1000).fixed(1)}G',
          style: context.type.label.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}
