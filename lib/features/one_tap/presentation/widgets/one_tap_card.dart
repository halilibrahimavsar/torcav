import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/motion/motion.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/semantic_colors.dart';
import '../../../diagnostics/domain/entities/diagnosis_result.dart';
import '../../../diagnostics/domain/entities/root_cause_category.dart';
import '../../../diagnostics/presentation/extensions/root_cause_labels.dart';
import '../../domain/entities/improvement.dart';
import '../../domain/services/one_tap_planner.dart';
import '../bloc/one_tap_cubit.dart';
import '../bloc/one_tap_state.dart';
import '../improvement_runner.dart';

/// What Torcav will do on this phone, in plain words, and one button that
/// does all of it. What only the user can do comes right after.
class OneTapCard extends StatelessWidget {
  const OneTapCard({super.key, required this.diagnosis, this.onOpenGuide})
    : _forCause = null;

  /// Inside the fix guide of [cause]: only what works on that cause, and
  /// nothing at all when there is no such thing.
  const OneTapCard.forCause({
    super.key,
    required this.diagnosis,
    required RootCauseCategory cause,
  }) : _forCause = cause,
       onOpenGuide = null;

  final DiagnosisResult diagnosis;
  final RootCauseCategory? _forCause;

  /// Opens the guide for the step that is left to the user.
  final ValueChanged<RootCauseCategory>? onOpenGuide;

  @override
  Widget build(BuildContext context) {
    final cause = _forCause;
    final only =
        cause == null
            ? const {...ImprovementKind.values}
            : OneTapPlanner.helping(cause);
    if (only.isEmpty) return const SizedBox.shrink();
    return BlocProvider(
      create: (_) {
        final cubit = getIt<OneTapCubit>();
        unawaited(cubit.prepare(diagnosis, only: only));
        return cubit;
      },
      child: _OneTapView(
        diagnosis: diagnosis,
        compact: cause != null,
        onOpenGuide: onOpenGuide,
      ),
    );
  }
}

class _OneTapView extends StatelessWidget {
  const _OneTapView({
    required this.diagnosis,
    required this.compact,
    required this.onOpenGuide,
  });

  final DiagnosisResult diagnosis;
  final bool compact;
  final ValueChanged<RootCauseCategory>? onOpenGuide;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OneTapCubit, OneTapState>(
      listenWhen: (a, b) => a.applying && !b.applying && !b.hasOpenItems,
      listener: (context, state) => HapticFeedback.mediumImpact(),
      builder: (context, state) {
        final cause = diagnosis.primaryCause;
        final guide = onOpenGuide;
        final leftToUser =
            guide != null &&
            cause != RootCauseCategory.healthy &&
            !(cause == RootCauseCategory.slowDns && state.handlesDns);
        final nothingToDo =
            !compact &&
            !state.preparing &&
            state.items.isEmpty &&
            cause == RootCauseCategory.healthy;
        return AnimatedSize(
          duration: Motion.of(context, Motion.medium),
          curve: Motion.standard,
          alignment: Alignment.topCenter,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (state.preparing && !compact) const _Preparing(),
              if (state.items.isNotEmpty) _PlanPanel(state: state),
              if (nothingToDo)
                _Note(
                  icon: Icons.check_circle_rounded,
                  tone: SemanticTone.good,
                  text: context.l10n.oneTapNothingToDo,
                ),
              if (leftToUser) ...[
                if (state.items.isNotEmpty || state.preparing)
                  const SizedBox(height: 14),
                _LeftToYou(cause: cause, onOpen: () => guide(cause)),
              ],
              if (compact && state.items.isNotEmpty) const SizedBox(height: 14),
            ],
          ),
        );
      },
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: scheme.surfaceContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: child,
    );
  }
}

class _Preparing extends StatelessWidget {
  const _Preparing();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return _Panel(
      child: Row(
        children: [
          const SizedBox.square(
            dimension: 20,
            child: CircularProgressIndicator(strokeWidth: 2.5),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              context.l10n.oneTapPreparing,
              style: context.type.body.copyWith(color: scheme.onSurface),
            ),
          ),
        ],
      ),
    );
  }
}

class _Note extends StatelessWidget {
  const _Note({required this.icon, required this.tone, required this.text});

  final IconData icon;
  final SemanticTone tone;
  final String text;

