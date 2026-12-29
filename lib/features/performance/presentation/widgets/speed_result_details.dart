import 'package:torcav/core/utils/local_number.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/neon_widgets.dart';
import '../../../../core/theme/semantic_colors.dart';
import '../../domain/entities/speed_test_progress.dart';
import 'speed_tones.dart';

/// Every measured figure with what it means — the depth behind the result,
/// folded away until someone asks for it.
class SpeedResultDetails extends StatelessWidget {
  final SpeedTestProgress result;

  /// The user's plan; when set, download is judged against it rather than
  /// against generic household bands — "good" for a 100 Mbps plan delivering
  /// 69 Mbps would contradict the plan card on the same screen.
  final double? planMbps;

  /// Measured over mobile data: router advice would be about a box the test
  /// never touched.
  final bool mobile;
  const SpeedResultDetails({
    super.key,
    required this.result,
    this.planMbps,
    this.mobile = false,
  });

  @override
  Widget build(BuildContext context) {
    final cards = _buildCards(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...cards.map(
          (c) => Padding(padding: const EdgeInsets.only(bottom: 10), child: c),
        ),
      ],
    );
  }

  List<Widget> _buildCards(BuildContext context) {
    return [
      _InterpretationCard(
        icon: Icons.timer_outlined,
        color: context.semantic.of(speedLatencyTone(result.latencyMs)),
        title: _latencyTitle(context, result.latencyMs),
        body: _latencyBody(context, result.latencyMs),
      ),
      if (result.jitterMs > 0)
        _InterpretationCard(
          icon: Icons.grain_rounded,
          color: context.semantic.of(speedJitterTone(result.jitterMs)),
          title: _jitterTitle(context, result.jitterMs),
          body: _jitterBody(context, result.jitterMs),
        ),
      _InterpretationCard(
        icon: Icons.download_rounded,
        color: context.semantic.of(
          speedPlanTone(result.downloadMbps, planMbps) ??
              speedDownloadTone(result.downloadMbps),
        ),
        title:
            _planTitle(context, result.downloadMbps, planMbps) ??
            _downloadTitle(context, result.downloadMbps),
        body: _downloadBody(context, result.downloadMbps),
      ),
      // 0 means the upload leg gave nothing, not that nothing gets out.
      if (result.uploadMbps <= 0)
        _InterpretationCard(
          icon: Icons.upload_rounded,
          color: context.semantic.of(SemanticTone.neutral),
          title: context.l10n.uploadNotMeasuredTitle,
          body: context.l10n.uploadNotMeasuredBody,
        )
      else
        _InterpretationCard(
          icon: Icons.upload_rounded,
          color: context.semantic.of(speedUploadTone(result.uploadMbps)),
          title: _uploadTitle(context, result.uploadMbps),
          body: _uploadBody(context, result.uploadMbps),
        ),
      _InterpretationCard(
        icon: Icons.signal_cellular_no_sim_rounded,
        color: context.semantic.of(speedPacketLossTone(result.packetLoss)),
        title: _packetLossTitle(context, result.packetLoss),
        body: _packetLossBody(context, result.packetLoss),
      ),
      if (result.loadedLatencyMs > 0) ...[
        _InterpretationCard(
          icon: Icons.speed_rounded,
          color: context.semantic.of(
            speedLoadedLatencyTone(result.loadedLatencyMs, result.latencyMs),
          ),
          title: _loadedLatencyTitle(
            context,
            result.loadedLatencyMs,
            result.latencyMs,
          ),
          body: _loadedLatencyBody(
            context,
            result.loadedLatencyMs,
            result.latencyMs,
          ),
        ),
        // The grade's advice is about the router's queue.
        if (!mobile)
          _BufferbloatGradeCard(
            loadedLatencyMs: result.loadedLatencyMs,
            idleLatencyMs: result.latencyMs,
          ),
      ],
    ];
  }

  // ── Latency ──

  String _latencyTitle(BuildContext context, double ms) {
    final l10n = context.l10n;
    final msStr = ms.toStringAsFixed(0);
    if (ms <= 20) return l10n.latencyExcellentTitle(msStr);
    if (ms <= 50) return l10n.latencyGoodTitle(msStr);
    if (ms <= 100) return l10n.latencyAcceptableTitle(msStr);
    return l10n.latencyHighTitle(msStr);
  }

  String _latencyBody(BuildContext context, double ms) {
    final l10n = context.l10n;
    if (ms <= 20) return l10n.latencyExcellentBody;
    if (ms <= 50) return l10n.latencyGoodBody;
    if (ms <= 100) return l10n.latencyAcceptableBody;
    return mobile ? l10n.latencyHighBodyMobile : l10n.latencyHighBody;
  }

  // ── Jitter ──

  String _jitterTitle(BuildContext context, double ms) {
    final l10n = context.l10n;
    final msStr = ms.fixed(1);
    if (ms <= 5) return l10n.jitterStableTitle(msStr);
    if (ms <= 15) return l10n.jitterGoodTitle(msStr);
    if (ms <= 30) return l10n.jitterModerateTitle(msStr);
    return l10n.jitterUnstableTitle(msStr);
  }

  String _jitterBody(BuildContext context, double ms) {
    final l10n = context.l10n;
    if (ms <= 5) return l10n.jitterStableBody;
    if (ms <= 15) return l10n.jitterGoodBody;
    if (ms <= 30) return l10n.jitterModerateBody;
    return mobile ? l10n.jitterUnstableBodyMobile : l10n.jitterUnstableBody;
  }

  // ── Download ──

  String? _planTitle(BuildContext context, double mbps, double? plan) {
    if (plan == null || plan <= 0) return null;
    return context.l10n.downloadVsPlanTitle(
      mbps.fixed(1),
      (mbps / plan * 100).round(),
    );
  }

  String _downloadTitle(BuildContext context, double mbps) {
    final l10n = context.l10n;
    final mbpsStr = mbps.fixed(1);
    if (mbps >= 100) return l10n.downloadFastTitle(mbpsStr);
    if (mbps >= 25) return l10n.downloadGoodTitle(mbpsStr);
    if (mbps >= 5) return l10n.downloadModerateTitle(mbpsStr);
    return l10n.downloadSlowTitle(mbpsStr);
  }

  String _downloadBody(BuildContext context, double mbps) {
    final l10n = context.l10n;
    final streams = (mbps / 5).floor().clamp(0, 50);
    if (mbps >= 100) return l10n.downloadFastBody(streams);
    if (mbps >= 25) return l10n.downloadGoodBody(streams);
    if (mbps >= 5) return l10n.downloadModerateBody;
    return mobile ? l10n.downloadSlowBodyMobile : l10n.downloadSlowBody;
  }

  // ── Upload ──

  String _uploadTitle(BuildContext context, double mbps) {
    final l10n = context.l10n;
    final mbpsStr = mbps.fixed(1);
    if (mbps >= 20) return l10n.uploadFastTitle(mbpsStr);
    if (mbps >= 5) return l10n.uploadGoodTitle(mbpsStr);
    if (mbps >= 1) return l10n.uploadLimitedTitle(mbpsStr);
    return l10n.uploadSlowTitle(mbpsStr);
  }

  String _uploadBody(BuildContext context, double mbps) {
    final l10n = context.l10n;
    if (mbps >= 20) return l10n.uploadFastBody;
    if (mbps >= 5) return l10n.uploadGoodBody;
    if (mbps >= 1) return l10n.uploadLimitedBody;
    return l10n.uploadSlowBody;
  }

  // ── Packet Loss ──

  String _packetLossTitle(BuildContext context, double percent) {
    final l10n = context.l10n;
    if (percent == 0) return l10n.packetLossPerfectTitle;
    if (percent <= 1) {
      return l10n.packetLossMinimalTitle(percent.fixed(1));
    }
    return l10n.packetLossHighTitle(percent.fixed(1));
  }

  String _packetLossBody(BuildContext context, double percent) {
    final l10n = context.l10n;
    if (percent == 0) return l10n.packetLossPerfectBody;
    if (percent <= 1) return l10n.packetLossMinimalBody;
    return l10n.packetLossHighBody;
  }

  // ── Loaded Latency (Bufferbloat) ──

  String _loadedLatencyTitle(BuildContext context, double loaded, double idle) {
    final l10n = context.l10n;
    final diff = loaded - idle;
    final msStr = loaded.toStringAsFixed(0);
    if (diff <= 10) return l10n.loadedLatencyExcellentTitle(msStr);
    if (diff <= 50) return l10n.loadedLatencyGoodTitle(msStr);
    if (diff <= 150) return l10n.loadedLatencyFairTitle(msStr);
    return l10n.loadedLatencyPoorTitle(msStr);
  }

  String _loadedLatencyBody(BuildContext context, double loaded, double idle) {
    final l10n = context.l10n;
    final diff = loaded - idle;
    if (diff <= 10) return l10n.loadedLatencyExcellentBody;
    if (diff <= 50) return l10n.loadedLatencyGoodBody;
    if (diff <= 150) return l10n.loadedLatencyFairBody;
    return mobile
        ? l10n.loadedLatencyPoorBodyMobile
        : l10n.loadedLatencyPoorBody;
  }
}

