import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/neon_widgets.dart';
import '../../../../core/theme/semantic_colors.dart';
import '../../domain/entities/link_check.dart';
import '../../domain/entities/play_session.dart';
import '../../domain/services/link_advisor.dart';
import 'play_session_texts.dart';

/// What the check found, when it is worth a word before starting.
class LinkAdviceView extends StatelessWidget {
  const LinkAdviceView({
    super.key,
    required this.advice,
    required this.onStartAnyway,
    required this.onRetry,
    required this.onOpenPanel,
    this.onPause,
  });

  final LinkAdvice advice;
  final VoidCallback onStartAnyway;
  final VoidCallback onRetry;
  final VoidCallback onOpenPanel;

  /// Turns pausing on and starts over; null when it cannot be used.
  final VoidCallback? onPause;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final offline = advice.verdict == LinkVerdict.offline;
    final pause = advice.phoneBusy ? onPause : null;
    final (title, body) = switch (advice.verdict) {
      LinkVerdict.wifiUnsteady => (
        l10n.playWifiUnsteadyTitle,
        l10n.playWifiUnsteadyBody,
      ),
      LinkVerdict.lineUnsteady => (
        l10n.playLineUnsteadyTitle,
        l10n.playLineUnsteadyBody,
      ),
      LinkVerdict.mobileUnsteady => (
        l10n.playMobileUnsteadyTitle,
        l10n.playMobileUnsteadyBody,
      ),
      LinkVerdict.offline => (l10n.playOfflineTitle, l10n.playOfflineBody),
      LinkVerdict.steady => (l10n.playHudSteady, ''),
    };
    // One thing to do: the measured better link, else the band, else what
    // the cause itself asks for.
    final step =
        pause != null
            ? l10n.playPhoneBusyBody
            : advice.mobileIsSteadier
            ? l10n.playMobileBetter
            : advice.moveTo5Ghz
            ? l10n.playMoveTo5Ghz
            : body;
    final toPanel = advice.mobileIsSteadier || advice.moveTo5Ghz || offline;
    return Column(
      key: ValueKey('play-advice-${advice.verdict.name}'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              offline ? Icons.public_off_rounded : Icons.info_outline_rounded,
              color: context.semantic.warning,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                pause != null ? l10n.playPhoneBusyTitle : title,
                style: context.type.section,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(step, style: context.type.body),
        const SizedBox(height: 14),
        FilledButton(
          onPressed: pause ?? (toPanel ? onOpenPanel : onRetry),
          child: Text(
            pause != null
                ? l10n.playPauseTitle
                : toPanel
                ? l10n.playOpenPanel
                : l10n.retry,
          ),
        ),
        const SizedBox(height: 8),
        if (toPanel || pause != null)
          OutlinedButton(onPressed: onRetry, child: Text(l10n.retry)),
        if (!offline)
          TextButton(
            key: const ValueKey('play-start-anyway'),
            onPressed: onStartAnyway,
            child: Text(l10n.playStartAnyway),
          ),
      ],
    );
  }
}

/// The session as it runs, for when the user comes back to Torcav.
class PlayRunningView extends StatelessWidget {
  const PlayRunningView({super.key, required this.live, required this.onStop});

  final PlaySessionLive live;
  final VoidCallback onStop;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semantic;
    final scheme = Theme.of(context).colorScheme;
    final latency = live.latencyMs;
    final headline =
        live.offline
            ? l10n.stabilizerHudOffline
            : latency == null
            ? l10n.stabilizerHudMeasuring
            : '${latency.round()} ms';
    return Column(
      key: const ValueKey('play-running'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.playRunningFor(live.appLabel), style: context.type.section),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(headline, style: context.type.hero.copyWith()),
            const SizedBox(width: 12),
            if (!live.offline && latency != null)
              Expanded(
                child: Text(
                  lagSideLabel(l10n, live.side),
                  style: context.type.label.copyWith(
                    color: live.side == null ? semantic.good : semantic.warning,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 10),
        _Fact(
          icon: Icons.pause_circle_outline_rounded,
          text:
              live.pausedCount > 0
                  ? l10n.playPausedCount('${live.pausedCount}')
                  : l10n.playNothingPaused,
        ),
        if (live.onWifi)
          _Fact(
            icon: Icons.wifi_rounded,
            text:
                live.lowLatency
                    ? l10n.playRadioAwake
                    : l10n.playRadioNeedsWindow,
            color: live.lowLatency ? null : scheme.onSurfaceVariant,
          ),
        const SizedBox(height: 14),
        FilledButton(
          key: const ValueKey('play-stop'),
          onPressed: onStop,
          child: Text(l10n.playFinish),
        ),
      ],
    );
  }
}

/// How the last session went, and the one thing that would help the next.
class LastSessionCard extends StatelessWidget {
  const LastSessionCard({super.key, required this.session, this.check});

  final PlaySessionSummary session;

  /// The check this session started with, if it was made on this visit.
  final LinkCheck? check;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final median = session.medianMs;
    final minutes = session.length.inMinutes.clamp(1, 1 << 20);
    final text = switch (const SessionReviewer().review(session)) {
      SessionVerdict.calm => l10n.playReviewCalm,
      SessionVerdict.wifi => l10n.playReviewWifi,
      SessionVerdict.line => l10n.playReviewLine,
      SessionVerdict.mobile => l10n.playReviewMobile,
      SessionVerdict.mixed => l10n.playReviewMixed,
    };
    final measured = check;
    final gain =
        measured == null ? null : const LinkAdvisor().radioGain(measured);
    final compared = measured != null && measured.modemAwake.answered > 0;
    return NeonCard(
      child: Column(
        key: const ValueKey('play-last-session'),
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.playLastTitle, style: context.type.section),
          const SizedBox(height: 4),
          Text(
            [
              l10n.playLastLength(session.appLabel, '$minutes'),
              if (median != null) l10n.playLastPing('${median.round()}'),
              l10n.playLastSpikes('${session.totalSpikes}'),
            ].join(' · '),
            style: context.type.bodySmall.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 10),
          Text(text, style: context.type.body),
          if (compared) ...[
            const SizedBox(height: 8),
            Text(
              gain == null
                  ? l10n.playRadioNoGain
                  : l10n.playRadioGain(
                    '${gain.before.round()}',
                    '${gain.after.round()}',
                  ),
              style: context.type.bodySmall.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// What a session does and what no app on a phone can do.
class PlayLimits extends StatelessWidget {
  const PlayLimits({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final semantic = context.semantic;
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    return Column(
      children: [
        for (final text in [
          l10n.playCanRadio,
          l10n.playCanPause,
          l10n.playCanTell,
        ])
          _Fact(icon: Icons.check_rounded, text: text, color: semantic.good),
        for (final text in [l10n.playCannotDistance, l10n.playCannotOthers])
          _Fact(icon: Icons.close_rounded, text: text, color: muted),
      ],
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({required this.icon, required this.text, this.color});

  final IconData icon;
  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: color ?? scheme.primary),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: context.type.bodySmall)),
        ],
      ),
    );
  }
}
