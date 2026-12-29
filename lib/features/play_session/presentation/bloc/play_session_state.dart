import 'package:equatable/equatable.dart';

import '../../domain/entities/link_check.dart';
import '../../domain/entities/play_app.dart';
import '../../domain/entities/play_session.dart';
import '../../domain/services/link_advisor.dart';

enum PlayStep { loading, ready, checking, advice, starting, running }

class PlaySessionUiState extends Equatable {
  const PlaySessionUiState({
    this.step = PlayStep.loading,
    this.apps = const [],
    this.selected,
    this.pauseOthers = true,
    this.keepOpen = const {},
    this.preflight = const PlayPreflight(),
    this.check,
    this.advice,
    this.live,
    this.last,
    this.startFailed = false,
  });

  final PlayStep step;
  final List<PlayApp> apps;
  final PlayApp? selected;
  final bool pauseOthers;

  /// Apps the user keeps online besides calls and messages.
  final Set<String> keepOpen;
  final PlayPreflight preflight;
  final LinkCheck? check;
  final LinkAdvice? advice;
  final PlaySessionLive? live;
  final PlaySessionSummary? last;
  final bool startFailed;

  PlaySessionUiState copyWith({
    PlayStep? step,
    List<PlayApp>? apps,
    PlayApp? selected,
    bool? pauseOthers,
    Set<String>? keepOpen,
    PlayPreflight? preflight,
    LinkCheck? check,
    LinkAdvice? advice,
    PlaySessionLive? Function()? live,
    PlaySessionSummary? last,
    bool? startFailed,
  }) => PlaySessionUiState(
    step: step ?? this.step,
    apps: apps ?? this.apps,
    selected: selected ?? this.selected,
    pauseOthers: pauseOthers ?? this.pauseOthers,
    keepOpen: keepOpen ?? this.keepOpen,
    preflight: preflight ?? this.preflight,
    check: check ?? this.check,
    advice: advice ?? this.advice,
    live: live == null ? this.live : live(),
    last: last ?? this.last,
    startFailed: startFailed ?? this.startFailed,
  );

  @override
  List<Object?> get props => [
    step,
    apps,
    selected,
    pauseOthers,
    keepOpen,
    preflight,
    check,
    advice,
    live,
    last,
    startFailed,
  ];
}
