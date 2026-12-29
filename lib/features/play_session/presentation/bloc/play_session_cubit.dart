import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/play_app.dart';
import '../../domain/entities/play_session.dart';
import '../../domain/repositories/play_session_repository.dart';
import '../../domain/services/link_advisor.dart';
import 'play_session_state.dart';

/// Picks the app, checks the connection, runs the session.
///
/// [begin] is the one button: it checks first and starts by itself when the
/// connection is steady; otherwise it stops at the advice and [startAnyway]
/// goes on.
@injectable
class PlaySessionCubit extends Cubit<PlaySessionUiState> {
  PlaySessionCubit(this._repository) : super(const PlaySessionUiState());

  final PlaySessionRepository _repository;
  static const _advisor = LinkAdvisor();

  StreamSubscription<PlaySessionLive?>? _live;

  /// Whether this start may pause apps: the user's switch, minus a refused
  /// Android question or someone else's VPN.
  bool _pauseThisTime = false;
  Map<String, String> _texts = const {};

  final Map<String, Future<Uint8List?>> _icons = {};

  Future<Uint8List?> icon(String package) =>
      _icons.putIfAbsent(package, () => _repository.icon(package));

  Future<void> load() async {
    _live ??= _repository.watch().listen(_onLive);
    final apps = await _repository.apps();
    final last = await _repository.lastSession();
    final preflight = await _repository.preflight();
    if (isClosed) return;
    final ordered = [...apps]..sort((a, b) {
      final kind = a.kind.index.compareTo(b.kind.index);
      return kind != 0
          ? kind
          : a.label.toLowerCase().compareTo(b.label.toLowerCase());
    });
    final remembered = _repository.lastApp;
    emit(
      state.copyWith(
        step: state.step == PlayStep.loading ? PlayStep.ready : null,
        apps: ordered,
        selected:
            ordered.where((a) => a.package == remembered).firstOrNull ??
            ordered.where((a) => a.kind == PlayAppKind.game).firstOrNull,
        pauseOthers: _repository.pauseOthers,
        keepOpen: _repository.keepOpen,
        preflight: preflight,
        last: last,
      ),
    );
  }

  Future<void> select(PlayApp app) async {
    emit(state.copyWith(selected: app));
    await _repository.rememberApp(app.package);
  }

  Future<void> setPauseOthers(bool value) async {
    emit(state.copyWith(pauseOthers: value));
    await _repository.setPauseOthers(value);
  }

  Future<void> setKeepOpen(Set<String> packages) async {
    emit(state.copyWith(keepOpen: packages));
    await _repository.setKeepOpen(packages);
  }

  bool get pauseExplained => _repository.pauseExplained;
  Future<void> acceptPause() => _repository.setPauseExplained();
  Future<PlayPreflight> preflight() async {
    final preflight = await _repository.preflight();
    if (!isClosed) emit(state.copyWith(preflight: preflight));
    return preflight;
  }

  Future<bool> requestVpnApproval() => _repository.requestVpnApproval();

  Future<void> begin({
    required bool pause,
    required Map<String, String> texts,
  }) async {
    final busy =
        state.step == PlayStep.checking || state.step == PlayStep.starting;
    if (state.selected == null || busy) return;
    _pauseThisTime = pause;
    _texts = texts;
    emit(state.copyWith(step: PlayStep.checking, startFailed: false));
    final check = await _repository.check();
    // Left the page or cancelled while measuring.
    if (isClosed || state.step != PlayStep.checking) return;
    final advice = _advisor.advise(check);
    emit(state.copyWith(step: PlayStep.advice, check: check, advice: advice));
    // A phone busy with its own apps is what the pause is about to fix.
    if (advice.verdict == LinkVerdict.steady || (pause && advice.phoneBusy)) {
      await startAnyway();
    }
  }

  void cancel() {
    if (state.step == PlayStep.checking || state.step == PlayStep.advice) {
      emit(state.copyWith(step: PlayStep.ready));
    }
  }

  Future<void> startAnyway() async {
    final app = state.selected;
    if (app == null) return;
    emit(state.copyWith(step: PlayStep.starting));
    final ok = await _repository.start(
      app,
      pauseOthers: _pauseThisTime,
      keepOpen: state.keepOpen,
      texts: _texts,
    );
    if (isClosed || ok) return;
    emit(state.copyWith(step: PlayStep.ready, startFailed: true));
  }

  Future<void> stop() => _repository.stop();

  Future<void> openInternetPanel() => _repository.openInternetPanel();

  Future<void> _onLive(PlaySessionLive? live) async {
    if (isClosed) return;
    if (live != null) {
      emit(state.copyWith(step: PlayStep.running, live: () => live));
      return;
    }
    if (state.step != PlayStep.running) return;
    final last = await _repository.lastSession();
    if (isClosed) return;
    emit(state.copyWith(step: PlayStep.ready, live: () => null, last: last));
  }

  @override
  Future<void> close() async {
    await _live?.cancel();
    return super.close();
  }
}
