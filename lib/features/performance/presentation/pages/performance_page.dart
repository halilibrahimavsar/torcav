import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/semantic_colors.dart';
import '../../../../core/theme/neon_widgets.dart';
import '../bloc/performance_bloc.dart';
import '../widgets/speedometer_arc.dart';
import '../../domain/entities/speed_test_progress.dart';
import '../../domain/entities/speed_test_result.dart';
import '../../domain/repositories/speed_test_history_repository.dart';

class PerformancePage extends StatelessWidget {
  final bool showAppBar;
  const PerformancePage({super.key, this.showAppBar = true});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<PerformanceBloc>(),
      child: _PerformanceView(showAppBar: showAppBar),
    );
  }
}

class _PerformanceView extends StatefulWidget {
  final bool showAppBar;
  const _PerformanceView({this.showAppBar = true});

  @override
  State<_PerformanceView> createState() => _PerformanceViewState();
}

class _PerformanceViewState extends State<_PerformanceView> {
  Future<void> _startTestWithWarning() async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder:
          (ctx) => AlertDialog(
            backgroundColor: Theme.of(ctx).colorScheme.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: Text(
              l10n.dataUsageWarningTitle,
              style: GoogleFonts.orbitron(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: ctx.semantic.warning,
                letterSpacing: 1,
              ),
            ),
            content: Text(
              l10n.dataUsageWarningBody,
              style: GoogleFonts.rajdhani(fontSize: 14, height: 1.4),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(
                  l10n.cancel,
                  style: GoogleFonts.orbitron(fontSize: 10),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(
                  l10n.continueAction,
                  style: GoogleFonts.orbitron(
                    fontSize: 10,
                    color: Theme.of(ctx).colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
    );
    if (confirmed == true && mounted) {
      context.read<PerformanceBloc>().add(StartSpeedTest());
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final content = BlocBuilder<PerformanceBloc, PerformanceState>(
      builder: (context, state) {
        final progress = _getProgressFromState(state);
        final isRunning = state is PerformanceRunning;

        return Column(
          children: [
            // ── Header (only shown when not embedded) ──
            if (widget.showAppBar) _buildHeader(context),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    // ── Main Gauge (tap to start/stop) ──
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 40),
                      child: SpeedometerArc(
                        download: progress.downloadMbps,
                        upload: progress.uploadMbps,
                        phase: progress.phase,
                        maxSpeed: _autoScale(progress),
                        onTap:
                            isRunning
                                ? () => context.read<PerformanceBloc>().add(
                                  StopSpeedTest(),
                                )
                                : _startTestWithWarning,
                      ),
                    ),

                    // ── Phase Indicator ──
                    _buildPhaseIndicator(context, progress, isDark, scheme),

                    const SizedBox(height: 32),

                    // ── Stats Grid ──
                    _buildStatsGrid(context, progress),

                    const SizedBox(height: 24),

                    // ── Interpretation Cards ──
                    if (state is PerformanceSuccess)
                      _InterpretationSection(result: progress),

                    const SizedBox(height: 24),

                    // ── Disclaimer ──
                    if (state is PerformanceSuccess) _DisclaimerCard(),

                    const SizedBox(height: 32),

                    // ── Speed Test History ──
                    _SpeedTestHistorySection(
                      refreshKey: state is PerformanceSuccess,
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );

    if (!widget.showAppBar) {
      return content;
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(child: content),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
      child: Row(
        children: [
          Text(
            context.l10n.performanceTitle.toUpperCase(),
            style: GoogleFonts.orbitron(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              letterSpacing: 2,
              color: scheme.onSurface,
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }

  Widget _buildPhaseIndicator(
    BuildContext context,
    SpeedTestProgress progress,
    bool isDark,
    ColorScheme scheme,
  ) {
    final phaseText = _getPhaseText(context, progress.phase);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.glassWhite.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.glassWhite.withValues(alpha: 0.1)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (progress.phase != SpeedTestPhase.idle &&
              progress.phase != SpeedTestPhase.done) ...[
            SizedBox(
              width: 12,
              height: 12,
              child: CircularProgressIndicator(
                strokeWidth: 1.5,
                valueColor: AlwaysStoppedAnimation<Color>(
                  progress.phase.index > 0
                      ? scheme.primary
                      : (isDark ? Colors.white24 : scheme.outlineVariant),
                ),
              ),
            ),
            const SizedBox(width: 12),
          ],
          Text(
            phaseText.toUpperCase(),
            style: GoogleFonts.orbitron(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: scheme.onSurfaceVariant,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid(BuildContext context, SpeedTestProgress progress) {
    return Column(
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: BentoStatTile(
                  label: context.l10n.latencyLabel,
                  value: '${progress.latencyMs.toStringAsFixed(0)} MS',
                  icon: Icons.timer_outlined,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: BentoStatTile(
                  label: context.l10n.jitterLabel,
                  value: '${progress.jitterMs.toStringAsFixed(1)} MS',
                  icon: Icons.grain_rounded,
                  color: Theme.of(context).colorScheme.secondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: BentoStatTile(
                  label: context.l10n.packetLossLabel,
                  value: '${progress.packetLoss.toStringAsFixed(1)} %',
                  icon:
                      Icons.signal_cellular_connected_no_internet_4_bar_rounded,
                  color: context.semantic.of(
                    _packetLossTone(progress.packetLoss),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: BentoStatTile(
                  label: context.l10n.loadedLatencyLabel,
                  value:
                      progress.loadedLatencyMs > 0
                          ? '${progress.loadedLatencyMs.toStringAsFixed(0)} MS'
                          : '--',
                  icon: Icons.speed_rounded,
                  color: Theme.of(context).colorScheme.tertiary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _getPhaseText(BuildContext context, SpeedTestPhase phase) {
    switch (phase) {
      case SpeedTestPhase.idle:
        return context.l10n.phaseIdle;
      case SpeedTestPhase.latency:
        return context.l10n.phasePing;
      case SpeedTestPhase.download:
        return context.l10n.phaseDownload;
      case SpeedTestPhase.upload:
        return context.l10n.phaseUpload;
      case SpeedTestPhase.done:
        return context.l10n.phaseDone;
    }
  }

  SpeedTestProgress _getProgressFromState(PerformanceState state) {
    if (state is PerformanceRunning) return state.progress;
    if (state is PerformanceSuccess) return state.result;
    return const SpeedTestProgress.idle();
  }

  /// Round up to the next clean scale: 100, 200, 500, 1000 …
  double _autoScale(SpeedTestProgress p) {
    final peak = math.max(p.downloadMbps, p.uploadMbps);
    if (peak <= 0) return 100;
    final padded = peak * 1.25;
    for (final step in [50, 100, 200, 500, 1000, 2000, 5000, 10000]) {
      if (padded <= step) return step.toDouble();
    }
    return (padded / 1000).ceil() * 1000.0;
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Interpretation cards shown after test completion
// ─────────────────────────────────────────────────────────────────────────────

class _InterpretationSection extends StatelessWidget {
  final SpeedTestProgress result;
  const _InterpretationSection({required this.result});

  @override
  Widget build(BuildContext context) {
    final cards = _buildCards(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: NeonSectionHeader(
            label: context.l10n.whatThisMeans,
            icon: Icons.lightbulb_outline_rounded,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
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
        color: context.semantic.of(_latencyTone(result.latencyMs)),
        title: _latencyTitle(context, result.latencyMs),
        body: _latencyBody(context, result.latencyMs),
      ),
      if (result.jitterMs > 0)
        _InterpretationCard(
          icon: Icons.grain_rounded,
          color: context.semantic.of(_jitterTone(result.jitterMs)),
          title: _jitterTitle(context, result.jitterMs),
          body: _jitterBody(context, result.jitterMs),
        ),
      _InterpretationCard(
        icon: Icons.download_rounded,
        color: context.semantic.of(_downloadTone(result.downloadMbps)),
        title: _downloadTitle(context, result.downloadMbps),
        body: _downloadBody(context, result.downloadMbps),
      ),
      _InterpretationCard(
        icon: Icons.upload_rounded,
        color: context.semantic.of(_uploadTone(result.uploadMbps)),
        title: _uploadTitle(context, result.uploadMbps),
        body: _uploadBody(context, result.uploadMbps),
      ),
      _InterpretationCard(
        icon: Icons.signal_cellular_no_sim_rounded,
        color: context.semantic.of(_packetLossTone(result.packetLoss)),
        title: _packetLossTitle(context, result.packetLoss),
        body: _packetLossBody(context, result.packetLoss),
      ),
      if (result.loadedLatencyMs > 0) ...[
        _InterpretationCard(
          icon: Icons.speed_rounded,
          color: context.semantic.of(
            _loadedLatencyTone(result.loadedLatencyMs, result.latencyMs),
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
    return l10n.latencyHighBody;
  }

  // ── Jitter ──

  String _jitterTitle(BuildContext context, double ms) {
    final l10n = context.l10n;
    final msStr = ms.toStringAsFixed(1);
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
    return l10n.jitterUnstableBody;
  }

  // ── Download ──

  String _downloadTitle(BuildContext context, double mbps) {
    final l10n = context.l10n;
    final mbpsStr = mbps.toStringAsFixed(1);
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
    return l10n.downloadSlowBody;
  }

  // ── Upload ──

  String _uploadTitle(BuildContext context, double mbps) {
    final l10n = context.l10n;
    final mbpsStr = mbps.toStringAsFixed(1);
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
      return l10n.packetLossMinimalTitle(percent.toStringAsFixed(1));
    }
    return l10n.packetLossHighTitle(percent.toStringAsFixed(1));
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
    return l10n.loadedLatencyPoorBody;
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
                style: GoogleFonts.orbitron(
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
                  style: GoogleFonts.orbitron(
                    color: color,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _description(context),
                  style: GoogleFonts.rajdhani(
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
                  style: GoogleFonts.orbitron(
                    color: color,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  body,
                  style: GoogleFonts.rajdhani(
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

// ─────────────────────────────────────────────────────────────────────────────
// Disclaimer card shown after test completion
// ─────────────────────────────────────────────────────────────────────────────

class _DisclaimerCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return NeonCard(
      glowColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
      glowIntensity: 0.02,
      padding: const EdgeInsets.all(14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline_rounded,
            size: 16,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              context.l10n.speedTestDisclaimer,
              style: GoogleFonts.rajdhani(
                color: Theme.of(
                  context,
                ).colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
                fontSize: 12,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Speed Test History Section
// ─────────────────────────────────────────────────────────────────────────────

class _SpeedTestHistorySection extends StatefulWidget {
  /// Flipping this from false→true triggers a reload (called after a new result).
  final bool refreshKey;
  const _SpeedTestHistorySection({required this.refreshKey});

  @override
  State<_SpeedTestHistorySection> createState() =>
      _SpeedTestHistorySectionState();
}

class _SpeedTestHistorySectionState extends State<_SpeedTestHistorySection> {
  List<SpeedTestResult> _results = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(_SpeedTestHistorySection old) {
    super.didUpdateWidget(old);
    if (widget.refreshKey != old.refreshKey && widget.refreshKey) _load();
  }

  Future<void> _load() async {
    final repo = getIt<SpeedTestHistoryRepository>();
    final results = await repo.getRecent(limit: 10);
    if (mounted) {
      setState(() {
        _results = results;
        _loading = false;
      });
    }
  }

  Future<void> _deleteOne(int id) async {
    await getIt<SpeedTestHistoryRepository>().deleteById(id);
    unawaited(_load());
  }

  Future<void> _deleteAll(BuildContext context) async {
    final l10n = context.l10n;
    final confirm = await showDialog<bool>(
      context: context,
      builder:
          (ctx) => AlertDialog(
            backgroundColor: Theme.of(ctx).colorScheme.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: Text(
              l10n.clearAllHistoryAction,
              style: GoogleFonts.orbitron(
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
            content: Text(
              l10n.deleteAllHistoryConfirm,
              style: GoogleFonts.rajdhani(fontSize: 14),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(
                  l10n.cancel,
                  style: GoogleFonts.orbitron(fontSize: 10),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(
                  l10n.deleteAllAction,
                  style: GoogleFonts.orbitron(
                    fontSize: 10,
                    color: Theme.of(ctx).colorScheme.error,
                  ),
                ),
              ),
            ],
          ),
    );
    if (confirm == true) {
      await getIt<SpeedTestHistoryRepository>().deleteAll();
      unawaited(_load());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: NeonSectionHeader(
                label: l10n.speedTestHistory,
                icon: Icons.history_rounded,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
            if (_results.isNotEmpty)
              IconButton(
                icon: Icon(
                  Icons.delete_sweep_rounded,
                  size: 18,
                  color: Theme.of(context).colorScheme.error,
                ),
                tooltip: l10n.clearHistoryTooltip,
                onPressed: () => _deleteAll(context),
              ),
          ],
        ),
        const SizedBox(height: 12),
        if (_loading)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          )
        else if (_results.isEmpty)
          NeonCard(
            glowColor: Theme.of(context).colorScheme.secondary,
            glowIntensity: 0.03,
            padding: const EdgeInsets.all(20),
            child: Center(
              child: Text(
                l10n.noSpeedTestHistory,
                style: GoogleFonts.rajdhani(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  fontSize: 13,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          )
        else
          ..._results.map(
            (r) => _HistoryRow(
              result: r,
              onDelete: r.id != null ? () => _deleteOne(r.id!) : null,
            ),
          ),
      ],
    );
  }
}

class _HistoryRow extends StatelessWidget {
  final SpeedTestResult result;
  final VoidCallback? onDelete;
  const _HistoryRow({required this.result, this.onDelete});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ts = result.recordedAt;
    final label =
        '${ts.day.toString().padLeft(2, '0')}.${ts.month.toString().padLeft(2, '0')} '
        '${ts.hour.toString().padLeft(2, '0')}:${ts.minute.toString().padLeft(2, '0')}';

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: NeonCard(
        glowColor: scheme.secondary,
        glowIntensity: 0.04,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          children: [
            Text(
              label,
              style: GoogleFonts.orbitron(
                color: scheme.onSurfaceVariant,
                fontSize: 9,
                letterSpacing: 0.5,
              ),
            ),
            const Spacer(),
            _Stat('↓', result.downloadMbps, scheme.primary),
            const SizedBox(width: 12),
            _Stat('↑', result.uploadMbps, scheme.secondary),
            const SizedBox(width: 12),
            _Stat('ms', result.latencyMs, scheme.tertiary),
            if (onDelete != null) ...[
              const SizedBox(width: 8),
              GestureDetector(
                onTap: onDelete,
                child: Icon(
                  Icons.delete_outline_rounded,
                  size: 16,
                  color: scheme.error.withValues(alpha: 0.7),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final double value;
  final Color color;
  const _Stat(this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: GoogleFonts.orbitron(
            color: color.withValues(alpha: 0.6),
            fontSize: 8,
          ),
        ),
        Text(
          value < 1000
              ? value.toStringAsFixed(1)
              : '${(value / 1000).toStringAsFixed(1)}G',
          style: GoogleFonts.orbitron(
            color: color,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

// ── Verdict thresholds ──────────────────────────────────────────────────────
//
// Pure and top-level: the running view and the interpretation cards both read
// them, and a tone carries no colour of its own — the active theme resolves it
// through `context.semantic`, so the same verdict is legible on either ground.

SemanticTone _latencyTone(double ms) {
  if (ms <= 20) return SemanticTone.good;
  if (ms <= 50) return SemanticTone.info;
  if (ms <= 100) return SemanticTone.warning;
  return SemanticTone.critical;
}

SemanticTone _jitterTone(double ms) {
  if (ms <= 5) return SemanticTone.good;
  if (ms <= 15) return SemanticTone.info;
  if (ms <= 30) return SemanticTone.warning;
  return SemanticTone.critical;
}

SemanticTone _downloadTone(double mbps) {
  if (mbps >= 100) return SemanticTone.good;
  if (mbps >= 25) return SemanticTone.info;
  if (mbps >= 5) return SemanticTone.warning;
  return SemanticTone.critical;
}

SemanticTone _uploadTone(double mbps) {
  if (mbps >= 20) return SemanticTone.good;
  if (mbps >= 5) return SemanticTone.info;
  if (mbps >= 1) return SemanticTone.warning;
  return SemanticTone.critical;
}

SemanticTone _packetLossTone(double percent) {
  if (percent == 0) return SemanticTone.good;
  if (percent <= 1) return SemanticTone.info;
  if (percent <= 2) return SemanticTone.warning;
  return SemanticTone.critical;
}

SemanticTone _loadedLatencyTone(double loaded, double idle) {
  final diff = loaded - idle;
  if (diff <= 10) return SemanticTone.good;
  if (diff <= 50) return SemanticTone.info;
  if (diff <= 150) return SemanticTone.warning;
  return SemanticTone.critical;
}
