import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../domain/entities/diagnosis_record.dart';
import '../extensions/root_cause_labels.dart';

/// The previous run's verdict, shown on the idle screen.
///
/// A diagnosis costs ~25 seconds and a few hundred megabytes. Someone
/// reopening the page usually wants to know what it said last time, not to
/// pay for that again — so the stored verdict answers first and the button
/// below stays available for a fresh run.
class LastDiagnosisCard extends StatelessWidget {
  const LastDiagnosisCard({super.key, required this.record});

  final DiagnosisRecord record;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final accent = record.primaryCause.accent;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: theme.colorScheme.surface.withValues(alpha: 0.4),
        border: Border.all(color: accent.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                l10n.diagLastRunTitle,
                style: GoogleFonts.orbitron(
                  color: theme.colorScheme.onSurfaceVariant,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.3,
                ),
              ),
              const Spacer(),
              Text(
                _age(l10n, record.recordedAt),
                style: GoogleFonts.rajdhani(
                  color: theme.colorScheme.onSurfaceVariant,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Icon(record.primaryCause.icon, color: accent, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  record.primaryCause.title(l10n),
                  style: GoogleFonts.rajdhani(
                    color: theme.colorScheme.onSurface,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          if (_metrics(l10n).isNotEmpty) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                for (final metric in _metrics(l10n)) _MetricChip(text: metric),
              ],
            ),
          ],
        ],
      ),
    );
  }

  /// Measurements worth restating without reopening the full result — only
  /// the ones the run actually captured.
  List<String> _metrics(AppLocalizations l10n) {
    final out = <String>[];
    if (record.downloadMbps != null) {
      out.add('↓ ${record.downloadMbps!.toStringAsFixed(1)} ${l10n.mbps}');
    }
    if (record.uploadMbps != null && record.uploadMbps! > 0) {
      out.add('↑ ${record.uploadMbps!.toStringAsFixed(1)} ${l10n.mbps}');
    }
    if (record.rssi != null) out.add(l10n.diagFindingSignal(record.rssi!));
    if (record.channel != null && record.neighbourCount != null) {
      out.add(l10n.diagFindingChannel(record.channel!, record.neighbourCount!));
    }
    if (record.dnsName != null && record.dnsLatencyMs != null) {
      out.add(l10n.diagFindingDns(record.dnsName!, record.dnsLatencyMs!));
    }
    return out;
  }

  String _age(AppLocalizations l10n, DateTime at) {
    final elapsed = DateTime.now().difference(at);
    if (elapsed.inHours < 1) {
      return l10n.diagLastRunAgeMinutes(elapsed.inMinutes.clamp(0, 59));
    }
    if (elapsed.inDays < 1) return l10n.diagLastRunAgeHours(elapsed.inHours);
    return l10n.diagLastRunAgeDays(elapsed.inDays);
  }
}

class _MetricChip extends StatelessWidget {
  const _MetricChip({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
      ),
      child: Text(
        text,
        style: GoogleFonts.shareTechMono(
          color: theme.colorScheme.onSurfaceVariant,
          fontSize: 12,
        ),
      ),
    );
  }
}
