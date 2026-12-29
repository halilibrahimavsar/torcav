import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/motion/motion.dart';
import '../../../../core/platform/router_admin_page.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/semantic_colors.dart';
import '../../../../core/theme/state_field_palette.dart';
import '../../../../core/theme/widgets/guide_layout.dart';
import '../../../../core/theme/widgets/plain_row.dart';
import '../../../../core/utils/local_number.dart';
import '../../../one_tap/presentation/widgets/one_tap_card.dart';
import '../../../performance/domain/entities/speed_test_budget.dart';
import '../../../performance/domain/services/home_line_samples.dart';
import '../../../security/presentation/pages/router_hardening_wizard_page.dart';
import '../../domain/entities/diagnosis_result.dart';
import '../../domain/entities/root_cause_category.dart';
import '../../domain/services/fix_outcome.dart';
import '../../domain/services/plan_pattern.dart';
import '../../../performance/presentation/widgets/speed_test_data_prompt.dart';
import '../bloc/diagnostics_bloc.dart';
import '../bloc/diagnostics_event.dart';
import '../bloc/diagnostics_state.dart';
import '../extensions/root_cause_labels.dart';
import '../widgets/plan_bars.dart';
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

class _Step {
  const _Step(this.text, [this.action]);

  final String text;
  final _StepAction? action;
}

