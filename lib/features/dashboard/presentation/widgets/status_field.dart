import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/l10n/relative_time.dart';
import '../../../../core/motion/motion.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/state_field_palette.dart';
import '../../../../core/theme/widgets/state_field.dart';
import '../../../diagnostics/domain/repositories/diagnostics_repository.dart';
import '../../../diagnostics/presentation/bloc/diagnostics_state.dart';
import '../../../performance/domain/entities/speed_test_progress.dart';
import '../../domain/entities/status_summary.dart';
import '../../domain/services/path_verdict.dart';
import '../status_wording.dart';
import 'connection_path.dart';

/// One raw reading behind a half of the path.
typedef RawReading = ({String label, String value});

/// The Status screen's answer: a colour, a sentence, the way to the internet
/// drawn with its weak stretch, and one button.
///
/// The check runs right here. The pipes fill with its progress and the
/// headline is the live speed, so the answer appears where the question was
/// asked instead of on another page.
class StatusField extends StatefulWidget {
  const StatusField({
    super.key,
    required this.summary,
    required this.networkName,
    required this.radioReadings,
    required this.lineReadings,
    required this.onAction,
    required this.onMeasure,
    required this.onStop,
    required this.actions,
    this.check = const DiagnosticsState(),
    this.measuring = false,
    this.atHome = false,
    this.asOf,
    this.onTapNetwork,
  });

  final StatusSummary summary;
  final String networkName;
  final List<RawReading> radioReadings;
  final List<RawReading> lineReadings;

  /// The one button: measure, or open what to do about the cause.
  final ValueChanged<StatusAction> onAction;
  final VoidCallback onMeasure;
  final VoidCallback onStop;

  /// Bell and settings, in the field's ink.
  final List<Widget> Function(FieldColors colors) actions;

  /// The check running on this screen, when one is.
  final DiagnosticsState check;

  /// True from the first step until the new verdict is on screen.
  final bool measuring;

  /// The phone is on the user's own network, not a café's or a friend's.
  final bool atHome;

  /// When the newest reading behind the verdict was taken. Shown so a
  /// verdict built on old data can never pass for a live one.
  final DateTime? asOf;
  final VoidCallback? onTapNetwork;

  @override
  State<StatusField> createState() => _StatusFieldState();
}

enum _Leg { radio, line }

class _StatusFieldState extends State<StatusField> {
  _Leg? _open;

  /// Share of a check spent on the Wi-Fi before the line is measured.
  static const _radioShare = 0.2;

  void _toggle(_Leg leg) => setState(() => _open = _open == leg ? null : leg);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final s = widget.summary;
    final wording = StatusWording.of(l10n, s);
    final path = PathVerdict.of(s);
    final running = widget.measuring;
    final (title, body) =
        running ? _runningWords(l10n) : (wording.title, wording.body);
    final progress = widget.check.progress;

