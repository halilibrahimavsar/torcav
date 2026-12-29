import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/platform/phone_country.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/state_field_palette.dart';
import '../../../../core/theme/widgets/guide_layout.dart';
import '../../../../core/theme/widgets/plain_row.dart';
import '../../../../core/utils/local_number.dart';
import '../../../diagnostics/domain/services/plan_pattern.dart';
import '../../../diagnostics/presentation/widgets/plan_bars.dart';
import '../../domain/entities/isp_evidence_labels.dart';
import '../../domain/entities/plan_comparison.dart';
import '../bloc/plan_comparison_cubit.dart';
import '../widgets/plan_speed_sheet.dart';

/// Samples across days and times of day that make a report hard to wave
/// away as "a bad moment". Ten is what complaint guides commonly ask for;
/// it is a target for the user, not a legal threshold.
const strongEvidenceSamples = 10;

/// Below this the text is a list of measurements, not evidence of anything.
const minEvidenceSamples = 3;

/// "I'm calling my provider": what the plan promises, what the home line
/// measured, and the text to send them.
class ProviderReportPage extends StatelessWidget {
  const ProviderReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<PlanComparisonCubit>()..load(),
      child: const _ReportView(),
    );
  }
}

class _ReportView extends StatefulWidget {
  const _ReportView();

  @override
  State<_ReportView> createState() => _ReportViewState();
}

class _ReportViewState extends State<_ReportView> {
  /// BTK, e-Devlet and the arbitration committee help only in Türkiye.
  bool _inTurkiye = false;

