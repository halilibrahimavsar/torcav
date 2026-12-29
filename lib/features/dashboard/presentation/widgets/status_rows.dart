import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/l10n/relative_time.dart';
import '../../../../core/theme/semantic_colors.dart';
import '../../../../core/theme/widgets/plain_row.dart';
import '../../../diagnostics/domain/entities/root_cause_category.dart';
import '../../../diagnostics/presentation/extensions/root_cause_labels.dart';
import '../../../security/domain/entities/security_assessment.dart';
import '../../domain/entities/status_summary.dart';
import '../status_wording.dart';
import 'status_labels.dart';

/// The three readings under the field — speed, Wi-Fi signal, security — and
/// any minor issue, folded into one line.
class StatusRows extends StatefulWidget {
  const StatusRows({
    super.key,
    required this.summary,
    required this.onTapSpeed,
    required this.onTapSignal,
    required this.onTapSecurity,
    required this.onFix,
    this.measuring = false,
  });

  final StatusSummary summary;
  final VoidCallback onTapSpeed;
  final VoidCallback? onTapSignal;
  final VoidCallback onTapSecurity;

  /// Opens the guide of a minor issue.
  final ValueChanged<RootCauseCategory> onFix;

  /// A new speed is on its way, so the one shown belongs to the past.
  final bool measuring;

  @override
  State<StatusRows> createState() => _StatusRowsState();
}

class _StatusRowsState extends State<StatusRows> {
  bool _showOthers = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final s = widget.summary;
    final others = s.otherIssues;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _speed(context, l10n, s.speed),
        PlainRow(
          key: const ValueKey('status-row-signal'),
          title:
              s.onMobileData ? l10n.legMobileSignal : l10n.statusRowWifiSignal,
          value: switch (s.signal.level) {
            StatusLevel.good => l10n.signalStrong,
            StatusLevel.attention => l10n.signalFair,
            StatusLevel.problem => l10n.signalWeak,
            StatusLevel.unknown => l10n.legNotChecked,
          },
          subtitle: switch (s.signal.level) {
            // "Strong" needs no second sentence.
            StatusLevel.good || StatusLevel.unknown => null,
            StatusLevel.attention => l10n.signalCaptionFair,
            StatusLevel.problem => l10n.signalCaptionWeak,
          },
          onTap: widget.onTapSignal,
        ),
        PlainRow(
          key: const ValueKey('status-row-security'),
          title: l10n.tileSecurity,
          value: _securityWord(l10n, s.security),
          subtitle: _securitySub(l10n, s.security),
          onTap: widget.onTapSecurity,
        ),
        if (s.isConnected && others.isNotEmpty) ...[
          PlainRow(
            title:
                _showOthers
                    ? l10n.statusHideOtherIssues
                    : l10n.statusOtherIssues(others.length),
            trailing: Icon(
              _showOthers
                  ? Icons.keyboard_arrow_up_rounded
                  : Icons.keyboard_arrow_down_rounded,
            ),
            onTap: () => setState(() => _showOthers = !_showOthers),
          ),
          if (_showOthers)
            for (final other in others)
              PlainRow(
                title: other.statusTitle(l10n),
                subtitle: other.statusCause(l10n),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => widget.onFix(other),
              ),
        ],
      ],
    );
  }

  Widget _speed(BuildContext context, AppLocalizations l10n, SpeedReading r) {
    final mbps = r.downloadMbps;
    final at = r.measuredAt;
    if (mbps == null) {
      return PlainRow(
        key: const ValueKey('status-row-speed'),
        title: l10n.tileSpeed,
        value: l10n.speedNotMeasured,
        subtitle: l10n.statusRowSpeedNotMeasured,
        onTap: widget.onTapSpeed,
      );
    }
    final plan = r.planMbps;
    final when =
        widget.measuring || at == null
            ? l10n.statusRowPreviousResult
            : RelativeTime.format(l10n, at);
    return PlainRow(
      key: const ValueKey('status-row-speed'),
      title: l10n.tileSpeed,
      value: '${StatusWording.mbpsText(mbps)} Mbps',
      below:
          plan == null || r.deliveredPct == null
              ? null
              : _PlanBar(share: r.deliveredPct! / 100, tone: r.level.tone),
      subtitle:
          plan != null
              ? l10n.statusRowSpeedVsPlan(StatusWording.mbpsText(plan), when)
              : l10n.statusRowMeasured(when),
      onTap: widget.onTapSpeed,
    );
  }

  static String _securityWord(AppLocalizations l10n, SecurityReading s) {
    if (s.unreadAlerts > 0) return l10n.securityCaptionAlerts(s.unreadAlerts);
    return switch (s.level) {
      StatusLevel.good => l10n.statusRowNoIssue,
      StatusLevel.attention => l10n.statusLevelAttention,
      StatusLevel.problem => l10n.statusLevelProblem,
      StatusLevel.unknown => l10n.legNotChecked,
    };
  }

  static String? _securitySub(AppLocalizations l10n, SecurityReading s) =>
      switch (s.status) {
        SecurityStatus.secure => l10n.statusRowSecure,
        SecurityStatus.moderate => l10n.securityCaptionModerate,
        SecurityStatus.atRisk ||
        SecurityStatus.critical => l10n.securityCaptionAtRisk,
        null => null,
      };
}

/// Measured speed as a share of the plan: the bar is the plan, the filled
/// part is what arrived.
class _PlanBar extends StatelessWidget {
  const _PlanBar({required this.share, required this.tone});

  final double share;
  final SemanticTone tone;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: SizedBox(
        height: 8,
        child: ColoredBox(
          color: Theme.of(context).colorScheme.surfaceContainer,
          child: FractionallySizedBox(
            alignment: AlignmentDirectional.centerStart,
            widthFactor: share.clamp(0.0, 1.0),
            child: ColoredBox(color: context.semantic.of(tone)),
          ),
        ),
      ),
    );
  }
}