// ── Bufferbloat A-F Grade Card ────────────────────────────────────────────────

/// Displays the Waveform-style A-F bufferbloat grade based on added latency
/// under load (loadedLatencyMs - idleLatencyMs).
class _BufferbloatGradeCard extends StatelessWidget {
  final double loadedLatencyMs;
  final double idleLatencyMs;

  const _BufferbloatGradeCard({
    required this.loadedLatencyMs,
    required this.idleLatencyMs,
  });

  static const _grades = ['A', 'B', 'C', 'D', 'E', 'F'];

  /// Added latency thresholds (ms) for grades A–F (Waveform standard).
  static const _thresholds = [5.0, 30.0, 60.0, 200.0, 400.0];

  String get _grade {
    final added = loadedLatencyMs - idleLatencyMs;
    for (var i = 0; i < _thresholds.length; i++) {
      if (added <= _thresholds[i]) return _grades[i];
    }
    return 'F';
  }

  SemanticTone get _tone {
    switch (_grade) {
      case 'A':
        return SemanticTone.good;
      case 'B':
        return SemanticTone.info;
      case 'C':
        return SemanticTone.warning;
      case 'D':
        return SemanticTone.warning;
      default:
        return SemanticTone.critical;
    }
  }

  String _description(BuildContext context) {
    final l10n = context.l10n;
    switch (_grade) {
      case 'A':
        return l10n.bufferbloatGradeA;
      case 'B':
        return l10n.bufferbloatGradeB;
      case 'C':
        return l10n.bufferbloatGradeC;
      case 'D':
        return l10n.bufferbloatGradeD;
      case 'E':
        return l10n.bufferbloatGradeE;
      default:
        return l10n.bufferbloatGradeF;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = context.semantic.of(_tone);
    return NeonCard(
      glowColor: color,
      glowIntensity: 0.08,
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withValues(alpha: 0.12),
              border: Border.all(color: color.withValues(alpha: 0.4), width: 2),
            ),
            child: Center(
              child: Text(
                _grade,
                style: GoogleFonts.schibstedGrotesk(
                  color: color,
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.bufferbloatGradeLabel,
                  style: context.type.label.copyWith(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _description(context),
                  style: GoogleFonts.schibstedGrotesk(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InterpretationCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String body;

  const _InterpretationCard({
    required this.icon,
    required this.color,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return NeonCard(
      glowColor: color,
      glowIntensity: 0.06,
      padding: const EdgeInsets.all(14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withValues(alpha: 0.12),
              border: Border.all(color: color.withValues(alpha: 0.3)),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: context.type.label.copyWith(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  body,
                  style: GoogleFonts.schibstedGrotesk(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
