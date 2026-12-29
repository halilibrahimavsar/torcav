import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/neon_widgets.dart';
import '../../../../core/theme/prominent_disclosure_dialog.dart';
import '../bloc/play_session_cubit.dart';
import '../bloc/play_session_state.dart';
import 'play_app_picker.dart';
import 'play_session_cards.dart';
import 'play_session_texts.dart';

/// Pick an app, press start: the front of the ping stabilizer.
class PlaySessionSection extends StatefulWidget {
  const PlaySessionSection({super.key, this.onFinished});

  /// A session ended while this was on screen.
  final VoidCallback? onFinished;

  @override
  State<PlaySessionSection> createState() => _PlaySessionSectionState();
}

class _PlaySessionSectionState extends State<PlaySessionSection>
    with WidgetsBindingObserver {
  PlaySessionCubit get _cubit => context.read<PlaySessionCubit>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_cubit.load());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Back from the game: apps may have come and gone, a session may have
    // ended itself.
    if (state == AppLifecycleState.resumed) unawaited(_cubit.load());
  }

  /// Settles what Android and Play want settled before apps are paused, then
  /// hands over to the cubit.
  Future<void> _begin() async {
    final l10n = context.l10n;
    var pause = _cubit.state.pauseOthers;
    if (pause) {
      final preflight = await _cubit.preflight();
      if (!mounted) return;
      if (preflight.otherVpnActive) {
        pause = false;
      } else {
        if (!_cubit.pauseExplained && !await _explainPause()) return;
        // Answers at once when Android has already been told yes.
        pause = await _cubit.requestVpnApproval();
        // Refusing Android's prompt is a refusal: explain again next time.
        if (pause && !_cubit.pauseExplained) await _cubit.acceptPause();
      }
      if (!mounted) return;
    }
    await _cubit.begin(pause: pause, texts: playNativeTexts(l10n));
  }

  Future<void> _pauseAndBegin() async {
    await _cubit.setPauseOthers(true);
    if (mounted) await _begin();
  }

  Future<bool> _explainPause() async {
    final l10n = context.l10n;
    final accepted = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder:
          (dialog) => ProminentDisclosureDialog(
            icon: Icons.pause_circle_outline_rounded,
            title: l10n.playPauseTitle,
            description: l10n.playConsentDesc,
            privacyPoints: [
              l10n.playConsentPrivate,
              l10n.playConsentEffect,
              l10n.playConsentEnd,
            ],
            actionLabel: l10n.playConsentAction,
            onAccept: () => Navigator.of(dialog).pop(true),
            onCancel: () => Navigator.of(dialog).pop(false),
          ),
    );
    return accepted == true && mounted;
  }

  Future<void> _pick(PlaySessionUiState state) async {
    final app = await pickPlayApp(
      context,
      apps: state.apps,
      load: _cubit.icon,
      selected: state.selected,
    );
    if (app != null && mounted) await _cubit.select(app);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PlaySessionCubit, PlaySessionUiState>(
      listenWhen:
          (before, now) =>
              before.step == PlayStep.running && now.step == PlayStep.ready,
      listener: (_, _) => widget.onFinished?.call(),
      builder: (context, state) {
        final last = state.last;
        final live = state.live;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            NeonCard(
              child: switch (state.step) {
                PlayStep.running when live != null => PlayRunningView(
                  live: live,
                  onStop: () => unawaited(_cubit.stop()),
                ),
                PlayStep.checking || PlayStep.starting => _Checking(
                  onCancel:
                      state.step == PlayStep.checking ? _cubit.cancel : null,
                ),
                PlayStep.advice when state.advice != null => LinkAdviceView(
                  advice: state.advice!,
                  onStartAnyway: () => unawaited(_cubit.startAnyway()),
                  onRetry: () => unawaited(_begin()),
                  onOpenPanel: () => unawaited(_cubit.openInternetPanel()),
                  onPause:
                      state.preflight.otherVpnActive
                          ? null
                          : () => unawaited(_pauseAndBegin()),
                ),
                _ => _Setup(
                  state: state,
                  onPick: () => unawaited(_pick(state)),
                  onStart: () => unawaited(_begin()),
                ),
              },
            ),
            if (last != null && state.step != PlayStep.running) ...[
              const SizedBox(height: 12),
              LastSessionCard(session: last, check: state.check),
            ],
          ],
        );
      },
    );
  }
}

class _Setup extends StatelessWidget {
  const _Setup({
    required this.state,
    required this.onPick,
    required this.onStart,
  });

  final PlaySessionUiState state;
  final VoidCallback onPick;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final cubit = context.read<PlaySessionCubit>();
    final selected = state.selected;
    final preflight = state.preflight;
    final muted = context.type.bodySmall.copyWith(
      color: scheme.onSurfaceVariant,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.playTitle, style: context.type.section),
        const SizedBox(height: 4),
        Text(l10n.playIntro, style: muted),
        const SizedBox(height: 12),
        Material(
          color: scheme.surfaceContainerHighest.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(16),
          clipBehavior: Clip.antiAlias,
          child: ListTile(
            key: const ValueKey('play-pick'),
            leading:
                selected == null
                    ? const Icon(Icons.apps_rounded)
                    : PlayAppIcon(package: selected.package, load: cubit.icon),
            title: Text(selected?.label ?? l10n.playPickApp),
            trailing: const Icon(Icons.expand_more_rounded),
            onTap: state.apps.isEmpty ? null : onPick,
          ),
        ),
        const SizedBox(height: 4),
        SwitchListTile(
          key: const ValueKey('play-pause'),
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.playPauseTitle),
          subtitle: Text(
            preflight.otherVpnActive ? l10n.playOtherVpn : l10n.playPauseBody,
          ),
          value: state.pauseOthers && !preflight.otherVpnActive,
          onChanged: preflight.otherVpnActive ? null : cubit.setPauseOthers,
        ),
        if (state.pauseOthers && !preflight.otherVpnActive)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton(
              onPressed:
                  () => pickKeepOpen(
                    context,
                    apps: [
                      for (final app in state.apps)
                        if (app != selected) app,
                    ],
                    load: cubit.icon,
                    initial: state.keepOpen,
                    onChanged: cubit.setKeepOpen,
                  ),
              child: Text(
                state.keepOpen.isEmpty
                    ? l10n.playKeepOpen
                    : '${l10n.playKeepOpen} · ${state.keepOpen.length}',
              ),
            ),
          ),
        if (preflight.needsWindow && !preflight.canFloat) ...[
          const SizedBox(height: 4),
          Text(l10n.playNoWindow, style: muted),
        ],
        if (state.startFailed) ...[
          const SizedBox(height: 4),
          Text(
            l10n.playStartFailed,
            style: context.type.bodySmall.copyWith(color: scheme.error),
          ),
        ],
        const SizedBox(height: 10),
        FilledButton.icon(
          key: const ValueKey('play-start'),
          onPressed:
              state.apps.isEmpty
                  ? null
                  : selected == null
                  ? onPick
                  : onStart,
          icon: const Icon(Icons.play_arrow_rounded),
          label: Text(l10n.playStart),
        ),
      ],
    );
  }
}

class _Checking extends StatelessWidget {
  const _Checking({this.onCancel});

  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      key: const ValueKey('play-checking'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.playChecking, style: context.type.section),
        const SizedBox(height: 14),
        LinearProgressIndicator(
          minHeight: 6,
          borderRadius: BorderRadius.circular(8),
        ),
        const SizedBox(height: 10),
        TextButton(onPressed: onCancel, child: Text(l10n.cancelLabel)),
      ],
    );
  }
}
