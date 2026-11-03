import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/extensions/notification_context_extensions.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/semantic_colors.dart';
import '../../../performance/domain/entities/speed_test_budget.dart';
import '../../../security/presentation/pages/router_hardening_wizard_page.dart';
import '../../domain/entities/diagnosis_result.dart';
import '../../domain/entities/root_cause_category.dart';
import '../../domain/services/fix_outcome.dart';
import '../bloc/diagnostics_bloc.dart';
import '../bloc/diagnostics_event.dart';
import '../bloc/diagnostics_state.dart';
import '../extensions/root_cause_labels.dart';
import '../widgets/progress_steps.dart';

/// Step-by-step fix for one root cause, ending in a re-measurement that
/// shows whether the fix worked.
///
/// The Status screen's single action lands here rather than in an expert
/// tool: "change the channel" opens how to change it, not a spectrum chart.
/// The chart is still one tap away, at the bottom.
///
/// Torcav never changes the router itself. Router steps open the router's
/// own page in the user's browser; the change is theirs.
class FixGuidePage extends StatelessWidget {
  const FixGuidePage({
    super.key,
    required this.category,
    required this.before,
    this.gateway,
    this.recommendedChannel,
  });

  final RootCauseCategory category;

  /// The diagnosis that named [category] — the "before" of the comparison.
  final DiagnosisResult before;

  /// Router address for the "open the router page" steps.
  final String? gateway;

  /// Quietest channel on the same band, when the scan found a clearly
  /// better one.
  final int? recommendedChannel;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<DiagnosticsBloc>(),
      child: _FixGuideView(
        category: category,
        before: before,
        gateway: gateway,
        recommendedChannel: recommendedChannel,
      ),
    );
  }
}

/// What a step's inline button does.
enum _StepAction { openRouter, dnsOptimizer, planReport, heatmap }

class _GuideStep {
  const _GuideStep(this.text, [this.action]);

  final String text;
  final _StepAction? action;
}

/// Steps per cause. The sentences are the Speed Doctor's own fix list, so the
/// two never give different advice; this adds the button that does the step.
List<_GuideStep> _stepsFor(AppLocalizations l10n, RootCauseCategory c) =>
    switch (c) {
      RootCauseCategory.crowdedChannel => [
        _GuideStep(l10n.sdCrowdedChannelHowToFix1, _StepAction.openRouter),
        _GuideStep(l10n.sdCrowdedChannelHowToFix2),
        _GuideStep(l10n.sdCrowdedChannelHowToFix3),
        _GuideStep(l10n.sdCrowdedChannelHowToFix4),
      ],
      RootCauseCategory.weakSignal => [
        _GuideStep(l10n.sdWeakSignalHowToFix1),
        _GuideStep(l10n.sdWeakSignalHowToFix2, _StepAction.heatmap),
        _GuideStep(l10n.sdWeakSignalHowToFix3),
        _GuideStep(l10n.sdWeakSignalHowToFix4),
      ],
      RootCauseCategory.bufferbloat => [
        _GuideStep(l10n.sdBufferbloatHowToFix1, _StepAction.openRouter),
        _GuideStep(l10n.sdBufferbloatHowToFix2),
        _GuideStep(l10n.sdBufferbloatHowToFix3),
        _GuideStep(l10n.sdBufferbloatHowToFix4),
      ],
      RootCauseCategory.ispSlow => [
        _GuideStep(l10n.sdIspSlowHowToFix1),
        _GuideStep(l10n.sdIspSlowHowToFix2),
        _GuideStep(l10n.sdIspSlowHowToFix3),
        _GuideStep(l10n.sdIspSlowHowToFix4, _StepAction.planReport),
      ],
      RootCauseCategory.slowDns => [
        _GuideStep(l10n.sdSlowDnsHowToFix1, _StepAction.dnsOptimizer),
        _GuideStep(l10n.sdSlowDnsHowToFix2),
        _GuideStep(l10n.sdSlowDnsHowToFix3, _StepAction.openRouter),
      ],
      RootCauseCategory.healthy => const [],
    };

/// Causes whose fix happens on the router, where the hands-off note applies.
bool _touchesRouter(RootCauseCategory c) =>
    c == RootCauseCategory.crowdedChannel ||
    c == RootCauseCategory.bufferbloat ||
    c == RootCauseCategory.slowDns;

class _FixGuideView extends StatefulWidget {
  const _FixGuideView({
    required this.category,
    required this.before,
    required this.gateway,
    required this.recommendedChannel,
  });

