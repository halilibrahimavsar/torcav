import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/semantic_colors.dart';
import '../../../security/domain/entities/security_assessment.dart';
import '../../domain/entities/status_summary.dart';
import 'status_labels.dart';

/// Three plain answers under the hero: signal, speed, security.
///
/// Each tile is a word plus a short caption; the expert view swaps the caption
/// for the raw value (dBm, Mbps against the plan) without adding a fourth row.
class StatusTiles extends StatelessWidget {
  const StatusTiles({
    super.key,
    required this.summary,
    required this.onTapSignal,
    required this.onTapSpeed,
    required this.onTapSecurity,
    this.expert = false,
  });

  final StatusSummary summary;
  final VoidCallback onTapSignal;
  final VoidCallback onTapSpeed;
  final VoidCallback onTapSecurity;
  final bool expert;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final signal = summary.signal;
    final speed = summary.speed;
    final security = summary.security;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _Tile(
              icon: Icons.wifi_rounded,
              label: l10n.tileSignal,
              level: signal.level,
              word: _signalWord(l10n, signal.level),
              caption: _signalCaption(l10n, signal),
              onTap: onTapSignal,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _Tile(
              icon: Icons.speed_rounded,
              label: l10n.tileSpeed,
              level: speed.level,
              word: _speedWord(l10n, speed.level),
              caption: _speedCaption(l10n, speed),
              onTap: onTapSpeed,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _Tile(
              icon: Icons.shield_outlined,
              label: l10n.tileSecurity,
              level: security.level,
              word: security.level.word(l10n),
              caption: _securityCaption(l10n, security),
              onTap: onTapSecurity,
            ),
          ),
        ],
      ),
    );
  }

  String _signalWord(AppLocalizations l10n, StatusLevel level) =>
      switch (level) {
        StatusLevel.good => l10n.signalStrong,
        StatusLevel.attention => l10n.signalFair,
        StatusLevel.problem => l10n.signalWeak,
        StatusLevel.unknown => l10n.statusLevelUnknown,
      };

  String _signalCaption(AppLocalizations l10n, SignalReading s) {
    if (expert && s.rssi != null) return '${s.rssi} dBm';
    if (expert && s.qualityPct != null) return '%${s.qualityPct}';
    return switch (s.level) {
      StatusLevel.good => l10n.signalCaptionStrong,
      StatusLevel.attention => l10n.signalCaptionFair,
      StatusLevel.problem => l10n.signalCaptionWeak,
      StatusLevel.unknown => '—',
    };
  }

  String _speedWord(AppLocalizations l10n, StatusLevel level) =>
      switch (level) {
        StatusLevel.good => l10n.speedGood,
        StatusLevel.attention => l10n.speedLow,
        StatusLevel.problem => l10n.speedVeryLow,
        StatusLevel.unknown => l10n.speedNotMeasured,
      };

  String _speedCaption(AppLocalizations l10n, SpeedReading s) {
    final download = s.downloadMbps;
    if (download == null) return l10n.speedCaptionRunTest;
    final mbps = '${download.toStringAsFixed(download < 10 ? 1 : 0)} Mbps';
    if (expert) {
      final plan = s.planMbps;
      return plan == null ? mbps : '$mbps / ${plan.toStringAsFixed(0)}';
    }
    final pct = s.deliveredPct;
    return pct == null ? mbps : l10n.speedCaptionVsPlan(pct);
  }

  String _securityCaption(AppLocalizations l10n, SecurityReading s) {
    if (s.unreadAlerts > 0) return l10n.securityCaptionAlerts(s.unreadAlerts);
    return switch (s.status) {
      SecurityStatus.secure => l10n.securityCaptionNoAlerts,
      SecurityStatus.moderate => l10n.securityCaptionModerate,
      SecurityStatus.atRisk ||
      SecurityStatus.critical => l10n.securityCaptionAtRisk,
      null => l10n.securityCaptionUnknown,
    };
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.icon,
    required this.label,
    required this.level,
    required this.word,
    required this.caption,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final StatusLevel level;
  final String word;
  final String caption;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      label: '$label: $word. $caption',
      excludeSemantics: true,
      child: Material(
        color: scheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: scheme.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 10, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(icon, size: 16, color: scheme.onSurfaceVariant),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.type.label.copyWith(
                          color: scheme.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: context.semantic.of(level.tone),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        word,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: context.type.title.copyWith(
                          color: scheme.onSurface,
                          height: 1.2,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  caption,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.type.caption.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
