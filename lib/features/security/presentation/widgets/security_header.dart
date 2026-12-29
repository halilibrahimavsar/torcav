import 'package:flutter/material.dart';
import 'package:torcav/core/theme/neon_widgets.dart';
import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/features/security/domain/entities/security_event.dart'
    as domain_event;
import '../bloc/security_bloc.dart';
import 'package:torcav/core/theme/app_typography.dart';
import 'package:torcav/core/theme/semantic_colors.dart';

/// The security center's answer, in the Status screen's words: one verdict,
/// one sentence, the score as a detail.
///
/// This was a radar with "shield integrity: critical" — the calm design has
/// no HUD, and a home user reading "critical" next to "All good" on the
/// Status screen had no way to know which to believe.
class SecurityCenterBentoHeader extends StatelessWidget {
  final SecurityState state;

  const SecurityCenterBentoHeader({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;

    final loaded = state is SecurityLoaded ? state as SecurityLoaded : null;
    final loading = state is SecurityLoading;
    final score = loaded?.overallScore;
    final alerts = loaded?.recentEvents.length ?? 0;
    final hasCritical =
        loaded?.recentEvents.any(
          (e) => e.severity == domain_event.SecurityEventSeverity.critical,
        ) ??
        false;

    final SemanticTone tone;
    final String title;
    final String word;
    if (loading) {
      tone = SemanticTone.neutral;
      title = l10n.securityCalmChecking;
      word = l10n.statusLevelUnknown;
    } else if (hasCritical) {
      tone = SemanticTone.critical;
      title = l10n.securityCalmCritical;
      word = l10n.statusLevelProblem;
    } else if (score == null) {
      tone = SemanticTone.neutral;
      title = l10n.securityNotCheckedTitle;
      word = l10n.statusLevelUnknown;
    } else if (score >= 85) {
      tone = SemanticTone.good;
      title = l10n.securityCalmSecure;
      word = l10n.statusLevelGood;
    } else {
      tone = SemanticTone.warning;
      title = l10n.securityCalmAttention;
      word = l10n.statusLevelAttention;
    }
    final toneColor = context.semantic.of(tone);

    return StaggeredEntry(
      delay: const Duration(milliseconds: 50),
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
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
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: context.semantic.fillOf(tone),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  // One shield in every state; the colour and the words
                  // carry the verdict (the alert banners own the warning
                  // icons below).
                  child: Icon(Icons.shield_outlined, color: toneColor),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: context.semantic.fillOf(tone),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    word,
                    style: context.type.label.copyWith(color: toneColor),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              title,
              style: context.type.hero.copyWith(
                fontSize: 22,
                color: scheme.onSurface,
              ),
            ),
            const SizedBox(height: 6),
            if (loading)
              const Padding(
                padding: EdgeInsets.only(top: 6),
                child: LinearProgressIndicator(),
              )
            else
              Text(
                score == null
                    ? l10n.securityNotCheckedBody
                    : l10n.securityCalmSummary(score, alerts),
                key: const ValueKey('security-header-summary'),
                style: context.type.body.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