/// Steps per cause. The sentences are the Speed Doctor's own fix list, so the
/// two never give different advice; this adds the button that does the step.
List<_Step> _stepsFor(AppLocalizations l10n, RootCauseCategory c) =>
    switch (c) {
      RootCauseCategory.noInternet => [
        _Step(l10n.sdNoInternetHowToFix1),
        _Step(l10n.sdNoInternetHowToFix2),
        _Step(l10n.sdNoInternetHowToFix3),
        _Step(l10n.sdNoInternetHowToFix4),
      ],
      RootCauseCategory.crowdedChannel => [
        _Step(l10n.sdCrowdedChannelHowToFix1, _StepAction.openRouter),
        _Step(l10n.sdCrowdedChannelHowToFix2),
        _Step(l10n.sdCrowdedChannelHowToFix3),
        _Step(l10n.sdCrowdedChannelHowToFix4),
      ],
      RootCauseCategory.weakSignal => [
        _Step(l10n.sdWeakSignalHowToFix1),
        _Step(l10n.sdWeakSignalHowToFix2, _StepAction.heatmap),
        _Step(l10n.sdWeakSignalHowToFix3),
        _Step(l10n.sdWeakSignalHowToFix4),
      ],
      RootCauseCategory.wifiLinkLimited => [
        _Step(l10n.sdWifiLinkLimitedHowToFix1),
        _Step(l10n.sdWifiLinkLimitedHowToFix2),
        _Step(l10n.sdWifiLinkLimitedHowToFix3),
        _Step(l10n.sdWifiLinkLimitedHowToFix4),
      ],
      RootCauseCategory.bufferbloat => [
        _Step(l10n.sdBufferbloatHowToFix1, _StepAction.openRouter),
        _Step(l10n.sdBufferbloatHowToFix2),
        _Step(l10n.sdBufferbloatHowToFix3),
        _Step(l10n.sdBufferbloatHowToFix4),
      ],
      RootCauseCategory.ispSlow => [
        _Step(l10n.sdIspSlowHowToFix1),
        _Step(l10n.sdIspSlowHowToFix2),
        _Step(l10n.sdIspSlowHowToFix3),
        _Step(l10n.sdIspSlowHowToFix4, _StepAction.planReport),
      ],
      RootCauseCategory.mobileSlow => [
        _Step(l10n.sdMobileSlowHowToFix1),
        _Step(l10n.sdMobileSlowHowToFix2),
        _Step(l10n.sdMobileSlowHowToFix3),
        _Step(l10n.sdMobileSlowHowToFix4),
      ],
      RootCauseCategory.slowDns => [
        _Step(l10n.sdSlowDnsHowToFix1, _StepAction.dnsOptimizer),
        _Step(l10n.sdSlowDnsHowToFix3, _StepAction.openRouter),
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

  /// Past results against the plan, for the causes the line is blamed for.
  PlanPattern? _pattern;

  @override
  void initState() {
    super.initState();
    if (widget.category == RootCauseCategory.ispSlow) unawaited(_loadPattern());
  }

  Future<void> _loadPattern() async {
    final samples = await getIt<HomeLineSamples>().recent(
      limit: PlanPattern.maxSamples,
    );
    final pattern = PlanPattern.of(samples, widget.before.inputs.planMbps);
    // A pattern that shows the line mostly keeping its promise would argue
    // against the page it is on; the single finding speaks then.
    if (pattern == null || pattern.short * 2 < pattern.count) return;
    if (mounted) setState(() => _pattern = pattern);
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _recheck() async {
    if (!await confirmSpeedTestData(context) || !mounted) return;
    context.read<DiagnosticsBloc>().add(const DiagnosticsStarted());
    if (_scroll.hasClients) {
      unawaited(
        _scroll.animateTo(
          0,
          duration: Motion.of(context, Motion.medium),
          curve: Motion.standard,
        ),
      );
    }
  }

  Future<void> _openRouterPage() =>
      openRouterAdminPage(context, widget.gateway);

  void _runAction(_StepAction action) {
    switch (action) {
      case _StepAction.openRouter:
        unawaited(_openRouterPage());
      case _StepAction.dnsOptimizer:
        unawaited(context.push(AppRoutes.fastDns));
      case _StepAction.planReport:
        unawaited(context.push(AppRoutes.providerReport));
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

  /// The detailed tool for this cause, for whoever wants the numbers.
  (String, VoidCallback)? _expertLink(AppLocalizations l10n) => switch (widget
      .category) {
    RootCauseCategory.crowdedChannel ||
    RootCauseCategory.weakSignal ||
    RootCauseCategory.wifiLinkLimited => (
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
    RootCauseCategory.noInternet ||
    RootCauseCategory.ispSlow ||
    RootCauseCategory.mobileSlow ||
    RootCauseCategory.healthy => null,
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

    return BlocBuilder<DiagnosticsBloc, DiagnosticsState>(
      builder: (context, state) {
        if (state.status == DiagnosticsStatus.running) {
          return GuideLayout(
            tone: FieldTone.none,
            controller: _scroll,
            title: l10n.fixRecheckRunning,
            body: l10n.fixRecheckRunningBody,
            children: [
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
          );
        }

        final result =
            state.status == DiagnosticsStatus.ready ? state.result : null;
        if (result != null) {
          final comparison = const FixOutcomeEvaluator().compare(
            target: widget.category,
            before: widget.before,
            after: result,
          );
          final (tone, title, body) = _verdict(l10n, comparison.outcome);
          final stillThere = comparison.outcome != FixOutcome.fixed;
          return GuideLayout(
            tone: tone,
            controller: _scroll,
            title: title,
            body: body,
            footer: GuideFooter(
              primary: l10n.fixBackToStatus,
              onPrimary: () => Navigator.of(context).maybePop(true),
              secondary: l10n.fixTryAgain,
              onSecondary: _recheck,
            ),
            children: [
              _BeforeAfter(comparison: comparison),
              // What is left to try, while there is still a reason to.
              if (stillThere) ..._steps(l10n),
            ],
          );
        }

        final pattern = _pattern;
        final phoneFixes = widget.category == RootCauseCategory.slowDns;
        final phoneCard = OneTapCard.forCause(
          diagnosis: widget.before,
          cause: widget.category,
        );
        return GuideLayout(
          tone:
              widget.category == RootCauseCategory.noInternet
                  ? FieldTone.off
                  : FieldTone.slow,
          controller: _scroll,
          title:
              pattern == null
                  ? widget.category.statusTitle(l10n)
                  : pattern.allShort
                  ? l10n.guidePatternAll(pattern.count)
                  : l10n.guidePatternSome(pattern.count, pattern.short),
          body:
              pattern == null
                  ? widget.category.statusCause(l10n)
                  : l10n.guidePatternBody(
                    pattern.best.fixed(0),
                    pattern.median.fixed(0),
                  ),
          fieldChild:
              pattern == null
                  ? null
                  : (context, colors) =>
                      PlanBars(pattern: pattern, colors: colors),
          footer: GuideFooter(
            primary: l10n.fixRecheckCta,
            onPrimary: _recheck,
            note: _dataCost(l10n),
          ),
          children: [
            if (state.status == DiagnosticsStatus.failure) ...[
              Text(
                l10n.fixRecheckFailed,
                style: context.type.section.copyWith(
                  color: context.semantic.critical,
                ),
              ),
              const SizedBox(height: 16),
            ],
            // When the phone itself can fix it, that button is the first thing
            // to try. Otherwise what the phone offers is an extra, and the
            // steps come first.
            if (phoneFixes) phoneCard,
            ..._steps(l10n),
            if (!phoneFixes) ...[const SizedBox(height: 20), phoneCard],
          ],
        );
      },
    );
  }

  (FieldTone, String, String) _verdict(AppLocalizations l10n, FixOutcome o) =>
      switch (o) {
        FixOutcome.fixed => (
          FieldTone.good,
          l10n.fixResultFixed,
          l10n.fixResultFixedBody,
        ),
        FixOutcome.improved => (
          FieldTone.slow,
          l10n.fixResultImproved,
          l10n.fixResultImprovedBody,
        ),
        FixOutcome.unchanged => (
          widget.category == RootCauseCategory.noInternet
              ? FieldTone.off
              : FieldTone.slow,
          l10n.fixResultUnchanged,
          l10n.fixResultUnchangedBody,
        ),
        FixOutcome.notMeasured => (
          FieldTone.none,
          l10n.fixResultNotMeasured,
          l10n.fixResultNotMeasuredBody,
        ),
      };

  List<Widget> _steps(AppLocalizations l10n) {
    final steps = _stepsFor(l10n, widget.category);
    if (steps.isEmpty) return const [];
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    final channel = widget.recommendedChannel;
    final expert = _expertLink(l10n);
    return [
      GuideSectionTitle(l10n.guideStepsTitle),
      if (widget.category == RootCauseCategory.crowdedChannel &&
          channel != null) ...[
        const SizedBox(height: 4),
        Text(
          l10n.fixRecommendedChannel(channel),
          style: context.type.body.copyWith(fontWeight: FontWeight.w700),
        ),
      ],
      for (final (i, step) in steps.indexed)
        GuideStep(
          text: step.text,
          done: _done.contains(i),
          onToggle:
              () => setState(
                () => _done.contains(i) ? _done.remove(i) : _done.add(i),
              ),
          actionLabel:
              step.action == null ? null : _actionLabel(l10n, step.action!),
          onAction: step.action == null ? null : () => _runAction(step.action!),
        ),
      if (_touchesRouter(widget.category)) ...[
        const SizedBox(height: 14),
        Text(
          l10n.fixHandsOffNote,
          style: context.type.bodySmall.copyWith(color: muted),
        ),
      ],
      if (expert != null) ...[
        const SizedBox(height: 4),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: TextButton(
            style: TextButton.styleFrom(padding: EdgeInsets.zero),
            onPressed: expert.$2,
            child: Text(expert.$1),
          ),
        ),
      ],
    ];
  }
}

/// The two runs side by side, and what to look at next.
class _BeforeAfter extends StatelessWidget {
  const _BeforeAfter({required this.comparison});

  final FixComparison comparison;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = comparison;
    String mbps(double? v) => v == null ? '—' : '${v.fixed(0)} Mbps';
    final metricBefore = c.evidenceBefore?.metricText(l10n);
    final metricAfter = c.evidenceAfter?.metricText(l10n);
    final hasDownload =
        c.downloadBeforeMbps != null || c.downloadAfterMbps != null;
    final next =
        c.primaryAfter != RootCauseCategory.healthy &&
                c.primaryAfter != c.target
            ? c.primaryAfter
            : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (hasDownload || metricBefore != null) ...[
          PlainRow(
            title: l10n.fixBefore,
            value: hasDownload ? mbps(c.downloadBeforeMbps) : null,
            subtitle: metricBefore,
          ),
          PlainRow(
            title: l10n.fixAfter,
            value: hasDownload ? mbps(c.downloadAfterMbps) : null,
            subtitle: metricBefore == null ? null : metricAfter,
          ),
        ],
        if (next != null) ...[
          const SizedBox(height: 14),
          Text(
            l10n.fixNextCause(next.statusTitle(l10n)),
            style: context.type.body.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ],
        const SizedBox(height: 24),
      ],
    );
  }
}