  final RootCauseCategory category;
  final DiagnosisResult before;
  final String? gateway;
  final int? recommendedChannel;

  @override
  State<_FixGuideView> createState() => _FixGuideViewState();
}

class _FixGuideViewState extends State<_FixGuideView> {
  final Set<int> _done = {};
  final ScrollController _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _recheck() {
    context.read<DiagnosticsBloc>().add(const DiagnosticsStarted());
    if (_scroll.hasClients) {
      unawaited(
        _scroll.animateTo(
          0,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        ),
      );
    }
  }

  Future<void> _openRouterPage() async {
    final l10n = context.l10n;
    final raw = widget.gateway;
    final gateway =
        (raw == null || raw.isEmpty || raw == '—') ? null : raw.trim();
    if (gateway == null) {
      context.showWarning(l10n.guideOpenFailedMessage);
      return;
    }
    final uri = Uri.parse(
      gateway.startsWith(RegExp(r'https?://')) ? gateway : 'http://$gateway',
    );
    var launched = false;
    try {
      launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      launched = false;
    }
    if (launched || !mounted) return;
    await Clipboard.setData(ClipboardData(text: gateway));
    if (!mounted) return;
    context.showWarning(l10n.gatewayCopyError(gateway));
  }

  void _runAction(_StepAction action) {
    switch (action) {
      case _StepAction.openRouter:
        unawaited(_openRouterPage());
      case _StepAction.dnsOptimizer:
        unawaited(context.push(AppRoutes.pingStabilizer));
      case _StepAction.planReport:
        unawaited(context.push(AppRoutes.speedHub));
      case _StepAction.heatmap:
        unawaited(context.push(AppRoutes.heatmap));
    }
  }

  String _actionLabel(AppLocalizations l10n, _StepAction action) =>
      switch (action) {
        _StepAction.openRouter => l10n.fixOpenRouterPage,
        _StepAction.dnsOptimizer => l10n.fixOpenDnsOptimizer,
        _StepAction.planReport => l10n.fixOpenPlanReport,
        _StepAction.heatmap => l10n.fixOpenHeatmap,
      };

  IconData _actionIcon(_StepAction action) => switch (action) {
    _StepAction.openRouter => Icons.open_in_new_rounded,
    _StepAction.dnsOptimizer => Icons.dns_rounded,
    _StepAction.planReport => Icons.description_outlined,
    _StepAction.heatmap => Icons.map_outlined,
  };

