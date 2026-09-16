import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/neon_widgets.dart';
import '../../../../core/theme/semantic_colors.dart';
import '../../domain/entities/call_health_result.dart';
import '../../domain/entities/nat_type.dart';
import '../bloc/call_health_cubit.dart';
import '../bloc/call_health_state.dart';
import '../bloc/ping_stabilizer_cubit.dart';
import '../bloc/ping_stabilizer_state.dart';

/// Interactive pre-call diagnostics widget evaluating ITU-T G.107 MOS score,
/// STUN NAT traversal suitability, and real-time media jitter.
class CallHealthCard extends StatelessWidget {
  const CallHealthCard({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return BlocBuilder<CallHealthCubit, CallHealthState>(
      builder: (context, state) {
        Color glow = scheme.secondary;
        if (state is CallHealthSuccess) {
          glow = _ratingColor(context, state.result.rating);
        } else if (state is CallHealthFailure) {
          glow = scheme.error;
        }

        return NeonCard(
          glowColor: glow,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Header(state: state),
              const SizedBox(height: 12),
              switch (state) {
                CallHealthInitial() => const _InitialView(),
                CallHealthTesting() => const _TestingView(),
                CallHealthFailure(:final failure) => _FailureView(
                  message: failure.message,
                ),
                CallHealthSuccess(:final result) => _SuccessView(
                  result: result,
                ),
              },
            ],
          ),
        );
      },
    );
  }

  Color _ratingColor(BuildContext context, CallQualityRating rating) {
    return switch (rating) {
      CallQualityRating.excellent => context.semantic.good,
      CallQualityRating.good => Theme.of(context).colorScheme.primary,
      CallQualityRating.fair => context.semantic.warning,
      CallQualityRating.poor ||
      CallQualityRating.bad => context.semantic.critical,
    };
  }
}

class _Header extends StatelessWidget {
  final CallHealthState state;

