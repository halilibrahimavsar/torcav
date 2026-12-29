import 'package:torcav/core/utils/local_number.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/motion/motion.dart';
import '../../../performance/domain/entities/speed_test_progress.dart';
import '../../domain/entities/diagnostic_findings.dart';
import '../../domain/repositories/diagnostics_repository.dart';
import 'package:torcav/core/theme/semantic_colors.dart';

/// Nominal wall-clock length of a full run: ~1.5 s latency + 10 s download +
/// 10 s upload plus the cheap steps around them. Used only to show a "~N s
/// left" estimate, which is hidden once the run outlives it rather than
/// counting into negative numbers.
const _kNominalRun = Duration(seconds: 23);

class ProgressSteps extends StatefulWidget {
  const ProgressSteps({
    super.key,
    required this.currentStep,
    required this.progress,
    required this.findings,
    this.speedSample,
    this.onStop,
  });

  final DiagnosticsStep? currentStep;
  final double progress;
  final DiagnosticFindings findings;
  final SpeedTestProgress? speedSample;
  final VoidCallback? onStop;

  @override
  State<ProgressSteps> createState() => _ProgressStepsState();
}

class _ProgressStepsState extends State<ProgressSteps>
    with SingleTickerProviderStateMixin {
  late final AnimationController _spin;
  late final DateTime _startedAt;
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    // Aktif adım ikonunu sürekli döndür — çubuk yavaş ilerlerken bile
    // teşhisin çalıştığı görünür kalsın.
    _spin = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    _startedAt = DateTime.now();
    _ticker = Timer.periodic(
      const Duration(seconds: 1),
      (_) => setState(() {}),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (Motion.reduced(context)) {
      _spin.stop();
    } else if (!_spin.isAnimating) {
      _spin.repeat();
    }
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _spin.dispose();
    super.dispose();
  }

  /// Whole seconds left against the nominal budget, or null once spent.
  int? get _remainingSeconds {
    final left = _kNominalRun - DateTime.now().difference(_startedAt);
    final seconds = left.inSeconds;
    return seconds > 0 ? seconds : null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final pct = (widget.progress.clamp(0, 1) * 100).round();
    final remaining = _remainingSeconds;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (remaining != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                l10n.diagRemainingSeconds(remaining),
                style: GoogleFonts.schibstedGrotesk(
                  color: theme.colorScheme.onSurfaceVariant,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(end: widget.progress.clamp(0, 1).toDouble()),
                  duration: const Duration(milliseconds: 350),
                  curve: Curves.easeOutCubic,
                  builder:
                      (context, value, _) => LinearProgressIndicator(
                        value: value,
                        minHeight: 6,
                        backgroundColor: theme
                            .colorScheme
                            .surfaceContainerHighest
                            .withValues(alpha: 0.4),
                        color: theme.colorScheme.primary,
                      ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              pct.percent(),
              style: GoogleFonts.schibstedGrotesk(
                color: theme.colorScheme.primary,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        // Above the steps: under the dial the list runs past the screen's
        // edge, and stopping must not need a scroll.
        if (widget.onStop != null) ...[
          const SizedBox(height: 14),
          OutlinedButton.icon(
            onPressed: widget.onStop,
            icon: const Icon(Icons.stop_rounded, size: 20),
            label: Text(l10n.diagStopLabel),
          ),
        ],
        const SizedBox(height: 16),
        for (final step in DiagnosticsStep.values)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: _StepRow(
              label: _label(context, step),
              finding: _finding(context, step),
              detail: _detail(context, step),
              isCurrent: _isCurrent(step),
              isComplete: _isComplete(step),
              isSkipped: _isSkipped(step),
              spin: _spin,
            ),
          ),
      ],
    );
  }

  bool _isCurrent(DiagnosticsStep step) => step == widget.currentStep;

  bool _isComplete(DiagnosticsStep step) {
    if (widget.currentStep == null) return false;
    return step.index < widget.currentStep!.index;
  }

  /// The channel step reads the last Wi-Fi scan instead of running one. With
  /// no scan on record it analysed nothing, so it reports as skipped rather
  /// than claiming a completed check.
  bool _isSkipped(DiagnosticsStep step) =>
      step == DiagnosticsStep.channel &&
      !widget.findings.channelDataAvailable &&
      (_isComplete(step) || _isCurrent(step));

  /// Result of a step, shown at the end of its row as soon as it is known.
  String? _finding(BuildContext context, DiagnosticsStep step) {
    final l10n = context.l10n;
    final f = widget.findings;

    switch (step) {
      case DiagnosticsStep.signal:
        return f.rssi == null ? null : l10n.diagFindingSignal(f.rssi!);

      case DiagnosticsStep.channel:
        if (_isSkipped(step)) return l10n.diagStepSkippedNoScan;
        if (f.channel == null || f.neighbourCount == null) return null;
        // A sample the diagnosis could not refresh says how old it is instead
        // of reading as a measurement taken just now.
        if (f.isScanStale) {
          return l10n.diagFindingChannelAged(
            f.channel!,
            f.neighbourCount!,
            (f.scanAgeSeconds! / 60).round(),
          );
        }
        return l10n.diagFindingChannel(f.channel!, f.neighbourCount!);

      case DiagnosticsStep.speedTest:
        return _speedFinding(context);

      case DiagnosticsStep.dns:
        if (f.dnsName == null || f.dnsLatencyMs == null) return null;
        return l10n.diagFindingDns(f.dnsName!, f.dnsLatencyMs!);

      case DiagnosticsStep.finalize:
        return null;
    }
  }

  /// Live throughput while the transfer runs, both legs once it is done.
  String? _speedFinding(BuildContext context) {
    final sample = widget.speedSample;
    if (sample == null) return null;
    final mbps = context.l10n.mbps;

    switch (sample.phase) {
      case SpeedTestPhase.idle:
        return null;
      case SpeedTestPhase.latency:
        return context.l10n.dnsResultLatency(sample.latencyMs.round());
      case SpeedTestPhase.download:
        return '↓ ${sample.downloadMbps.fixed(1)} $mbps';
      case SpeedTestPhase.upload:
        return '↑ ${sample.uploadMbps.fixed(1)} $mbps';
      case SpeedTestPhase.done:
        final upload = sample.uploadMbps > 0 ? sample.uploadMbps.fixed(1) : '—';
        return '↓ ${sample.downloadMbps.fixed(1)} / '
            '↑ $upload $mbps';
    }
  }

  /// Secondary line under a step. Loaded latency is the one metric that needs
  /// its own line — it is the bufferbloat evidence and reads as noise inline.
  String? _detail(BuildContext context, DiagnosticsStep step) {
    if (step != DiagnosticsStep.speedTest) return null;
    final sample = widget.speedSample;
    if (sample == null || sample.loadedLatencyMs <= 0) return null;
    return context.l10n.diagFindingLoadedLatency(
      sample.loadedLatencyMs.round(),
    );
  }

  String _label(BuildContext context, DiagnosticsStep step) {
    final l10n = context.l10n;
    return switch (step) {
      DiagnosticsStep.signal => l10n.diagStepReadingSignal,
      DiagnosticsStep.channel => l10n.diagStepAnalysingChannels,
      DiagnosticsStep.speedTest => l10n.diagStepMeasuringSpeed,
      DiagnosticsStep.dns => l10n.diagStepBenchmarkingDns,
      DiagnosticsStep.finalize => l10n.diagStepFinalizing,
    };
  }
}

/// One step: state icon, label, and the finding it produced.
class _StepRow extends StatelessWidget {
  const _StepRow({
    required this.label,
    required this.finding,
    required this.detail,
    required this.isCurrent,
    required this.isComplete,
    required this.isSkipped,
    required this.spin,
  });

  final String label;
  final String? finding;
  final String? detail;
  final bool isCurrent;
  final bool isComplete;
  final bool isSkipped;
  final Animation<double> spin;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final active = isCurrent || isComplete;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _icon(theme, context.semantic),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.schibstedGrotesk(
                  color:
                      active
                          ? theme.colorScheme.onSurface
                          : theme.colorScheme.onSurfaceVariant,
                  fontSize: 14,
                  fontWeight: isCurrent ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ),
            if (finding != null)
              Flexible(
                child: Text(
                  finding!,
                  textAlign: TextAlign.end,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.shareTechMono(
                    color:
                        isSkipped
                            ? theme.colorScheme.onSurfaceVariant
                            : theme.colorScheme.primary,
                    fontSize: 13,
                  ),
                ),
              )
            else if (isCurrent)
              _RunningDots(color: theme.colorScheme.primary, spin: spin),
          ],
        ),
        if (detail != null)
          Padding(
            padding: const EdgeInsets.only(left: 30, top: 2),
            child: Text(
              detail!,
              style: GoogleFonts.schibstedGrotesk(
                color: theme.colorScheme.onSurfaceVariant,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }

  Widget _icon(ThemeData theme, SemanticColors semantic) {
    if (isSkipped) {
      return Icon(
        Icons.remove_circle_outline_rounded,
        size: 18,
        color: theme.colorScheme.onSurfaceVariant,
      );
    }
    if (isCurrent) {
      return RotationTransition(
        turns: spin,
        child: Icon(
          Icons.autorenew_rounded,
          size: 18,
          color: theme.colorScheme.primary,
        ),
      );
    }
    return Icon(
      isComplete
          ? Icons.check_circle_rounded
          : Icons.radio_button_unchecked_rounded,
      size: 18,
      color: isComplete ? semantic.good : theme.colorScheme.onSurfaceVariant,
    );
  }
}

/// Aktif adımın satır sonunda yumuşakça yanıp sönen üç nokta — "çalışıyor"
/// hissini metin tarafında da verir.
class _RunningDots extends StatelessWidget {
  const _RunningDots({required this.color, required this.spin});

  final Color color;
  final Animation<double> spin;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: spin,
      builder: (context, _) {
        final active = (spin.value * 3).floor() % 3;
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < 3; i++)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 1.5),
                child: Container(
                  width: 4,
                  height: 4,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: color.withValues(alpha: i == active ? 0.9 : 0.25),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
