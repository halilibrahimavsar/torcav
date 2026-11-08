import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/l10n/relative_time.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/semantic_colors.dart';
import '../../../diagnostics/domain/entities/root_cause_category.dart';
import '../../../diagnostics/presentation/extensions/root_cause_labels.dart';
import '../../domain/entities/status_summary.dart';
import 'status_labels.dart';

/// The Status screen's answer: one word, one sentence of why, the evidence,
/// and one thing to do about it.
///
/// The product promise — "30 saniyede durum + tek hamle" — lives here. A
/// score is deliberately absent unless [healthScore] is passed (expert view):
/// a number asks the reader to know where "good" starts, a word does not.
class StatusHeroCard extends StatefulWidget {
  const StatusHeroCard({
    super.key,
    required this.summary,
    required this.onFix,
    required this.onSpeedTest,
    this.healthScore,
    this.asOf,
  });

  final StatusSummary summary;

  /// Opens the fix guide for a cause — the primary one or a minor one.
  final ValueChanged<RootCauseCategory> onFix;

  /// The healthy state's single action.
  final VoidCallback onSpeedTest;

  /// Shown only in the expert view.
  final int? healthScore;

  /// When the newest reading behind the verdict was taken. Shown so a
  /// verdict built on old data can never pass for a live one.
  final DateTime? asOf;

  /// "just now" under a minute, otherwise "12 min ago" and so on.
  static String agoText(AppLocalizations l10n, DateTime at, {DateTime? now}) {
    final elapsed = (now ?? DateTime.now()).difference(at);
    if (elapsed.inSeconds < 60) return l10n.justNow;
    return RelativeTime.format(l10n, at, now: now);
  }

  @override
  State<StatusHeroCard> createState() => _StatusHeroCardState();
}

class _StatusHeroCardState extends State<StatusHeroCard> {
  bool _showOthers = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final s = widget.summary;
    final tone = s.overall.tone;
    final toneColor = context.semantic.of(tone);
    final healthy = s.isConnected && s.cause == RootCauseCategory.healthy;
    final mobile = s.onMobileData ? s.mobile : null;

    final String title;
    final String cause;
    final IconData icon;
    if (s.isConnected) {
      title = s.cause.statusTitle(l10n);
      cause = s.cause.statusCause(l10n);
      icon = s.overall.icon;
    } else if (mobile != null) {
      final network = [
        if (mobile.operatorName != null) mobile.operatorName!,
        if (mobile.generation != null) mobile.generation!,
      ].join(' · ');
      title = l10n.statusTitleMobile;
      cause = l10n.statusBodyMobile(
        network.isEmpty ? l10n.statusMobileNetworkFallback : network,
      );
      icon = Icons.signal_cellular_alt_rounded;
    } else {
      title = l10n.statusTitleDisconnected;
      cause = l10n.statusBodyDisconnected;
      icon = Icons.wifi_off_rounded;
    }
    final evidence = s.causeEvidence?.metricText(l10n);
    final asOf = widget.asOf;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: context.semantic.fillOf(tone),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: toneColor, size: 28),
              ),
              const Spacer(),
              _LevelChip(level: s.overall),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            title,
            style: context.type.hero.copyWith(
              fontSize: 26,
              color: scheme.onSurface,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            cause,
            style: context.type.body.copyWith(
              fontSize: 17,
              fontWeight: FontWeight.w500,
              color: scheme.onSurface,
            ),
          ),
          if (evidence != null && evidence.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              l10n.statusMeasured(evidence),
              style: context.type.bodySmall.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
          if (asOf != null) ...[
            const SizedBox(height: 6),
            Text(
              l10n.statusUpdatedAgo(StatusHeroCard.agoText(l10n, asOf)),
              key: const ValueKey('status-updated-ago'),
              style: context.type.bodySmall.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
          if (widget.healthScore != null) ...[
            const SizedBox(height: 6),
            Text(
              l10n.statusHealthScore(widget.healthScore!),
              style: context.type.bodySmall.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
          if (s.isConnected) ...[
            const SizedBox(height: 16),
            _HeroAction(
              title: healthy ? l10n.statusSpeedTestCta : l10n.statusFixCta,
              subtitle:
                  healthy ? l10n.statusSpeedTestCtaSub : l10n.statusFixCtaSub,
              filled: !healthy,
              onTap: healthy ? widget.onSpeedTest : () => widget.onFix(s.cause),
            ),
          ],
          if (s.isConnected && s.otherIssues.isNotEmpty) ...[
            const SizedBox(height: 6),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton(
                onPressed: () => setState(() => _showOthers = !_showOthers),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                ),
                child: Text(
                  _showOthers
                      ? l10n.statusHideOtherIssues
                      : l10n.statusOtherIssues(s.otherIssues.length),
                ),
              ),
            ),
            if (_showOthers)
              for (final other in s.otherIssues)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: _MinorIssueRow(
                    category: other,
                    onTap: () => widget.onFix(other),
                  ),
                ),
          ],
        ],
      ),
    );
  }
}

class _LevelChip extends StatelessWidget {
  const _LevelChip({required this.level});

  final StatusLevel level;

  @override
  Widget build(BuildContext context) {
    final color = context.semantic.of(level.tone);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: context.semantic.fillOf(level.tone),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        level.word(context.l10n),
        style: context.type.label.copyWith(color: color, fontSize: 14),
      ),
    );
  }
}

class _HeroAction extends StatelessWidget {
  const _HeroAction({
    required this.title,
    required this.subtitle,
    required this.filled,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final bool filled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final fg = filled ? scheme.onPrimary : scheme.primary;
    return Material(
      color: filled ? scheme.primary : Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side:
            filled
                ? BorderSide.none
                : BorderSide(color: scheme.outline, width: 1.2),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 60),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        style: context.type.title.copyWith(color: fg),
                      ),
                      Text(
                        subtitle,
                        style: context.type.bodySmall.copyWith(
                          color: fg.withValues(alpha: 0.85),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Icon(Icons.arrow_forward_rounded, color: fg),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MinorIssueRow extends StatelessWidget {
  const _MinorIssueRow({required this.category, required this.onTap});

  final RootCauseCategory category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surfaceContainer,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.statusTitle(l10n),
                      style: context.type.section.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      category.statusCause(l10n),
                      style: context.type.bodySmall.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Text(
                l10n.statusFixShort,
                style: context.type.label.copyWith(color: scheme.primary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
