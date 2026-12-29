import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:torcav/core/extensions/context_extensions.dart';
import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/core/platform/screen_awake.dart';
import 'package:torcav/core/theme/app_typography.dart';
import 'package:torcav/features/heatmap/domain/entities/survey_gate.dart';
import 'package:torcav/features/heatmap/domain/services/signal_tier.dart';
import 'package:torcav/features/heatmap/domain/services/survey_guidance_service.dart';
import 'package:torcav/features/heatmap/presentation/bloc/heatmap_bloc.dart';
import 'package:torcav/features/heatmap/presentation/signal_tier_label.dart';
import 'package:torcav/features/heatmap/presentation/widgets/heatmap_canvas.dart';

/// While walking: what to do now, the map growing with every step, how the
/// signal is here, and one button to finish.
class WalkView extends StatefulWidget {
  const WalkView({super.key, required this.onFinish});

  final VoidCallback onFinish;

  @override
  State<WalkView> createState() => _WalkViewState();
}

class _WalkViewState extends State<WalkView> {
  @override
  void initState() {
    super.initState();
    unawaited(ScreenAwake.keepOn(true));
  }

  @override
  void dispose() {
    unawaited(ScreenAwake.keepOn(false));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      minimum: EdgeInsets.only(
        bottom: MediaQuery.viewPaddingOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _Instruction(),
          const Expanded(child: _MapSoFar()),
          _SignalHere(onFinish: widget.onFinish),
        ],
      ),
    );
  }
}

/// The sentence for this moment. Said about the walk, never as a direction:
/// the app knows which side of its own map is empty, not which way you face.
(String, String?) walkInstruction(
  AppLocalizations l10n, {
  required SurveyGate gate,
  required SurveyStage stage,
  required bool hasTarget,
}) => switch (gate) {
  SurveyGate.noConnectedBssid => (
    l10n.walkPausedTitle,
    hasTarget ? l10n.walkOtherAccessPoint : l10n.measurementLockNoWifi,
  ),
  SurveyGate.staleSignal => (l10n.walkWaitingTitle, l10n.walkWaitingBody),
  // Still being recorded: this is the place the walk was looking for.
  SurveyGate.weakSignal => (l10n.walkNoSignalTitle, l10n.walkNoSignalBody),
  SurveyGate.none => switch (stage) {
    SurveyStage.idle ||
    SurveyStage.calibration => (l10n.walkStartTitle, l10n.walkStartBody),
    SurveyStage.coverageSweep => (l10n.walkSweepTitle, null),
    SurveyStage.weakZoneReview => (l10n.walkWeakTitle, l10n.walkWeakBody),
    SurveyStage.wrapUp ||
    SurveyStage.review => (l10n.walkEnoughTitle, l10n.walkEnoughBody),
  },
};

class _Instruction extends StatelessWidget {
  const _Instruction();

  static const _guidance = SurveyGuidanceService();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return BlocSelector<
      HeatmapBloc,
      HeatmapState,
      ({SurveyGate gate, SurveyStage stage, bool hasTarget})
    >(
      selector:
          (s) => (
            gate: s.surveyGate,
            stage:
                _guidance
                    .analyze(
                      points: s.currentSession?.points ?? const [],
                      isRecording: s.isRecording,
                      currentRssi: s.currentRssi,
                      surveyGate: s.surveyGate,
                      lastSignalAt: s.lastSignalAt,
                      currentSignalStdDev: s.lastSignalStdDev,
                      currentX: s.currentPosition?.dx,
                      currentY: s.currentPosition?.dy,
                    )
                    .stage,
            hasTarget: s.targetBssid != null,
          ),
      builder: (context, now) {
        final (title, body) = walkInstruction(
          context.l10n,
          gate: now.gate,
          stage: now.stage,
          hasTarget: now.hasTarget,
        );
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 8, 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Semantics(
                  liveRegion: true,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 8, bottom: 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: context.type.title.copyWith(
                            color: scheme.onSurface,
                          ),
                        ),
                        if (body != null) ...[
                          const SizedBox(height: 2),
                          Text(
                            body,
                            style: context.type.bodySmall.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
              IconButton(
                key: const ValueKey('walk-leave'),
                icon: const Icon(Icons.close_rounded),
                tooltip: context.l10n.walkLeaveTooltip,
                // The page asks before throwing the walk away.
                onPressed: () => Navigator.of(context).maybePop(),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MapSoFar extends StatelessWidget {
  const _MapSoFar();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HeatmapBloc, HeatmapState>(
      buildWhen:
          (a, b) =>
              a.currentSession != b.currentSession ||
              a.currentPosition != b.currentPosition,
      builder: (context, state) {
        final session = state.currentSession;
        if (session == null || session.points.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                context.l10n.walkMapEmpty,
                textAlign: TextAlign.center,
                style: context.type.body.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          );
        }
        // Drawn to fit by itself; a finger on it while walking is an accident.
        return AbsorbPointer(
          child: HeatmapCanvas(
            session: session,
            showPath: true,
            showControls: false,
            currentPosition: state.currentPosition,
            padding: const EdgeInsets.all(24),
          ),
        );
      },
    );
  }
}

class _SignalHere extends StatelessWidget {
  const _SignalHere({required this.onFinish});

  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return BlocSelector<HeatmapBloc, HeatmapState, ({int? rssi, int points})>(
      selector:
          (s) => (
            rssi: s.currentRssi,
            points: s.currentSession?.points.length ?? 0,
          ),
      builder: (context, now) {
        final rssi = now.rssi;
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.walkSignalHere,
                      style: context.type.section.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    rssi == null ? '-' : signalTierFor(rssi).label(l10n),
                    style: context.type.title.copyWith(
                      color: scheme.onSurface,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                l10n.walkRecorded(now.points),
                style: context.type.bodySmall.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 14),
              FilledButton(
                key: const ValueKey('walk-finish'),
                // Nothing recorded yet is nothing to show.
                onPressed: now.points == 0 ? null : onFinish,
                child: Text(l10n.walkFinish),
              ),
            ],
          ),
        );
      },
    );
  }
}
