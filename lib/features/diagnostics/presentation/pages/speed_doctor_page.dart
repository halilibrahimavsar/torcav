import 'dart:async';

import 'package:flutter/material.dart';
import 'package:torcav/core/theme/app_typography.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../core/extensions/context_extensions.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/neon_widgets.dart';
import '../../../../core/l10n/task_label_helper.dart';
import '../../../../core/motion/motion.dart';
import '../../../one_tap/presentation/widgets/one_tap_card.dart';
import '../../../performance/domain/entities/speed_test_budget.dart';
import '../../../performance/presentation/widgets/speed_stage/speed_test_stage.dart';
import '../../../performance/presentation/widgets/speed_test_data_prompt.dart';
import '../../../wifi_scan/domain/services/channel_rating_engine.dart';
import '../../domain/entities/diagnosis_record.dart';
import '../../domain/entities/diagnosis_report_labels.dart';
import '../../domain/entities/diagnosis_result.dart';
import '../../domain/entities/root_cause_category.dart';
import '../../domain/services/diagnosis_report_composer.dart';
import '../extensions/root_cause_labels.dart';
import '../bloc/diagnostics_bloc.dart';
import '../bloc/diagnostics_event.dart';
import '../bloc/diagnostics_state.dart';
import '../widgets/evidence_card.dart';
import '../widgets/last_diagnosis_card.dart';
import '../widgets/primary_cause_card.dart';
import '../widgets/progress_steps.dart';
import 'fix_guide_page.dart';
import 'package:torcav/core/presentation/widgets/status_panel.dart';

/// "Measure and fix": one button that measures the connection, names what
/// slows it down, says what Torcav will do about it on this phone, and does
/// it after one more tap.
class SpeedDoctorPage extends StatelessWidget {
  /// When [showAppBar] is false the page omits its own [AppBar] — used when it
  /// is embedded as the Diagnose tab of the unified Speed hub.
  const SpeedDoctorPage({
    super.key,
    this.showAppBar = true,
    this.autoStart = false,
  });

  final bool showAppBar;

  /// Starts measuring as soon as the page opens, for buttons that promised
  /// exactly that.
  final bool autoStart;

  /// A speed test this recent, on the same connection, is used as it is.
  static const reuseSpeedTest = Duration(minutes: 3);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (_) =>
              getIt<DiagnosticsBloc>()
                ..add(const DiagnosticsHistoryRequested()),
      child: _SpeedDoctorView(showAppBar: showAppBar, autoStart: autoStart),
    );
  }
}

class _SpeedDoctorView extends StatefulWidget {
  const _SpeedDoctorView({required this.showAppBar, required this.autoStart});

  final bool showAppBar;
  final bool autoStart;

  @override
  State<_SpeedDoctorView> createState() => _SpeedDoctorViewState();
}

