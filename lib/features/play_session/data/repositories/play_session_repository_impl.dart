import 'dart:typed_data';

import 'package:injectable/injectable.dart';

import '../../../../core/storage/hive_storage_service.dart';
import '../../../ping_stabilizer/data/datasources/ping_stabilizer_channel.dart';
import '../../domain/entities/link_check.dart';
import '../../domain/entities/play_app.dart';
import '../../domain/entities/play_session.dart';
import '../../domain/repositories/play_session_repository.dart';
import '../datasources/play_session_channel.dart';

@LazySingleton(as: PlaySessionRepository)
class PlaySessionRepositoryImpl implements PlaySessionRepository {
  PlaySessionRepositoryImpl(this._channel, this._vpn, this._prefs);

  static const _kApp = 'play.app';
  static const _kKeepOpen = 'play.keepOpen';
  static const _kPause = 'play.pauseOthers';
  static const _kExplained = 'play.pauseExplained';

  final PlaySessionChannel _channel;

  /// Android approves VPNs per app, so one question covers both features.
  final PingStabilizerChannel _vpn;
  final HiveStorageService _prefs;

  @override
  Future<List<PlayApp>> apps() => _channel.apps();

  @override
  Future<Uint8List?> icon(String package) => _channel.icon(package);

  @override
  Future<PlayPreflight> preflight() => _channel.preflight();

  @override
  Future<bool> requestVpnApproval() => _vpn.requestPermission();

  @override
  Future<LinkCheck> check() => _channel.check();

  @override
  Future<bool> start(
    PlayApp app, {
    required bool pauseOthers,
    required Set<String> keepOpen,
    required Map<String, String> texts,
  }) => _channel.start(
    app,
    pauseOthers: pauseOthers,
    keepOpen: keepOpen,
    texts: texts,
  );

  @override
  Future<void> stop() => _channel.stop();

  @override
  Stream<PlaySessionLive?> watch() => _channel.watch();

  @override
  Future<PlaySessionSummary?> lastSession() => _channel.lastSession();

  @override
  Future<void> openInternetPanel() => _channel.openInternetPanel();

  @override
  String? get lastApp => _prefs.get<String>(_kApp);

  @override
  Set<String> get keepOpen =>
      (_prefs.get<String>(_kKeepOpen) ?? '')
          .split(',')
          .where((p) => p.isNotEmpty)
          .toSet();

  @override
  bool get pauseOthers => _prefs.get<bool>(_kPause) ?? true;

  @override
  bool get pauseExplained => _prefs.get<bool>(_kExplained) ?? false;

  @override
  Future<void> rememberApp(String package) => _prefs.save(_kApp, package);

  @override
  Future<void> setKeepOpen(Set<String> packages) =>
      _prefs.save(_kKeepOpen, packages.join(','));

  @override
  Future<void> setPauseOthers(bool value) => _prefs.save(_kPause, value);

  @override
  Future<void> setPauseExplained() => _prefs.save(_kExplained, true);
}
