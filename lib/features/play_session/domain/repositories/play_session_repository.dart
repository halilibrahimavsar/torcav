import 'dart:typed_data';

import '../entities/link_check.dart';
import '../entities/play_app.dart';
import '../entities/play_session.dart';

abstract class PlaySessionRepository {
  Future<List<PlayApp>> apps();
  Future<Uint8List?> icon(String package);

  Future<PlayPreflight> preflight();

  /// Android's own VPN question; needed only to pause other apps.
  Future<bool> requestVpnApproval();

  /// About ten seconds of pings on the current connection.
  Future<LinkCheck> check();

  /// Starts the session and opens [app]. [texts]: localized strings for the
  /// floating window and the notification.
  Future<bool> start(
    PlayApp app, {
    required bool pauseOthers,
    required Set<String> keepOpen,
    required Map<String, String> texts,
  });
  Future<void> stop();

  /// The running session, `null` when there is none; current value first.
  Stream<PlaySessionLive?> watch();
  Future<PlaySessionSummary?> lastSession();

  Future<void> openInternetPanel();

  // What the user chose last time.
  String? get lastApp;
  Set<String> get keepOpen;
  bool get pauseOthers;
  bool get pauseExplained;
  Future<void> rememberApp(String package);
  Future<void> setKeepOpen(Set<String> packages);
  Future<void> setPauseOthers(bool value);
  Future<void> setPauseExplained();
}
