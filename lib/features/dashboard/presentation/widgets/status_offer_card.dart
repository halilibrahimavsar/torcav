import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/motion/motion.dart';
import '../../../../core/settings/app_settings.dart';
import '../../../../core/settings/app_settings_store.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../monitoring/presentation/background_watch_enabler.dart';
import '../../../performance/domain/services/scheduled_speed_probe.dart';
import '../../domain/entities/status_summary.dart';

/// The one opt-in the Status screen may suggest, at most one at a time.
enum StatusOffer {
  /// The line looks slower than the plan: twice-daily Wi-Fi-only speed
  /// samples turn one low result into evidence a provider cannot wave away.
  evidenceProbe,

  /// Nothing watches the connection while the app is closed.
  backgroundWatch,
}

/// A single, dismissible suggestion under the Status rows.
///
/// Both features are opt-in by design; they were also invisible — reachable
/// only from Settings, so the "protects you while closed" promise depended on
/// the user finding a switch. Each offer is made once; "Not now" is final.
class StatusOfferCard extends StatelessWidget {
  const StatusOfferCard({
    super.key,
    required this.summary,
    required this.settings,
  });

  final StatusSummary summary;
  final AppSettings settings;

  /// Which offer, if any, fits this moment. Evidence first: it answers the
  /// question the user is looking at right now.
  static StatusOffer? pick(StatusSummary summary, AppSettings settings) {
    // Offline the screen is about getting back online; no upsell of any kind.
    if (!summary.isConnected) return null;
    final speed = summary.speed;
    final belowPlan =
        speed.planMbps != null &&
        (speed.level == StatusLevel.attention ||
            speed.level == StatusLevel.problem);
    if (belowPlan &&
        !settings.scheduledSpeedTestEnabled &&
        !settings.probeOfferDismissed) {
      return StatusOffer.evidenceProbe;
    }
    if (!settings.backgroundMonitoringEnabled &&
        !settings.watchOfferDismissed) {
      return StatusOffer.backgroundWatch;
    }
    return null;
  }

  Future<void> _accept(BuildContext context, StatusOffer offer) async {
    final store = getIt<AppSettingsStore>();
    switch (offer) {
      case StatusOffer.evidenceProbe:
        store.update(store.value.copyWith(scheduledSpeedTestEnabled: true));
        await getIt<ScheduledSpeedProbe>().start();
      case StatusOffer.backgroundWatch:
        await BackgroundWatchEnabler.setEnabled(context, true);
    }
  }

  void _dismiss(StatusOffer offer) {
    final store = getIt<AppSettingsStore>();
    store.update(
      offer == StatusOffer.evidenceProbe
          ? store.value.copyWith(probeOfferDismissed: true)
          : store.value.copyWith(watchOfferDismissed: true),
    );
  }

  @override
  Widget build(BuildContext context) {
    final offer = pick(summary, settings);
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;

    return AnimatedSize(
      duration: Motion.of(context, Motion.medium),
      curve: Motion.standard,
      alignment: Alignment.topCenter,
      child:
          offer == null
              ? const SizedBox(width: double.infinity)
              : Container(
                key: ValueKey(offer),
                margin: const EdgeInsets.only(top: 20),
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 10),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainer,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      offer == StatusOffer.evidenceProbe
                          ? l10n.offerProbeTitle
                          : l10n.offerWatchTitle,
                      style: context.type.title.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      offer == StatusOffer.evidenceProbe
                          ? l10n.offerProbeBody
                          : l10n.offerWatchBody,
                      style: context.type.bodySmall.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 6),
                    OverflowBar(
                      alignment: MainAxisAlignment.end,
                      overflowAlignment: OverflowBarAlignment.end,
                      spacing: 4,
                      children: [
                        TextButton(
                          onPressed: () => _dismiss(offer),
                          child: Text(l10n.notNowLabel),
                        ),
                        TextButton(
                          key: const ValueKey('status-offer-accept'),
                          style: TextButton.styleFrom(
                            backgroundColor: scheme.primary,
                            foregroundColor: scheme.onPrimary,
                            minimumSize: const Size(64, 48),
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            shape: const StadiumBorder(),
                          ),
                          onPressed: () => unawaited(_accept(context, offer)),
                          child: Text(l10n.offerTurnOn),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
    );
  }
}
