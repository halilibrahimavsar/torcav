import 'package:torcav/core/utils/local_number.dart';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../../../../../core/extensions/context_extensions.dart';
import '../../../../../core/motion/motion.dart';
import '../../../../../core/theme/app_typography.dart';
import '../../../domain/entities/speed_test_progress.dart';
import 'smooth_value.dart';
import 'speed_colors.dart';
import 'speed_scale.dart';

part 'speed_dial_painter.dart';

/// The speed test's dial.
///
/// Every moving part shows something being measured:
///  - the arc and the number follow the line's speed right now;
///  - the streaks run inwards while downloading and outwards while
///    uploading, more and faster the more data moves;
///  - each ripple is one ping reply arriving;
///  - the thin inner arc keeps the other direction's result in view.
///
/// It is still while nothing is measured, and shows plain values without any
/// of it when the user asked the system for less motion.
class SpeedDial extends StatefulWidget {
  const SpeedDial({
    super.key,
    required this.progress,
    this.planMbps,
    this.onStart,
    this.maxSize = 340,
  });

  final SpeedTestProgress progress;

  /// Marks the speed the user pays for on the dial.
  final double? planMbps;

  /// Shows the start button in the middle while idle.
  final VoidCallback? onStart;

  final double maxSize;

  @override
  State<SpeedDial> createState() => _SpeedDialState();
}

