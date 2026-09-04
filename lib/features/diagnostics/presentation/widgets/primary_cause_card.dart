import 'package:flutter/material.dart';
import 'package:torcav/core/theme/semantic_colors.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../domain/entities/diagnosis_evidence.dart';
import '../../domain/entities/diagnosis_result.dart';
import '../../domain/entities/root_cause_category.dart';
import '../extensions/root_cause_labels.dart';

class PrimaryCauseCard extends StatelessWidget {
  const PrimaryCauseCard({super.key, required this.result});

  final DiagnosisResult result;

  @override
  Widget build(BuildContext context) {
    final category = result.primaryCause;
    final palette = category.accent(context.semantic);
    final theme = Theme.of(context);
    final headline = category.title(context.l10n);
    final detail = _detail(context, category);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            palette.withValues(alpha: 0.18),
            palette.withValues(alpha: 0.04),
          ],
        ),
        border: Border.all(color: palette.withValues(alpha: 0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: palette.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                  border: Border.all(color: palette),
                ),
                child: Icon(category.icon, color: palette),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  headline,
                  style: GoogleFonts.orbitron(
                    color: palette,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.1,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            detail,
            style: GoogleFonts.rajdhani(
              color: theme.colorScheme.onSurface,
              fontSize: 14,
              height: 1.45,
            ),
          ),
          if (result.allEvidence.isNotEmpty) ...[
            const SizedBox(height: 14),
            Text(
              _translateMetric(context, result.allEvidence.first),
              style: GoogleFonts.shareTechMono(
                color: palette,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }

  String _translateMetric(BuildContext context, DiagnosisEvidence ev) {
    final l10n = context.l10n;
    if (ev.metricKey == null) return ev.metricLabel;

    final params = ev.metricParams;
    return switch (ev.metricKey) {
      'sdMetricRssi' => l10n.sdMetricRssi(params?['rssi'] ?? 0),
      'sdMetricChannel' => l10n.sdMetricChannel(
        params?['channel'] ?? 0,
        params?['score'] ?? '',
      ),
      'sdMetricBufferbloat' => l10n.sdMetricBufferbloat(
        params?['induced'] ?? '',
        params?['latency'] ?? '',
        params?['loaded'] ?? '',
      ),
      'sdMetricIsp' => l10n.sdMetricIsp(
        params?['download'] ?? '',
        params?['phy'] ?? '',
      ),
      'sdMetricIspNoPhy' => l10n.sdMetricIspNoPhy(params?['download'] ?? ''),
      'sdMetricDns' => l10n.sdMetricDns(
        params?['name'] ?? '',
        params?['latency'] ?? 0,
      ),
      _ => ev.metricLabel,
    };
  }

  String _detail(BuildContext context, RootCauseCategory c) {
    final l10n = context.l10n;
    return switch (c) {
      RootCauseCategory.weakSignal => l10n.primaryCauseWeakSignalDesc,
      RootCauseCategory.crowdedChannel => l10n.primaryCauseCrowdedChannelDesc,
      RootCauseCategory.bufferbloat => l10n.primaryCauseBufferbloatDesc,
      RootCauseCategory.ispSlow => l10n.primaryCauseIspSlowDesc,
      RootCauseCategory.slowDns => l10n.primaryCauseSlowDnsDesc,
      RootCauseCategory.healthy => l10n.primaryCauseHealthyDesc,
    };
  }
}