  const _Header({required this.state});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isTesting = state is CallHealthTesting;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.health_and_safety_rounded,
                size: 20,
                color: scheme.secondary,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  context.l10n.callHealthTitle,
                  style: GoogleFonts.orbitron(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                    color: scheme.onSurface,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        if (state is! CallHealthInitial) ...[
          const SizedBox(width: 8),
          Flexible(
            child: FilledButton.tonalIcon(
              onPressed:
                  isTesting
                      ? null
                      : () => context.read<CallHealthCubit>().runAssessment(),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              icon:
                  isTesting
                      ? SizedBox(
                        width: 12,
                        height: 12,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: scheme.onSecondaryContainer,
                        ),
                      )
                      : const Icon(Icons.refresh_rounded, size: 14),
              label: Text(
                context.l10n.callHealthRunTest,
                style: GoogleFonts.rajdhani(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _InitialView extends StatelessWidget {
  const _InitialView();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.callHealthSubtitle,
          style: GoogleFonts.rajdhani(
            fontSize: 13,
            color: scheme.onSurfaceVariant,
            height: 1.3,
          ),
        ),
        const SizedBox(height: 12),
        Align(
          alignment: Alignment.centerRight,
          child: FilledButton.icon(
            onPressed: () => context.read<CallHealthCubit>().runAssessment(),
            icon: const Icon(Icons.play_arrow_rounded, size: 16),
            label: Text(
              context.l10n.callHealthRunTest,
              style: GoogleFonts.rajdhani(
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _TestingView extends StatelessWidget {
  const _TestingView();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Center(
        child: Column(
          children: [
            const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2.5),
            ),
            const SizedBox(height: 12),
            Text(
              context.l10n.callHealthTesting,
              style: GoogleFonts.rajdhani(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FailureView extends StatelessWidget {
  final String message;

  const _FailureView({required this.message});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(message, style: TextStyle(color: scheme.error, fontSize: 12)),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: () => context.read<CallHealthCubit>().runAssessment(),
            icon: const Icon(Icons.refresh_rounded, size: 16),
            label: Text(
              context.l10n.callHealthRunTest,
              style: const TextStyle(fontSize: 12),
            ),
          ),
        ),
      ],
    );
  }
}

class _SuccessView extends StatelessWidget {
  final CallHealthResult result;

  const _SuccessView({required this.result});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ratingColor = _ratingColor(context, result.rating);
    final ratingLabel = _ratingLabel(context, result.rating);
    final natLabel = _natLabel(context, result.natType);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Score Header
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: ratingColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: ratingColor.withValues(alpha: 0.3)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: ratingColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  result.mosScore.toStringAsFixed(1),
                  style: GoogleFonts.shareTechMono(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: ratingColor,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ratingLabel,
                      style: GoogleFonts.rajdhani(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: scheme.onSurface,
                      ),
                    ),
                    Text(
                      'ITU-T G.107 • R-Factor ${result.rFactor.toStringAsFixed(0)}/100',
                      style: GoogleFonts.rajdhani(
                        fontSize: 12,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        // 4 Metrics Grid
        Row(
          children: [
            Expanded(
              child: _MetricChip(
                icon: Icons.timer_rounded,
                label: context.l10n.latencyStatLabel,
                value: '${result.rttMs.toStringAsFixed(0)} ms',
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _MetricChip(
                icon: Icons.waves_rounded,
                label: context.l10n.jitterStatLabel,
                value: '${result.jitterMs.toStringAsFixed(1)} ms',
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _MetricChip(
                icon: Icons.error_outline_rounded,
                label: context.l10n.lossStatLabel,
                value: '${result.packetLossPct.toStringAsFixed(1)}%',
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _MetricChip(
                icon: Icons.alt_route_rounded,
                label: context.l10n.callHealthNatType,
                value: natLabel,
              ),
            ),
          ],
        ),
        // Recommendation Section if sub-optimal
        _ConferenceRecommendationBanner(result: result),
      ],
    );
  }

  Color _ratingColor(BuildContext context, CallQualityRating rating) {
    return switch (rating) {
      CallQualityRating.excellent => context.semantic.good,
      CallQualityRating.good => Theme.of(context).colorScheme.primary,
      CallQualityRating.fair => context.semantic.warning,
      CallQualityRating.poor ||
      CallQualityRating.bad => context.semantic.critical,
    };
  }

  String _ratingLabel(BuildContext context, CallQualityRating rating) {
    return switch (rating) {
      CallQualityRating.excellent => context.l10n.callHealthRatingExcellent,
      CallQualityRating.good => context.l10n.callHealthRatingGood,
      CallQualityRating.fair => context.l10n.callHealthRatingFair,
      CallQualityRating.poor => context.l10n.callHealthRatingPoor,
      CallQualityRating.bad => context.l10n.callHealthRatingBad,
    };
  }

  String _natLabel(BuildContext context, NatType nat) {
    return switch (nat) {
      NatType.openInternet => context.l10n.callHealthNatOpen,
      NatType.coneNat => context.l10n.callHealthNatCone,
      NatType.symmetricNat => context.l10n.callHealthNatSymmetric,
      NatType.udpBlocked => context.l10n.callHealthNatBlocked,
      NatType.unknown => 'Unknown',
    };
  }
}

class _MetricChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _MetricChip({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 14, color: scheme.onSurfaceVariant),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  label,
                  style: GoogleFonts.rajdhani(
                    fontSize: 12,
                    color: scheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: GoogleFonts.shareTechMono(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: scheme.onSurface,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _ConferenceRecommendationBanner extends StatelessWidget {
  final CallHealthResult result;

  const _ConferenceRecommendationBanner({required this.result});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PingStabilizerCubit, PingStabilizerState>(
      builder: (context, stabilizerState) {
        final isConfActive =
            stabilizerState.profile?.isConference == true &&
            stabilizerState.status == StabilizerStatus.active;

        if (isConfActive) return const SizedBox.shrink();

        final needsHelp =
            result.rating != CallQualityRating.excellent ||
            result.natType == NatType.symmetricNat;

        if (!needsHelp) return const SizedBox.shrink();

        final scheme = Theme.of(context).colorScheme;

        return Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: scheme.secondary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: scheme.secondary.withValues(alpha: 0.3),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.tips_and_updates_rounded,
                      size: 16,
                      color: scheme.secondary,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        context.l10n.callHealthRecommendationSymmetric,
                        style: GoogleFonts.rajdhani(
                          fontSize: 12,
                          color: scheme.onSurface,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: FilledButton.tonalIcon(
                    onPressed: () {
                      final conf = stabilizerState.profiles.firstWhere(
                        (p) => p.isConference,
                        orElse: () => stabilizerState.profiles.first,
                      );
                      context.read<PingStabilizerCubit>().selectProfile(conf);
                      if (stabilizerState.status == StabilizerStatus.idle) {
                        context.read<PingStabilizerCubit>().startStabilizer();
                      }
                    },
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    icon: const Icon(Icons.video_call_rounded, size: 16),
                    label: Text(
                      context.l10n.callHealthActivateConference,
                      style: GoogleFonts.rajdhani(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