class _SpeedDialState extends State<SpeedDial>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker = createTicker(_onTick);
  final _DialFrame _frame = _DialFrame();
  final ValueNotifier<String> _number = ValueNotifier('0.0');
  Duration _lastTick = Duration.zero;
  bool _still = false;

  SpeedTestPhase get _phase => widget.progress.phase;

  bool get _running =>
      _phase != SpeedTestPhase.idle && _phase != SpeedTestPhase.done;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _still = Motion.reduced(context);
    _retarget(null);
  }

  @override
  void didUpdateWidget(SpeedDial old) {
    super.didUpdateWidget(old);
    _retarget(old.progress);
  }

  @override
  void dispose() {
    _ticker.dispose();
    _frame.dispose();
    _number.dispose();
    super.dispose();
  }

  void _retarget(SpeedTestProgress? before) {
    final p = widget.progress;
    final uploading = p.phase == SpeedTestPhase.upload;

    _frame.main.target = p.currentMbps;
    _frame.other.target = switch (p.phase) {
      SpeedTestPhase.upload => p.downloadMbps,
      SpeedTestPhase.done => p.uploadMbps,
      _ => 0,
    };
    _frame.uploadShare.target = uploading ? 1 : 0;
    _frame.scale = SpeedScale.covering(
      [
        p.currentMbps,
        p.downloadMbps,
        p.uploadMbps,
        widget.planMbps ?? 0,
      ].reduce(math.max),
    );
    _frame.flow.target =
        p.phase == SpeedTestPhase.download || uploading
            ? 0.12 + 0.88 * _frame.scale.fractionOf(p.currentMbps)
            : 0;
    _frame.inwards = !uploading;

    if (_still) {
      _frame.settle();
      _showNumber();
      if (_ticker.isActive) _ticker.stop();
      return;
    }

    if (before != null) {
      final pinged =
          p.phase == SpeedTestPhase.latency &&
          p.phaseProgress > before.phaseProgress;
      final finished =
          p.phase == SpeedTestPhase.done && before.phase != SpeedTestPhase.done;
      final started =
          before.phase == SpeedTestPhase.idle && p.phase != before.phase;
      if (pinged || finished || started) _frame.ripples.add(0);
    }
    _wake();
  }

  void _wake() {
    if (_ticker.isActive || !(_running || !_frame.settled)) return;
    _lastTick = Duration.zero;
    _ticker.start();
  }

  void _onTick(Duration elapsed) {
    final seconds =
        (elapsed - _lastTick).inMicroseconds / Duration.microsecondsPerSecond;
    _lastTick = elapsed;
    _frame.step(seconds);
    _showNumber();
    if (!_running && _frame.settled) _ticker.stop();
  }

  void _showNumber() {
    final latency = _phase == SpeedTestPhase.latency;
    final v = latency ? widget.progress.latencyMs : _frame.main.value;
    _number.value = latency ? v.toStringAsFixed(0) : v.fixed(1);
  }

  String _semanticLabel(BuildContext context) {
    final l10n = context.l10n;
    final p = widget.progress;
    return switch (p.phase) {
      SpeedTestPhase.idle => l10n.speedTestSemanticsIdle,
      SpeedTestPhase.done => l10n.speedTestSemanticsComplete(
        p.downloadMbps.fixed(1),
        p.uploadMbps > 0 ? p.uploadMbps.fixed(1) : '—',
      ),
      _ => l10n.speedTestSemanticsRunning(p.currentMbps.fixed(1)),
    };
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final colors = SpeedColors.of(context);
    final startable = _phase == SpeedTestPhase.idle && widget.onStart != null;

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: widget.maxSize),
        // The ring is open at the bottom; the box ends where it does.
        child: AspectRatio(
          aspectRatio: 1 / 0.88,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final side = constraints.maxWidth;
              return Semantics(
                label: _semanticLabel(context),
                button: startable,
                onTap: startable ? widget.onStart : null,
                child: ExcludeSemantics(
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned.fill(
                        child: RepaintBoundary(
                          child: CustomPaint(
                            painter: _DialPainter(
                              frame: _frame,
                              download: colors.download,
                              upload: colors.upload,
                              ink: scheme.onSurface,
                              surface: scheme.surface,
                              planMbps: widget.planMbps,
                              labelStyle: context.type.caption,
                            ),
                          ),
                        ),
                      ),
                      // Centred on the ring, not on the shorter box.
                      Positioned(
                        left: 0,
                        right: 0,
                        top: 0,
                        height: side,
                        child: Center(
                          child: AnimatedSwitcher(
                            duration: Motion.of(context, Motion.medium),
                            switchInCurve: Motion.enter,
                            switchOutCurve: Curves.easeIn,
                            transitionBuilder:
                                (child, animation) => FadeTransition(
                                  opacity: animation,
                                  child: ScaleTransition(
                                    scale: Tween(
                                      begin: 0.86,
                                      end: 1.0,
                                    ).animate(animation),
                                    child: child,
                                  ),
                                ),
                            child:
                                startable
                                    ? _StartButton(
                                      key: const ValueKey('speed-start'),
                                      size: side * 0.46,
                                      onTap: widget.onStart!,
                                    )
                                    : _Reading(
                                      key: const ValueKey('speed-reading'),
                                      number: _number,
                                      phase: _phase,
                                      colors: colors,
                                      width: side * 0.56,
                                    ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

/// The one button of the idle screen, where the number will be.
class _StartButton extends StatefulWidget {
  const _StartButton({super.key, required this.size, required this.onTap});

  final double size;
  final VoidCallback onTap;

  @override
  State<_StartButton> createState() => _StartButtonState();
}

class _StartButtonState extends State<_StartButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AnimatedScale(
      scale: _pressed ? 0.95 : 1,
      duration: Motion.of(context, Motion.short),
      curve: Motion.standard,
      child: Material(
        color: scheme.primary,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: widget.onTap,
          onHighlightChanged: (v) => setState(() => _pressed = v),
          child: SizedBox.square(
            dimension: widget.size,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.play_arrow_rounded,
                      size: 44,
                      color: scheme.onPrimary,
                    ),
                    Text(
                      context.l10n.speedStart,
                      style: context.type.title.copyWith(
                        color: scheme.onPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Number, unit and what is being measured.
class _Reading extends StatelessWidget {
  const _Reading({
    super.key,
    required this.number,
    required this.phase,
    required this.colors,
    required this.width,
  });

  final ValueNotifier<String> number;
  final SpeedTestPhase phase;
  final SpeedColors colors;
  final double width;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final (icon, label, color) = switch (phase) {
      SpeedTestPhase.latency => (
        Icons.sync_alt_rounded,
        l10n.latencyLabel,
        scheme.onSurfaceVariant,
      ),
      SpeedTestPhase.upload => (
        Icons.arrow_upward_rounded,
        l10n.uploadLabel,
        colors.upload,
      ),
      _ => (Icons.arrow_downward_rounded, l10n.downloadLabel, colors.download),
    };
    return SizedBox(
      width: width,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: ValueListenableBuilder<String>(
              valueListenable: number,
              builder:
                  (context, text, _) => Text(
                    text,
                    maxLines: 1,
                    style: context.type.hero.copyWith(
                      // In step with the dial, so the data streaks around it
                      // never run through the digits.
                      fontSize: (width * 0.314).clamp(36.0, 58.0),
                      height: 1.05,
                      letterSpacing: -1.5,
                      color: scheme.onSurface,
                      // Digits keep their width, so the number does not
                      // jitter sideways while it counts.
                    ),
                  ),
            ),
          ),
          Text(
            phase == SpeedTestPhase.latency ? 'ms' : l10n.mbps,
            style: context.type.label.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 6),
          AnimatedSwitcher(
            duration: Motion.of(context, Motion.medium),
            child: Row(
              key: ValueKey(label),
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 18, color: color),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.type.label.copyWith(color: scheme.onSurface),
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
