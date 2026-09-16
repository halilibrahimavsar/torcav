import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/neon_widgets.dart';
import '../bloc/ping_stabilizer_cubit.dart';
import '../bloc/ping_stabilizer_state.dart';

/// Real-time telemetry card displaying native Phase 1.5 QoS metrics:
/// active profile, DSCP 46 prioritized game packet count, and dual-queue throughput.
class QosStatsCard extends StatelessWidget {
  const QosStatsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PingStabilizerCubit, PingStabilizerState>(
      builder: (context, state) {
        final isActive = state.status == StabilizerStatus.active;
        final isConference = state.profile?.isConference ?? false;
        final scheme = Theme.of(context).colorScheme;

        final profileDisplayName =
            state.profile != null
                ? (state.profile!.isConference
                    ? context.l10n.profileConference
                    : (state.profile!.id == 'generic'
                        ? context.l10n.profileGeneric
                        : state.profile!.displayName))
                : context.l10n.profileGeneric;

        return NeonCard(
          glowColor: isActive ? scheme.primary : scheme.outline,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _QosHeader(isActive: isActive, isConference: isConference),
              const SizedBox(height: 12),
              _QosMetricsRow(
                gamePackets: state.stats.gamePackets,
                totalPackets: state.stats.packetsAccepted,
                isActive: isActive,
                isConference: isConference,
              ),
              const SizedBox(height: 12),
              _QosProfileInfo(
                profileName: profileDisplayName,
                isActive: isActive,
                isConference: isConference,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _QosHeader extends StatelessWidget {
  final bool isActive;
  final bool isConference;

  const _QosHeader({required this.isActive, required this.isConference});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final badgeText =
        !isActive
            ? 'IDLE'
            : (isConference ? 'DSCP 46/34 • EF/AF41' : 'DSCP 46 • EF');

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isConference
                    ? Icons.video_camera_front_rounded
                    : Icons.bolt_rounded,
                size: 20,
                color: isActive ? scheme.primary : scheme.onSurfaceVariant,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  context.l10n.stabilizerQosCardTitle,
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
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: (isActive ? scheme.primary : scheme.outline).withValues(
              alpha: 0.15,
            ),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: (isActive ? scheme.primary : scheme.outline).withValues(
                alpha: 0.4,
              ),
            ),
          ),
          child: Text(
            badgeText,
            style: GoogleFonts.shareTechMono(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: isActive ? scheme.primary : scheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}

class _QosMetricsRow extends StatelessWidget {
  final int gamePackets;
  final int totalPackets;
  final bool isActive;
  final bool isConference;

  const _QosMetricsRow({
    required this.gamePackets,
    required this.totalPackets,
    required this.isActive,
    required this.isConference,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHighest.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      isConference
                          ? Icons.video_call_rounded
                          : Icons.sports_esports_rounded,
                      size: 14,
                      color:
                          isActive ? scheme.primary : scheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        isConference
                            ? context.l10n.stabilizerQosCallPackets
                            : context.l10n.stabilizerQosGamePackets,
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
                const SizedBox(height: 4),
                Text(
                  isActive ? _formatNumber(gamePackets) : '—',
                  style: GoogleFonts.shareTechMono(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: isActive ? scheme.primary : scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: scheme.surfaceContainerHighest.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.alt_route_rounded,
                      size: 14,
                      color: scheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        context.l10n.stabilizerQosTotalPackets,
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
                const SizedBox(height: 4),
                Text(
                  isActive ? _formatNumber(totalPackets) : '—',
                  style: GoogleFonts.shareTechMono(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: scheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _formatNumber(int n) {
    if (n < 1000) return n.toString();
    if (n < 1000000) {
      return '${(n / 1000).toStringAsFixed(1)}k';
    }
    return '${(n / 1000000).toStringAsFixed(1)}M';
  }
}

class _QosProfileInfo extends StatelessWidget {
  final String profileName;
  final bool isActive;
  final bool isConference;

  const _QosProfileInfo({
    required this.profileName,
    required this.isActive,
    required this.isConference,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${context.l10n.stabilizerQosActiveProfile}: ',
                style: GoogleFonts.rajdhani(
                  fontSize: 12,
                  color: scheme.onSurfaceVariant,
                ),
              ),
              Flexible(
                child: Text(
                  profileName,
                  style: GoogleFonts.rajdhani(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: isActive ? scheme.primary : scheme.onSurface,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Text(
          isConference
              ? context.l10n.stabilizerQosEngineConference
              : context.l10n.stabilizerQosEngineActive,
          style: GoogleFonts.rajdhani(
            fontSize: 12,
            color: scheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