  @override
  Widget build(BuildContext context) {
    return _Panel(
      child: Row(
        children: [
          Icon(icon, color: context.semantic.of(tone)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: context.type.body.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PlanPanel extends StatelessWidget {
  const _PlanPanel({required this.state});

  final OneTapState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final cubit = context.read<OneTapCubit>();
    final open = state.hasOpenItems || state.applying;
    return _Panel(
      key: const ValueKey('one-tap-plan'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            open ? l10n.oneTapPlanTitle : l10n.oneTapDoneTitle,
            style: context.type.title.copyWith(color: scheme.onSurface),
          ),
          const SizedBox(height: 6),
          for (final item in state.items)
            _ItemRow(
              item: item,
              locked: state.applying,
              onToggle: () => cubit.toggle(item.kind),
              onUndo:
                  () => unawaited(
                    cubit.undo(
                      item.kind,
                      (kind) => turnOffImprovement(context, kind),
                    ),
                  ),
            ),
          if (open) ...[
            const SizedBox(height: 8),
            FilledButton.icon(
              key: const ValueKey('one-tap-apply'),
              onPressed:
                  state.canApply
                      ? () => unawaited(
                        cubit.apply(
                          (kind) =>
                              context.mounted
                                  ? turnOnImprovement(context, kind)
                                  : Future.value(false),
                        ),
                      )
                      : null,
              icon:
                  state.applying
                      ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2.5),
                      )
                      : const Icon(Icons.auto_fix_high_rounded),
              label: Text(
                state.applying ? l10n.oneTapApplying : l10n.oneTapApply,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              l10n.oneTapScopeNote,
              style: context.type.caption.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ItemRow extends StatelessWidget {
  const _ItemRow({
    required this.item,
    required this.locked,
    required this.onToggle,
    required this.onUndo,
  });

  final OneTapItem item;
  final bool locked;
  final VoidCallback onToggle;
  final VoidCallback onUndo;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final applied = item.status == ImprovementStatus.applied;
    final (title, body) = _copy(l10n, item.improvement);
    return InkWell(
      onTap: locked || applied ? null : onToggle,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox.square(
              dimension: 40,
              child: Center(
                child: AnimatedSwitcher(
                  duration: Motion.of(context, Motion.medium),
                  transitionBuilder:
                      (child, animation) => ScaleTransition(
                        scale: animation,
                        child: FadeTransition(opacity: animation, child: child),
                      ),
                  child: _leading(context),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: context.type.section.copyWith(
                      color: scheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.status == ImprovementStatus.failed
                        ? l10n.oneTapItemFailed
                        : body,
                    style: context.type.bodySmall.copyWith(
                      color:
                          item.status == ImprovementStatus.failed
                              ? context.semantic.critical
                              : scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            if (applied)
              TextButton(
                onPressed: locked ? null : onUndo,
                child: Text(l10n.oneTapUndo),
              ),
          ],
        ),
      ),
    );
  }

  Widget _leading(BuildContext context) => switch (item.status) {
    ImprovementStatus.applied => Icon(
      Icons.check_circle_rounded,
      key: const ValueKey('applied'),
      color: context.semantic.good,
      size: 26,
      semanticLabel: context.l10n.oneTapDoneTitle,
    ),
    ImprovementStatus.applying => const SizedBox.square(
      key: ValueKey('applying'),
      dimension: 22,
      child: CircularProgressIndicator(strokeWidth: 2.5),
    ),
    _ => Checkbox(
      key: const ValueKey('choice'),
      value: item.selected,
      onChanged: locked ? null : (_) => onToggle(),
    ),
  };

  static (String, String) _copy(AppLocalizations l10n, Improvement i) =>
      switch (i.kind) {
        ImprovementKind.fasterDns => (
          l10n.oneTapDnsTitle,
          l10n.oneTapDnsBody(i.afterMs ?? 0, i.beforeMs ?? 0),
        ),
        ImprovementKind.evidenceProbe => (
          l10n.oneTapProbeTitle,
          l10n.offerProbeBody,
        ),
        ImprovementKind.backgroundWatch => (
          l10n.oneTapWatchTitle,
          l10n.offerWatchBody,
        ),
      };
}

/// The one step Torcav cannot take, because it is on the router or with the
/// provider.
class _LeftToYou extends StatelessWidget {
  const _LeftToYou({required this.cause, required this.onOpen});

  final RootCauseCategory cause;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return _Panel(
      key: const ValueKey('one-tap-left-to-you'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.oneTapYourStep,
            style: context.type.label.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 4),
          Text(
            cause.guideTitle(l10n),
            style: context.type.title.copyWith(color: scheme.onSurface),
          ),
          const SizedBox(height: 12),
          FilledButton.tonalIcon(
            onPressed: onOpen,
            icon: const Icon(Icons.checklist_rounded),
            label: Text(l10n.oneTapShowSteps),
          ),
        ],
      ),
    );
  }
}