class _SpeedDoctorViewState extends State<_SpeedDoctorView> {
  @override
  void initState() {
    super.initState();
    if (widget.autoStart) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) unawaited(_start(reuse: SpeedDoctorPage.reuseSpeedTest));
      });
    }
  }

  Future<void> _start({Duration? reuse}) async {
    final bloc = context.read<DiagnosticsBloc>();
    if (!await confirmSpeedTestData(context) || !mounted) return;
    bloc.add(DiagnosticsStarted(reuseSpeedTestWithin: reuse));
  }

  void _stop() =>
      context.read<DiagnosticsBloc>().add(const DiagnosticsStopped());

  /// Opens the steps for what is left to the user. The guide re-measures and
  /// compares by itself.
  Future<void> _openGuide(
    DiagnosisResult result,
    RootCauseCategory cause,
  ) async {
    final connected = result.inputs.connectedNetwork;
    final better =
        connected == null
            ? null
            : ChannelRatingEngine.clearlyBetter(
              getIt<ChannelRatingEngine>().calculateRatings(
                ChannelRatingEngine.neighboursOf(
                  result.inputs.visibleNetworks,
                  bssid: connected.bssid,
                  ssid: connected.ssid,
                ),
              ),
              connected,
            );
    String? gateway;
    try {
      gateway = await getIt<NetworkInfo>().getWifiGatewayIP();
    } catch (_) {
      // The guide says so when the router page cannot be opened.
    }
    if (!mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder:
            (_) => FixGuidePage(
              category: cause,
              before: result,
              gateway: gateway,
              recommendedChannel: better?.channel,
            ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: widget.showAppBar ? AppBar(title: Text(l10n.oneTapTitle)) : null,
      body: BlocBuilder<DiagnosticsBloc, DiagnosticsState>(
        builder: (context, state) {
          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              20,
              8,
              20,
              32 + MediaQuery.viewPaddingOf(context).bottom,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (state.status == DiagnosticsStatus.idle) ...[
                  const _Header(),
                  const SizedBox(height: 20),
                  _IdleBody(
                    lastRecord: state.lastRecord,
                    onStart:
                        () => _start(reuse: SpeedDoctorPage.reuseSpeedTest),
                  ),
                  if (state.lastRecord != null) ...[
                    const SizedBox(height: 16),
                    LastDiagnosisCard(record: state.lastRecord!),
                  ],
                  const SizedBox(height: 22),
                  const _AboutSection(),
                ],
                if (state.status == DiagnosticsStatus.running)
                  _RunningBody(state: state, onStop: _stop),
                if (state.status == DiagnosticsStatus.ready &&
                    state.result != null)
                  _ResultBody(
                    state: state,
                    onRerun: _start,
                    onOpenGuide:
                        (cause) => unawaited(_openGuide(state.result!, cause)),
                  ),
                if (state.status == DiagnosticsStatus.failure)
                  StatusPanel.error(
                    context: context,
                    title: l10n.diagnosisFailed,
                    message: l10n.genericErrorMessage,
                    shape: StatusPanelShape.inline,
                    onRetry: _start,
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// What the button will do, before it is pressed.
class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final steps = [
      (Icons.speed_rounded, l10n.oneTapStepMeasure),
      (Icons.search_rounded, l10n.oneTapStepCause),
      (Icons.auto_fix_high_rounded, l10n.oneTapStepFix),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.speedDoctorTagline,
          style: context.type.hero.copyWith(
            fontSize: 24,
            color: scheme.onSurface,
          ),
        ),
        const SizedBox(height: 14),
        for (final (icon, text) in steps)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: [
                Icon(icon, size: 22, color: scheme.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    text,
                    style: context.type.body.copyWith(color: scheme.onSurface),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _IdleBody extends StatelessWidget {
  const _IdleBody({required this.onStart, this.lastRecord});

  final VoidCallback onStart;
  final DiagnosisRecord? lastRecord;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton.icon(
          key: const ValueKey('one-tap-start'),
          onPressed: onStart,
          icon: const Icon(Icons.auto_fix_high_rounded),
          label: Text(context.l10n.oneTapTitle),
        ),
        const SizedBox(height: 14),
        Text(
          _dataCost(context),
          style: GoogleFonts.schibstedGrotesk(
            color: theme.colorScheme.onSurfaceVariant,
            fontSize: 12,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  /// What the run will actually cost in data.
  ///
  /// The transfers are time-boxed, so the figure scales with the user's link:
  /// a fixed range would be wrong by an order of magnitude across the spread
  /// of connections this runs on. Their own last measurement is the best
  /// basis; without one, the text says what it is quoting.
  String _dataCost(BuildContext context) {
    final l10n = context.l10n;
    final download = lastRecord?.downloadMbps;
    final upload = lastRecord?.uploadMbps;
    if (download == null || download <= 0) {
      return l10n.speedDoctorDataCostUnknown(
        SpeedTestBudget.referenceMegabytes.round(),
      );
    }
    return l10n.speedDoctorDataCostKnown(
      SpeedTestBudget.megabytesAt(
        downloadMbps: download,
        // A run with no upload leg on record still performs one; quoting the
        // download alone would understate the cost.
        uploadMbps: (upload == null || upload <= 0) ? download / 4 : upload,
      ).round(),
    );
  }
}

class _RunningBody extends StatelessWidget {
  const _RunningBody({required this.state, required this.onStop});

  final DiagnosticsState state;
  final VoidCallback onStop;

  @override
  Widget build(BuildContext context) {
    final sample = state.speedSample;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // The dial comes in when there is a speed to show.
        AnimatedSize(
          duration: Motion.of(context, Motion.pageEnter),
          curve: Motion.enter,
          alignment: Alignment.topCenter,
          child:
              sample == null
                  ? const SizedBox(width: double.infinity)
                  : Padding(
                    padding: const EdgeInsets.only(bottom: 18),
                    child: SpeedTestStage(progress: sample, maxDialSize: 248),
                  ),
        ),
        ProgressSteps(
          currentStep: state.currentStep,
          progress: state.progress,
          findings: state.findings,
          speedSample: state.speedSample,
          onStop: onStop,
        ),
      ],
    );
  }
}

class _ResultBody extends StatelessWidget {
  const _ResultBody({
    required this.state,
    required this.onRerun,
    required this.onOpenGuide,
  });

  final DiagnosticsState state;
  final VoidCallback onRerun;
  final ValueChanged<RootCauseCategory> onOpenGuide;

  @override
  Widget build(BuildContext context) {
    final result = state.result!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        StaggeredEntry(child: PrimaryCauseCard(result: result)),
        const SizedBox(height: 14),
        StaggeredEntry(
          delay: const Duration(milliseconds: 60),
          child: OneTapCard(
            key: ValueKey(result.timestamp),
            diagnosis: result,
            onOpenGuide: onOpenGuide,
          ),
        ),
        const SizedBox(height: 18),
        if (result.allEvidence.isNotEmpty)
          FoldableNeonSection(
            label: context.l10n.evidenceLabel,
            icon: Icons.fact_check_outlined,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final evidence in result.allEvidence)
                  EvidenceCard(
                    evidence: evidence,
                    explanation: state.explanations[evidence.category],
                  ),
                const _AboutSection(),
              ],
            ),
          ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: onRerun,
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: Text(context.l10n.runAgain),
              ),
            ),
            if (state.lastRecord != null) ...[
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _shareDiagnosis(context, state.lastRecord!),
                  icon: const Icon(Icons.ios_share_rounded, size: 18),
                  label: Text(context.l10n.diagShareLabel),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }

  /// Plain text, matching `IspEvidenceComposer`'s reasoning: every support
  /// channel accepts it and the user can read exactly what leaves the device.
  Future<void> _shareDiagnosis(
    BuildContext context,
    DiagnosisRecord record,
  ) async {
    final l10n = context.l10n;
    final text = const DiagnosisReportComposer().compose(
      record: record,
      labels: DiagnosisReportLabels(
        title: l10n.diagReportTitle,
        generatedAtLabel: l10n.ispEvidenceGeneratedAt,
        networkLabel: l10n.diagReportNetwork,
        primaryCauseLabel: l10n.diagReportPrimaryCause,
        measurementsHeader: l10n.ispEvidenceSamples,
        findingsHeader: l10n.evidenceLabel,
        actionsHeader: l10n.diagReportActions,
        downloadLabel: l10n.downloadLabel,
        uploadLabel: l10n.uploadLabel,
        latencyLabel: l10n.latencyLabel,
        loadedLatencyLabel: l10n.loadedLatencyLabel,
        signalLabel: l10n.signalCaps,
        channelLabel: l10n.channelCaps,
        dnsLabel: l10n.diagReportDns,
        disclaimer: l10n.diagReportDisclaimer,
        causeTitles: {
          for (final category in RootCauseCategory.values)
            category: category.title(l10n),
        },
        actionLabels: _actionLabels(l10n, record),
      ),
    );
    await SharePlus.instance.share(ShareParams(text: text));
  }

  Map<String, String> _actionLabels(
    AppLocalizations l10n,
    DiagnosisRecord record,
  ) {
    final out = <String, String>{};
    for (final evidence in record.evidence) {
      for (final action in evidence.actions) {
        final label = TaskLabelHelper.title(l10n, action.labelKey);
        if (label != null) out[action.labelKey] = label;
      }
    }
    return out;
  }
}

class _AboutSection extends StatefulWidget {
  const _AboutSection();

  @override
  State<_AboutSection> createState() => _AboutSectionState();
}

class _AboutSectionState extends State<_AboutSection> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: theme.colorScheme.surface.withValues(alpha: 0.4),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            borderRadius: BorderRadius.circular(8),
            child: Row(
              children: [
                Icon(
                  _expanded
                      ? Icons.keyboard_arrow_up_rounded
                      : Icons.keyboard_arrow_down_rounded,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 6),
                Text(
                  context.l10n.aboutSpeedDoctorTitle,
                  style: GoogleFonts.schibstedGrotesk(
                    color: theme.colorScheme.primary,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          if (_expanded) ...[
            const SizedBox(height: 12),
            _AboutBlock(
              title: context.l10n.sdAboutWhatTitle,
              body: context.l10n.sdAboutWhatBody,
            ),
            const SizedBox(height: 10),
            _AboutBlock(
              title: context.l10n.sdAboutHowTitle,
              body: context.l10n.sdAboutHowBody,
              bullets: [
                context.l10n.sdAboutHowBullet1,
                context.l10n.sdAboutHowBullet2,
                context.l10n.sdAboutHowBullet3,
                context.l10n.sdAboutHowBullet4,
                context.l10n.sdAboutHowBullet5,
              ],
            ),
            const SizedBox(height: 10),
            _AboutBlock(
              title: context.l10n.sdAboutCategoriesTitle,
              body: '',
              bullets: [
                context.l10n.sdAboutCategoriesBullet1,
                context.l10n.sdAboutCategoriesBullet2,
                context.l10n.sdAboutCategoriesBullet3,
                context.l10n.sdAboutCategoriesBullet4,
                context.l10n.sdAboutCategoriesBullet5,
              ],
            ),
            const SizedBox(height: 10),
            _AboutBlock(
              title: context.l10n.sdAboutEstimateTitle,
              body: context.l10n.sdAboutEstimateBody,
            ),
          ],
        ],
      ),
    );
  }
}

class _AboutBlock extends StatelessWidget {
  const _AboutBlock({
    required this.title,
    required this.body,
    this.bullets = const [],
  });

  final String title;
  final String body;
  final List<String> bullets;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: context.type.label.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        if (body.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            body,
            style: GoogleFonts.schibstedGrotesk(
              color: theme.colorScheme.onSurface,
              fontSize: 13,
              height: 1.4,
            ),
          ),
        ],
        if (bullets.isNotEmpty) ...[
          const SizedBox(height: 6),
          for (final b in bullets)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: Icon(
                      Icons.chevron_right_rounded,
                      size: 14,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      b,
                      style: GoogleFonts.schibstedGrotesk(
                        color: theme.colorScheme.onSurface,
                        fontSize: 12,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ],
    );
  }
}
