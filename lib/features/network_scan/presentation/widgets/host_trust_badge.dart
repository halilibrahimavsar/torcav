import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../domain/entities/host_trust_assessment.dart';
import 'package:torcav/core/theme/app_typography.dart';
import 'package:torcav/core/theme/semantic_colors.dart';

/// Compact pill (green / amber / red) showing a host's trust verdict.
///
/// Tap to expand the reason list in a bottom sheet. Designed to be
/// embedded in `host_device_card.dart` next to the IP / vendor row.
class HostTrustBadge extends StatelessWidget {
  const HostTrustBadge({super.key, required this.assessment});

  final HostTrustAssessment assessment;

  @override
  Widget build(BuildContext context) {
    final palette = context.semantic.of(_tone(assessment.level));
    return InkWell(
      onTap: () => _showDetails(context),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: palette.withValues(alpha: 0.18),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: palette.withValues(alpha: 0.55)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(_icon(assessment.level), size: 12, color: palette),
            const SizedBox(width: 4),
            Text(
              _label(context, assessment.level),
              style: context.type.label.copyWith(
                color: palette,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDetails(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _HostTrustSheet(assessment: assessment),
    );
  }

  SemanticTone _tone(HostTrustLevel l) => switch (l) {
    HostTrustLevel.unchecked => SemanticTone.neutral,
    HostTrustLevel.safe => SemanticTone.good,
    HostTrustLevel.caution => SemanticTone.warning,
    HostTrustLevel.risky => SemanticTone.critical,
  };

  IconData _icon(HostTrustLevel l) => switch (l) {
    HostTrustLevel.unchecked => Icons.help_outline_rounded,
    HostTrustLevel.safe => Icons.verified_user_rounded,
    HostTrustLevel.caution => Icons.shield_outlined,
    HostTrustLevel.risky => Icons.gpp_bad_rounded,
  };

  String _label(BuildContext context, HostTrustLevel l) => switch (l) {
    HostTrustLevel.unchecked => context.l10n.trustLevelUnchecked,
    HostTrustLevel.safe => context.l10n.trustLevelSafe,
    HostTrustLevel.caution => context.l10n.trustLevelCaution,
    HostTrustLevel.risky => context.l10n.trustLevelRisky,
  };
}

class _HostTrustSheet extends StatelessWidget {
  const _HostTrustSheet({required this.assessment});

  final HostTrustAssessment assessment;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DraggableScrollableSheet(
      initialChildSize: 0.55,
      minChildSize: 0.3,
      maxChildSize: 0.85,
      expand: false,
      builder:
          (_, scroll) => Container(
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
            ),
            child: ListView(
              controller: scroll,
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.outlineVariant,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  assessment.level == HostTrustLevel.unchecked
                      ? context.l10n.trustLevelUnchecked
                      : context.l10n.whyIsThisLabel(
                        _levelText(context, assessment.level),
                      ),
                  style: GoogleFonts.schibstedGrotesk(
                    color: theme.colorScheme.primary,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                // A finding's own summary is already the first card below.
                if (assessment.headline != HostTrustHeadline.finding) ...[
                  const SizedBox(height: 8),
                  Text(
                    _headline(context),
                    style: GoogleFonts.schibstedGrotesk(
                      color: theme.colorScheme.onSurface,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      height: 1.35,
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                if (assessment.reasons.isEmpty &&
                    assessment.level != HostTrustLevel.unchecked)
                  Text(
                    context.l10n.noSpecificConcerns,
                    style: GoogleFonts.schibstedGrotesk(
                      color: theme.colorScheme.onSurfaceVariant,
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                for (final reason in assessment.reasons)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerHighest
                            .withValues(alpha: 0.4),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: theme.colorScheme.outlineVariant.withValues(
                            alpha: 0.4,
                          ),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _summary(context, reason),
                            style: GoogleFonts.schibstedGrotesk(
                              color: theme.colorScheme.onSurface,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              height: 1.35,
                            ),
                          ),
                          if (_remediation(context, reason)?.isNotEmpty ??
                              false) ...[
                            const SizedBox(height: 6),
                            Text(
                              context.l10n.whatToDoLabel,
                              style: context.type.label.copyWith(
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _remediation(context, reason)!,
                              style: GoogleFonts.schibstedGrotesk(
                                color: theme.colorScheme.onSurface,
                                fontSize: 13,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
    );
  }

  String _headline(BuildContext context) {
    final l10n = context.l10n;
    return switch (assessment.headline) {
      HostTrustHeadline.routerClean => l10n.trustHeadlineRouterClean,
      HostTrustHeadline.routerUnchecked => l10n.trustHeadlineRouterUnchecked,
      HostTrustHeadline.noRiskyPorts => l10n.trustHeadlineNoRiskyPorts,
      HostTrustHeadline.portsUnchecked => l10n.trustHeadlinePortsUnchecked,
      HostTrustHeadline.unfamiliar => l10n.trustHeadlineUnfamiliar,
      HostTrustHeadline.finding => assessment.reasons.first.summary,
      HostTrustHeadline.multipleIssues => l10n.trustHeadlineMultipleIssues,
      HostTrustHeadline.someWeakSignals => l10n.trustHeadlineSomeWeakSignals,
    };
  }

  String _summary(
    BuildContext context,
    HostTrustReason reason,
  ) => switch (reason.kind) {
    HostTrustReasonKind.finding => reason.summary,
    HostTrustReasonKind.highExposure => context.l10n.trustReasonExposure(
      (reason.score ?? 0).toStringAsFixed(0),
    ),
    HostTrustReasonKind.unfamiliarDevice => context.l10n.trustReasonUnfamiliar,
  };

  String? _remediation(BuildContext context, HostTrustReason reason) =>
      reason.kind == HostTrustReasonKind.unfamiliarDevice
          ? context.l10n.trustReasonUnfamiliarFix
          : reason.remediation;

  String _levelText(BuildContext context, HostTrustLevel l) => switch (l) {
    HostTrustLevel.unchecked => context.l10n.trustLevelUnchecked,
    HostTrustLevel.safe => context.l10n.trustLevelSafe,
    HostTrustLevel.caution => context.l10n.trustLevelCaution,
    HostTrustLevel.risky => context.l10n.trustLevelRisky,
  };
}
