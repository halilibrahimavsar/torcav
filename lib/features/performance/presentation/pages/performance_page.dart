import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/presentation/widgets/status_panel.dart';
import '../../../../core/settings/app_settings.dart';
import '../../../../core/settings/app_settings_store.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/neon_widgets.dart';
import '../../../cellular/presentation/widgets/connection_compare_card.dart';
import '../../../diagnostics/presentation/pages/speed_doctor_page.dart';
import '../../domain/entities/speed_test_failure.dart';
import '../../domain/entities/speed_test_progress.dart';
import '../../domain/services/measurement_context_service.dart';
import '../bloc/performance_bloc.dart';
import '../widgets/activity_fit_card.dart';
import '../widgets/plan_speed_sheet.dart';
import '../widgets/plan_verdict_line.dart';
import '../widgets/speed_result_details.dart';
import '../widgets/speed_stage/speed_test_stage.dart';
import '../widgets/speed_test_data_prompt.dart';
import '../widgets/speed_test_history_section.dart';

class PerformancePage extends StatelessWidget {
  final bool showAppBar;

  /// Start a test as soon as the page opens — for "Run a speed test"
  /// buttons, where landing on an idle gauge would be one tap too many.
  final bool autoStart;

  const PerformancePage({
    super.key,
    this.showAppBar = true,
    this.autoStart = false,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<PerformanceBloc>(),
      child: _PerformanceView(showAppBar: showAppBar, autoStart: autoStart),
    );
  }
}

class _PerformanceView extends StatefulWidget {
  final bool showAppBar;
  final bool autoStart;
  const _PerformanceView({required this.showAppBar, required this.autoStart});

  @override
  State<_PerformanceView> createState() => _PerformanceViewState();
}

class _PerformanceViewState extends State<_PerformanceView> {
  final AppSettingsStore _settings = getIt<AppSettingsStore>();

  /// The plan is the home line's: it is only drawn on the dial when that is
  /// the line in use.
  bool _planApplies = false;