  /// The detailed tool for this cause, for whoever wants the numbers.
  (String, VoidCallback)? _expertLink(AppLocalizations l10n) => switch (widget
      .category) {
    RootCauseCategory.crowdedChannel || RootCauseCategory.weakSignal => (
      l10n.fixOpenExpertTool,
      () => unawaited(context.push(AppRoutes.spectrum)),
    ),
    RootCauseCategory.bufferbloat => (
      l10n.fixOpenHardening,
      () => unawaited(
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const RouterHardeningWizardPage()),
        ),
      ),
    ),
    RootCauseCategory.slowDns => (
      l10n.fixOpenExpertTool,
      () => unawaited(context.push(AppRoutes.security)),
    ),
    RootCauseCategory.ispSlow || RootCauseCategory.healthy => null,
  };

  /// What one re-measurement costs, based on the user's own last speed.
  String _dataCost(AppLocalizations l10n) {
    final speed = widget.before.inputs.speedTest;
    final download = speed?.downloadMbps;
    if (download == null || download <= 0) {
      return l10n.speedDoctorDataCostUnknown(
        SpeedTestBudget.referenceMegabytes.round(),
      );
    }
    final upload = speed?.uploadMbps;
    return l10n.speedDoctorDataCostKnown(
      SpeedTestBudget.megabytesAt(
        downloadMbps: download,
        uploadMbps: (upload == null || upload <= 0) ? download / 4 : upload,
      ).round(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final steps = _stepsFor(l10n, widget.category);
    final expert = _expertLink(l10n);

    return BlocBuilder<DiagnosticsBloc, DiagnosticsState>(
      builder: (context, state) {
        final running = state.status == DiagnosticsStatus.running;
        final result =
            state.status == DiagnosticsStatus.ready ? state.result : null;
        final failed = state.status == DiagnosticsStatus.failure;

        return Scaffold(
          appBar: AppBar(
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.fixGuideLabel,
                  style: context.type.caption.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                Text(
                  widget.category.guideTitle(l10n),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
            actions: [
              if (steps.isNotEmpty)
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 16),
                  child: Center(
                    child: Text(
                      l10n.fixStepsProgress(_done.length, steps.length),
                      style: context.type.label.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          body: ListView(
            controller: _scroll,
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            children: [
              if (running) ...[
                _Card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.fixRecheckRunning,
                        style: context.type.title.copyWith(
                          color: scheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.fixRecheckRunningBody,
                        style: context.type.bodySmall.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ProgressSteps(
                        currentStep: state.currentStep,
                        progress: state.progress,
                        findings: state.findings,
                        speedSample: state.speedSample,
                        onStop:
                            () => context.read<DiagnosticsBloc>().add(
                              const DiagnosticsStopped(),
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
              ],
              if (result != null) ...[
                _ResultCard(
                  comparison: const FixOutcomeEvaluator().compare(
                    target: widget.category,
                    before: widget.before,
                    after: result,
                  ),
                ),
                const SizedBox(height: 14),
              ],
              if (failed) ...[
                _Card(
                  child: Text(
                    l10n.fixRecheckFailed,
                    style: context.type.body.copyWith(color: scheme.onSurface),
                  ),
                ),
                const SizedBox(height: 14),
              ],
              _WhatHappenedCard(
                category: widget.category,
                before: widget.before,
                recommendedChannel: widget.recommendedChannel,
              ),
              const SizedBox(height: 18),
              if (steps.isNotEmpty) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Text(
                    l10n.fixStepsTitle,
                    style: context.type.label.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                for (var i = 0; i < steps.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _StepCard(
                      index: i + 1,
                      text: steps[i].text,
                      done: _done.contains(i),
                      onToggle:
                          () => setState(
                            () =>
                                _done.contains(i)
                                    ? _done.remove(i)
                                    : _done.add(i),
                          ),
                      actionLabel:
                          steps[i].action == null
                              ? null
                              : _actionLabel(l10n, steps[i].action!),
                      actionIcon:
                          steps[i].action == null
                              ? null
                              : _actionIcon(steps[i].action!),
                      onAction:
                          steps[i].action == null
                              ? null
                              : () => _runAction(steps[i].action!),
                    ),
                  ),
              ],
              if (_touchesRouter(widget.category)) ...[
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Text(
                    l10n.fixHandsOffNote,
                    style: context.type.caption.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
              if (expert != null) ...[
                const SizedBox(height: 8),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton(
                    onPressed: expert.$2,
                    child: Text(expert.$1),
                  ),
                ),
              ],
            ],
          ),
          bottomNavigationBar: _Footer(
            running: running,
            hasResult: result != null,
            dataCost: _dataCost(l10n),
            onRecheck: _recheck,
            onDone: () => Navigator.of(context).maybePop(true),
          ),
        );
      },
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: child,
    );
  }
}

class _WhatHappenedCard extends StatelessWidget {
  const _WhatHappenedCard({
    required this.category,
    required this.before,
    required this.recommendedChannel,
  });

  final RootCauseCategory category;
  final DiagnosisResult before;
  final int? recommendedChannel;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    String? evidence;
    for (final e in before.allEvidence) {
      if (e.category == category) evidence = e.metricText(l10n);
    }
    final channel = recommendedChannel;

    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.fixWhatHappened,
            style: context.type.label.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 8),
          Text(
            category.description(l10n),
            style: context.type.body.copyWith(color: scheme.onSurface),
          ),
          if (evidence != null && evidence.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              l10n.statusMeasured(evidence),
              style: context.type.bodySmall.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
          if (category == RootCauseCategory.crowdedChannel &&
              channel != null) ...[
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: context.semantic.fillOf(SemanticTone.good),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                l10n.fixRecommendedChannel(channel),
                style: context.type.section.copyWith(
                  color: context.semantic.good,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  const _StepCard({
    required this.index,
    required this.text,
    required this.done,
    required this.onToggle,
    this.actionLabel,
    this.actionIcon,
    this.onAction,
  });

  final int index;
  final String text;
  final bool done;
  final VoidCallback onToggle;
  final String? actionLabel;
  final IconData? actionIcon;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final good = context.semantic.good;

    return Container(
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            checked: done,
            button: true,
            child: InkWell(
              onTap: onToggle,
              borderRadius: BorderRadius.circular(18),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      width: 32,
                      height: 32,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: done ? good : Colors.transparent,
                        border: Border.all(
                          color: done ? good : scheme.outline,
                          width: 1.5,
                        ),
                      ),
                      child:
                          done
                              ? Icon(
                                Icons.check_rounded,
                                size: 18,
                                color: scheme.surface,
                              )
                              : Text(
                                '$index',
                                style: context.type.label.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: Text(
                          text,
                          style: context.type.body.copyWith(
                            color: scheme.onSurface,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (actionLabel != null && onAction != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(58, 0, 14, 14),
              child: Material(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(12),
                child: InkWell(
                  onTap: onAction,
                  borderRadius: BorderRadius.circular(12),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 48),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              actionLabel!,
                              style: context.type.section.copyWith(
                                color: scheme.onPrimaryContainer,
                              ),
                            ),
                          ),
                          if (actionIcon != null)
                            Icon(
                              actionIcon,
                              size: 18,
                              color: scheme.onPrimaryContainer,
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.comparison});

  final FixComparison comparison;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final c = comparison;

    final (tone, icon, title, body) = switch (c.outcome) {
      FixOutcome.fixed => (
        SemanticTone.good,
        Icons.check_circle_outline_rounded,
        l10n.fixResultFixed,
        l10n.fixResultFixedBody,
      ),
      FixOutcome.improved => (
        SemanticTone.warning,
        Icons.trending_up_rounded,
        l10n.fixResultImproved,
        l10n.fixResultImprovedBody,
      ),
      FixOutcome.unchanged => (
        SemanticTone.neutral,
        Icons.info_outline_rounded,
        l10n.fixResultUnchanged,
        l10n.fixResultUnchangedBody,
      ),
    };
    final color = context.semantic.of(tone);

    String mbps(double? v) => v == null ? '—' : '${v.toStringAsFixed(0)} Mbps';
    final metricBefore = c.evidenceBefore?.metricText(l10n);
    final metricAfter = c.evidenceAfter?.metricText(l10n);
    final hasDownload =
        c.downloadBeforeMbps != null || c.downloadAfterMbps != null;
    final next =
        c.primaryAfter != RootCauseCategory.healthy &&
                c.primaryAfter != c.target
            ? c.primaryAfter
            : null;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: color, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 28),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: context.type.hero.copyWith(
                    fontSize: 24,
                    color: scheme.onSurface,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            body,
            style: context.type.body.copyWith(color: scheme.onSurfaceVariant),
          ),
          if (metricBefore != null || metricAfter != null || hasDownload) ...[
            const SizedBox(height: 14),
            _CompareRow(
              label: l10n.fixBefore,
              value: [
                if (metricBefore != null) metricBefore,
                if (hasDownload) mbps(c.downloadBeforeMbps),
              ].join('\n'),
            ),
            const SizedBox(height: 8),
            _CompareRow(
              label: l10n.fixAfter,
              value: [
                if (metricBefore != null) metricAfter ?? '—',
                if (hasDownload) mbps(c.downloadAfterMbps),
              ].join('\n'),
              emphasised: true,
            ),
          ],
          if (next != null) ...[
            const SizedBox(height: 12),
            Text(
              l10n.fixNextCause(next.statusTitle(l10n)),
              style: context.type.bodySmall.copyWith(color: scheme.onSurface),
            ),
          ],
        ],
      ),
    );
  }
}

class _CompareRow extends StatelessWidget {
  const _CompareRow({
    required this.label,
    required this.value,
    this.emphasised = false,
  });

  final String label;
  final String value;
  final bool emphasised;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 64,
          child: Text(
            label,
            style: context.type.label.copyWith(color: scheme.onSurfaceVariant),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: context.type.bodySmall.copyWith(
              color: scheme.onSurface,
              fontWeight: emphasised ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({
    required this.running,
    required this.hasResult,
    required this.dataCost,
    required this.onRecheck,
    required this.onDone,
  });

  final bool running;
  final bool hasResult;
  final String dataCost;
  final VoidCallback onRecheck;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    if (running) return const SizedBox.shrink();

    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: scheme.outlineVariant)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (hasResult) ...[
              FilledButton(
                onPressed: onDone,
                child: Text(l10n.fixBackToStatus),
              ),
              TextButton(onPressed: onRecheck, child: Text(l10n.fixTryAgain)),
            ] else ...[
              FilledButton.icon(
                onPressed: onRecheck,
                icon: const Icon(Icons.refresh_rounded),
                label: Text(l10n.fixRecheckCta),
              ),
              const SizedBox(height: 6),
              Text(
                dataCost,
                textAlign: TextAlign.center,
                style: context.type.caption.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