  @override
  void initState() {
    super.initState();
    unawaited(
      PhoneCountry.isTurkiye().then((value) {
        if (mounted) setState(() => _inTurkiye = value);
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlanComparisonCubit, PlanComparisonState>(
      builder:
          (context, state) => switch (state) {
            PlanComparisonInitial() => const Scaffold(
              backgroundColor: Colors.transparent,
            ),
            PlanComparisonNoPlan() => _noPlan(context),
            PlanComparisonLoaded(:final comparison) =>
              comparison.sampleCount == 0
                  ? _noTests(context, comparison)
                  : _report(context, comparison),
          },
    );
  }

  Widget _noPlan(BuildContext context) {
    final l10n = context.l10n;
    return GuideLayout(
      tone: FieldTone.none,
      title: l10n.providerNoPlanTitle,
      body: l10n.providerNoPlanBody,
      children: [
        FilledButton(
          key: const ValueKey('provider-enter-plan'),
          onPressed: () => unawaited(_editPlan(context, null)),
          child: Text(l10n.planSpeedEnterCta),
        ),
      ],
    );
  }

  Widget _noTests(BuildContext context, PlanComparison c) {
    final l10n = context.l10n;
    return GuideLayout(
      tone: FieldTone.none,
      title: l10n.providerNoTestsTitle,
      body: l10n.providerNoTestsBody,
      footer: GuideFooter(
        primary: l10n.providerMeasure,
        onPrimary: () => _measure(context),
      ),
      children: [_planRow(context, c)],
    );
  }

  Widget _report(BuildContext context, PlanComparison c) {
    final l10n = context.l10n;
    final short = c.verdict != PlanVerdict.delivering;
    final pattern = PlanPattern.fromOldest(c.recentDownloadsMbps, c.planMbps);
    final (tone, title) = switch (c.verdict) {
      PlanVerdict.underDelivering => (FieldTone.slow, l10n.providerUnderTitle),
      PlanVerdict.acceptable => (FieldTone.slow, l10n.providerBelowTitle),
      _ => (FieldTone.good, l10n.providerGoodTitle),
    };

    return GuideLayout(
      tone: tone,
      title: title,
      body: l10n.providerAverageBody(
        _mbps(c.avgDownloadMbps),
        _mbps(c.planMbps),
      ),
      fieldChild:
          pattern == null
              ? null
              : (context, colors) => PlanBars(pattern: pattern, colors: colors),
      footer:
          short
              ? GuideFooter(
                primary: l10n.providerShare,
                onPrimary: () => unawaited(_share(context, c)),
                secondary: l10n.providerMeasureAgain,
                onSecondary: () => _measure(context),
              )
              : GuideFooter(
                primary: l10n.providerMeasureAgain,
                onPrimary: () => _measure(context),
              ),
      children: [
        PlainRow(
          title: l10n.providerTestsRow,
          value: '${c.sampleCount}',
          subtitle:
              short && c.sampleCount < strongEvidenceSamples
                  ? l10n.providerMoreTests(strongEvidenceSamples)
                  : null,
        ),
        _planRow(context, c),
        if (short) ...[
          const SizedBox(height: 20),
          GuideSectionTitle(l10n.ispEvidenceNextStepsHeader),
          for (final step in _nextSteps(l10n))
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Text(step, style: context.type.body),
            ),
        ],
      ],
    );
  }

  Widget _planRow(BuildContext context, PlanComparison c) {
    final scheme = Theme.of(context).colorScheme;
    return PlainRow(
      key: const ValueKey('provider-plan'),
      title: context.l10n.settingsPlanSpeed,
      value: '${_mbps(c.planMbps)} Mbps',
      trailing: Icon(
        Icons.chevron_right_rounded,
        color: scheme.onSurfaceVariant,
      ),
      onTap: () => unawaited(_editPlan(context, c.planMbps)),
    );
  }

  /// The cubit reloads by itself when the new result is saved.
  void _measure(BuildContext context) =>
      unawaited(context.push('${AppRoutes.speedHub}?mode=test'));

  Future<void> _editPlan(BuildContext context, double? current) async {
    final cubit = context.read<PlanComparisonCubit>();
    final mbps = await PlanSpeedSheet.show(context, current: current);
    if (mbps != null) cubit.setPlanSpeed(mbps);
  }

  Future<void> _share(BuildContext context, PlanComparison c) async {
    final l10n = context.l10n;
    final few = c.sampleCount < minEvidenceSamples;
    final text = await context.read<PlanComparisonCubit>().composeIspEvidence(
      IspEvidenceLabels(
        title: few ? l10n.ispEvidenceTitleFew : l10n.ispEvidenceTitle,
        generatedAtLabel: l10n.ispEvidenceGeneratedAt,
        planLabel: l10n.planSpeedPlanLabel,
        averageLabel: l10n.planSpeedMeasuredLabel,
        bestLabel: l10n.ispEvidenceBest,
        percentOfPlan: l10n.planSpeedPercentOfPlan(
          (c.deliveredRatio * 100).round(),
        ),
        samplesHeader: l10n.ispEvidenceSamples,
        disclaimer:
            few ? l10n.ispEvidenceDisclaimerFew : l10n.ispEvidenceDisclaimer,
        spreadLabel: l10n.ispEvidenceSpread,
        eveningLabel: l10n.ispEvidenceEvening,
        daytimeLabel: l10n.ispEvidenceDaytime,
        testsCount: l10n.ispEvidenceTestsCount,
        serverLine: l10n.ispEvidenceServer,
        measuredOnLine: l10n.ispEvidenceMeasuredOn,
        wifiLinkLine: l10n.ispEvidenceWifiLink,
        nextStepsHeader: l10n.ispEvidenceNextStepsHeader,
        nextSteps: _nextSteps(l10n),
      ),
    );
    if (text != null) {
      await SharePlus.instance.share(ShareParams(text: text));
    }
  }

  List<String> _nextSteps(AppLocalizations l10n) => [
    l10n.ispEvidenceStepIsp,
    if (_inTurkiye) ...[
      l10n.ispEvidenceStepBtkTest,
      l10n.ispEvidenceStepEscalate,
    ] else ...[
      l10n.ispEvidenceStepOfficialTest,
      l10n.ispEvidenceStepRegulator,
    ],
  ];

  static String _mbps(double v) => v.fixed(v >= 100 || v % 1 == 0 ? 0 : 1);
}