    return StateField(
      // Until the check is done there is no verdict to colour.
      tone: running ? FieldTone.none : wording.tone,
      builder:
          (context, colors) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _header(context, l10n, colors, running),
              const SizedBox(height: 12),
              ConstrainedBox(
                // Holds the path still while the words above it change.
                constraints: const BoxConstraints(minHeight: 94),
                child: Semantics(
                  liveRegion: !running,
                  child: _Words(
                    title: title,
                    body: body,
                    colors: colors,
                    animate: !running,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: ConnectionPath(
                  verdict: path,
                  color: colors.ink,
                  ground: colors.ground,
                  overMobile: s.onMobileData,
                  phoneLabel: l10n.pathPhone,
                  middleLabel:
                      s.onMobileData ? l10n.pathTower : l10n.deviceRouter,
                  internetLabel: l10n.pathInternet,
                  semanticsLabel: l10n.pathSemantics(
                    StatusWording.radioWord(l10n, s, path),
                    StatusWording.lineWord(l10n, path),
                  ),
                  radioFill:
                      running ? (progress / _radioShare).clamp(0, 1) : null,
                  lineFill:
                      running
                          ? ((progress - _radioShare) / (1 - _radioShare))
                              .clamp(0, 1)
                          : null,
                ),
              ),
              const SizedBox(height: 16),
              _chips(l10n, s, path, colors, running),
              AnimatedSize(
                duration: Motion.of(context, Motion.medium),
                curve: Motion.standard,
                alignment: Alignment.topCenter,
                child: switch (_open) {
                  null => const SizedBox(width: double.infinity),
                  _Leg.radio => _Readings(widget.radioReadings, colors),
                  _Leg.line => _Readings(
                    running ? _liveLine(l10n) : widget.lineReadings,
                    colors,
                  ),
                },
              ),
              if (running) ...[
                const SizedBox(height: 16),
                FieldChip(
                  key: const ValueKey('status-stop'),
                  colors: colors,
                  radius: 16,
                  minHeight: 56,
                  onTap: widget.onStop,
                  child: Center(
                    child: Text(
                      l10n.statusStopCta,
                      style: context.type.title.copyWith(
                        fontSize: 17,
                        color: colors.ink,
                      ),
                    ),
                  ),
                ),
              ] else if (wording.action != null) ...[
                const SizedBox(height: 16),
                _buttons(l10n, wording, colors),
              ],
            ],
          ),
    );
  }

  Widget _header(
    BuildContext context,
    AppLocalizations l10n,
    FieldColors colors,
    bool running,
  ) {
    final asOf = running ? null : widget.asOf;
    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: widget.onTapNetwork,
            borderRadius: BorderRadius.circular(12),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.networkName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.type.section.copyWith(color: colors.ink),
                  ),
                  if (asOf != null)
                    Text(
                      l10n.statusUpdatedAgo(RelativeTime.format(l10n, asOf)),
                      key: const ValueKey('status-updated-ago'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.type.bodySmall.copyWith(
                        color: colors.muted,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
        ...widget.actions(colors),
      ],
    );
  }

  /// What the check is doing right now; the live speed is the headline while
  /// a transfer runs.
  (String, String) _runningWords(AppLocalizations l10n) {
    final check = widget.check;
    final sample = check.speedSample;
    final mobile = widget.summary.onMobileData;
    switch (check.currentStep) {
      case DiagnosticsStep.speedTest when sample != null:
        final mbps = sample.currentMbps;
        if (sample.phase == SpeedTestPhase.latency || mbps <= 0) {
          return (l10n.statusRunLine, l10n.statusRunLineBody);
        }
        return (
          '${StatusWording.mbpsText(mbps)} Mbps',
          sample.phase == SpeedTestPhase.upload
              ? l10n.statusRunUploadBody
              : l10n.statusRunDownloadBody,
        );
      case DiagnosticsStep.speedTest:
        return (l10n.statusRunLine, l10n.statusRunLineBody);
      case DiagnosticsStep.dns || DiagnosticsStep.finalize:
        return (l10n.statusRunLast, l10n.statusRunLastBody);
      case DiagnosticsStep.signal || DiagnosticsStep.channel || null:
        return mobile
            ? (l10n.statusRunLine, l10n.statusRunLineBody)
            : (l10n.statusRunWifi, l10n.statusRunWifiBody);
    }
  }

  List<RawReading> _liveLine(AppLocalizations l10n) {
    final p = widget.check.speedSample;
    String mbps(double v) => v > 0 ? '${StatusWording.mbpsText(v)} Mbps' : '—';
    return [
      (label: l10n.downloadLabel, value: mbps(p?.downloadMbps ?? 0)),
      (label: l10n.uploadLabel, value: mbps(p?.uploadMbps ?? 0)),
      (
        label: l10n.rawPing,
        value: (p?.latencyMs ?? 0) > 0 ? '${p!.latencyMs.round()} ms' : '—',
      ),
    ];
  }

  Widget _chips(
    AppLocalizations l10n,
    StatusSummary s,
    PathVerdict path,
    FieldColors colors,
    bool running,
  ) {
    final onRadio = running && widget.check.progress < _radioShare;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _LegChip(
              key: const ValueKey('status-leg-radio'),
              label:
                  s.onMobileData
                      ? l10n.legMobileSignal
                      : widget.atHome
                      ? l10n.legHomeWifi
                      : l10n.legWifi,
              word:
                  onRadio
                      ? l10n.legLooking
                      : StatusWording.radioWord(l10n, s, path),
              open: _open == _Leg.radio,
              colors: colors,
              onTap: () => _toggle(_Leg.radio),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _LegChip(
              key: const ValueKey('status-leg-line'),
              label: l10n.legProviderLine,
              word:
                  !running
                      ? StatusWording.lineWord(l10n, path)
                      : onRadio
                      ? l10n.legNext
                      : l10n.legMeasuring,
              open: _open == _Leg.line,
              colors: colors,
              onTap: () => _toggle(_Leg.line),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buttons(
    AppLocalizations l10n,
    StatusWording wording,
    FieldColors colors,
  ) {
    final action = wording.action!;
    return Row(
      children: [
        Expanded(
          child: FieldButton(
            key: const ValueKey('status-action'),
            label: wording.actionLabel!,
            colors: colors,
            onTap: () => widget.onAction(action),
          ),
        ),
        // The button above already measures when there is nothing to fix.
        if (action != StatusAction.measure) ...[
          const SizedBox(width: 8),
          SizedBox.square(
            dimension: 56,
            child: FieldChip(
              key: const ValueKey('status-remeasure'),
              colors: colors,
              radius: 16,
              minHeight: 56,
              padding: EdgeInsets.zero,
              tooltip: l10n.fixTryAgain,
              onTap: widget.onMeasure,
              child: Icon(
                Icons.refresh_rounded,
                color: colors.ink,
                semanticLabel: l10n.fixTryAgain,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// Headline and sentence. A new verdict fades in, so a live update reads as
/// "this just changed"; the running speed does not fade, it counts.
class _Words extends StatelessWidget {
  const _Words({
    required this.title,
    required this.body,
    required this.colors,
    required this.animate,
  });

  final String title;
  final String body;
  final FieldColors colors;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    final words = Column(
      key: ValueKey(animate ? '$title|$body' : 'running'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(title, style: context.type.display.copyWith(color: colors.ink)),
        const SizedBox(height: 8),
        Text(body, style: context.type.lead.copyWith(color: colors.muted)),
      ],
    );
    return AnimatedSwitcher(
      duration: Motion.of(context, Motion.medium),
      switchInCurve: Motion.enter,
      switchOutCurve: Curves.easeIn,
      layoutBuilder:
          (current, previous) =>
              Stack(children: [...previous, if (current != null) current]),
      child: words,
    );
  }
}

/// "Your Wi-Fi: solid" — opens the raw readings under it.
class _LegChip extends StatelessWidget {
  const _LegChip({
    super.key,
    required this.label,
    required this.word,
    required this.open,
    required this.colors,
    required this.onTap,
  });

  final String label;
  final String word;
  final bool open;
  final FieldColors colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      expanded: open,
      label: '$label: $word',
      excludeSemantics: true,
      onTap: onTap,
      child: FieldChip(
        colors: colors,
        onTap: onTap,
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: context.type.bodySmall.copyWith(color: colors.muted),
                  ),
                  Text(
                    word,
                    style: context.type.section.copyWith(
                      color: colors.ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            AnimatedRotation(
              turns: open ? 0.5 : 0,
              duration: Motion.of(context, Motion.short),
              child: Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 20,
                color: colors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Readings extends StatelessWidget {
  const _Readings(this.readings, this.colors);

  final List<RawReading> readings;
  final FieldColors colors;

  @override
  Widget build(BuildContext context) {
    Widget cell(RawReading r) => Expanded(
      child: MergeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              r.label,
              style: context.type.bodySmall.copyWith(color: colors.muted),
            ),
            Text(
              r.value,
              style: context.type.section.copyWith(
                color: colors.ink,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 14, 12, 0),
      child: Column(
        children: [
          for (var i = 0; i < readings.length; i += 2)
            Padding(
              padding: EdgeInsets.only(top: i == 0 ? 0 : 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  cell(readings[i]),
                  const SizedBox(width: 8),
                  if (i + 1 < readings.length)
                    cell(readings[i + 1])
                  else
                    const Spacer(),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