  @override
  void initState() {
    super.initState();
    unawaited(_readLine());
    if (widget.autoStart) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) unawaited(_start());
      });
    }
  }

  Future<void> _readLine() async {
    final on = await getIt<MeasurementContextService>().current();
    if (mounted) setState(() => _planApplies = on.countsForPlan());
  }

  Future<void> _start() async {
    final bloc = context.read<PerformanceBloc>();
    if (!await confirmSpeedTestData(context) || !mounted) return;
    unawaited(_readLine());
    bloc.add(StartSpeedTest());
  }

  void _stop() => context.read<PerformanceBloc>().add(StopSpeedTest());

  Future<void> _enterPlan() async {
    final mbps = await PlanSpeedSheet.show(context);
    if (mbps == null) return;
    _settings.update(_settings.value.copyWith(planDownloadMbps: mbps));
  }

  /// Hands the result to the one-button check, which reuses it instead of
  /// measuring again.
  void _findCause() {
    unawaited(
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => const SpeedDoctorPage(autoStart: true),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final content = StreamBuilder<AppSettings>(
      stream: _settings.changes,
      initialData: _settings.value,
      builder:
          (context, snapshot) => BlocBuilder<PerformanceBloc, PerformanceState>(
            builder:
                (context, state) => _buildBody(
                  context,
                  state,
                  snapshot.data ?? _settings.value,
                ),
          ),
    );
    if (!widget.showAppBar) return content;
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: Text(context.l10n.speedHubTitle)),
      body: SafeArea(child: content),
    );
  }

  Widget _buildBody(
    BuildContext context,
    PerformanceState state,
    AppSettings settings,
  ) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final progress = switch (state) {
      PerformanceRunning(:final progress) => progress,
      PerformanceSuccess(:final result) => result,
      _ => const SpeedTestProgress.idle(),
    };
    final success = state is PerformanceSuccess ? state : null;
    final planApplies = success?.measuredOn.countsForPlan() ?? _planApplies;
    final plan = planApplies ? settings.planDownloadMbps : null;
    final size = MediaQuery.sizeOf(context);

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        24,
        12,
        24,
        32 + MediaQuery.viewPaddingOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (state is PerformanceFailure)
            _FailurePanel(reason: state.reason, onRetry: _start)
          else ...[
            SpeedTestStage(
              progress: progress,
              planMbps: plan,
              onStart: _start,
              // On a short screen the results have to fit under the dial.
              maxDialSize: size.height < 800 ? 272 : 330,
            ),
            const SizedBox(height: 18),
          ],
          if (state is PerformanceInitial)
            Text(
              l10n.speedIdleHint,
              textAlign: TextAlign.center,
              style: context.type.bodySmall.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          if (state is PerformanceRunning)
            OutlinedButton.icon(
              key: const ValueKey('speed-stop'),
              onPressed: _stop,
              icon: const Icon(Icons.stop_rounded),
              label: Text(l10n.diagStopLabel),
            ),
          if (success != null) ...[
            Center(
              child: PlanVerdictLine(
                downloadMbps: progress.downloadMbps,
                measuredOn: success.measuredOn,
              ),
            ),
            const SizedBox(height: 16),
            StaggeredEntry(child: ActivityFitCard(result: progress)),
            const SizedBox(height: 14),
            StaggeredEntry(
              delay: const Duration(milliseconds: 60),
              child: _NextSteps(
                onFindCause: _findCause,
                onRepeat: _start,
                onEnterPlan:
                    planApplies && settings.planDownloadMbps == null
                        ? _enterPlan
                        : null,
              ),
            ),
            const SizedBox(height: 22),
            FoldableNeonSection(
              label: l10n.speedAllFigures,
              icon: Icons.insights_rounded,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SpeedResultDetails(
                    result: progress,
                    planMbps: plan,
                    mobile: success.measuredOn.isMobile,
                  ),
                  Text(
                    l10n.speedTestDisclaimer,
                    style: context.type.caption.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 28),
          SpeedTestHistorySection(refreshKey: success != null),
          const SizedBox(height: 28),
          const ConnectionCompareCard(),
        ],
      ),
    );
  }
}

/// What to do with a result: one main button, the rest quieter.
class _NextSteps extends StatelessWidget {
  const _NextSteps({
    required this.onFindCause,
    required this.onRepeat,
    this.onEnterPlan,
  });

  final VoidCallback onFindCause;
  final VoidCallback onRepeat;
  final VoidCallback? onEnterPlan;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton.icon(
          key: const ValueKey('speed-find-cause'),
          onPressed: onFindCause,
          icon: const Icon(Icons.auto_fix_high_rounded),
          label: Text(l10n.speedFindCauseCta),
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          key: const ValueKey('speed-repeat'),
          onPressed: onRepeat,
          icon: const Icon(Icons.refresh_rounded),
          label: Text(l10n.speedTestAgain),
        ),
        if (onEnterPlan != null)
          TextButton.icon(
            key: const ValueKey('speed-enter-plan'),
            onPressed: onEnterPlan,
            icon: const Icon(Icons.receipt_long_rounded),
            label: Text(l10n.planSpeedEnterCta),
          ),
      ],
    );
  }
}

class _FailurePanel extends StatelessWidget {
  const _FailurePanel({required this.reason, required this.onRetry});

  final SpeedTestFailureReason reason;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final offline = reason == SpeedTestFailureReason.offline;
    return Padding(
      key: ValueKey('speed-failure-${reason.name}'),
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: StatusPanel(
        icon: offline ? Icons.public_off_rounded : Icons.cloud_off_outlined,
        title: offline ? l10n.speedFailOfflineTitle : l10n.speedFailBusyTitle,
        message: offline ? l10n.speedFailOfflineBody : l10n.speedFailBusyBody,
        shape: StatusPanelShape.inline,
        actionLabel: l10n.retry,
        onAction: onRetry,
      ),
    );
  }
}
