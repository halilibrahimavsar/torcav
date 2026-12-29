import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/link_check.dart';
import '../../domain/entities/play_app.dart';
import '../../domain/entities/play_session.dart';

/// Bridge to `PlaySessionChannelHandler` on Android. Where there is no
/// native side (iOS, tests) it answers "nothing here" instead of throwing.
@lazySingleton
class PlaySessionChannel {
  static const _method = MethodChannel('torcav/play_session');
  static const _events = EventChannel('torcav/play_session/state');

  Stream<PlaySessionLive?>? _live;

  Future<T?> _call<T>(String name, [Map<String, Object?>? args]) async {
    try {
      return await _method.invokeMethod<T>(name, args);
    } on PlatformException {
      return null;
    } on MissingPluginException {
      return null;
    }
  }

  Future<List<PlayApp>> apps() async {
    final raw = await _call<List<dynamic>>('listApps') ?? const [];
    return [
      for (final item in raw.whereType<Map<dynamic, dynamic>>())
        if (item['package'] case final String package)
          PlayApp(
            package: package,
            label: item['label'] as String? ?? package,
            kind: switch (item['kind']) {
              'game' => PlayAppKind.game,
              'talk' => PlayAppKind.talk,
              _ => PlayAppKind.other,
            },
          ),
    ];
  }

  Future<Uint8List?> icon(String package) =>
      _call<Uint8List>('appIcon', {'package': package});

  Future<PlayPreflight> preflight() async {
    final raw = await _call<Map<dynamic, dynamic>>('preflight') ?? const {};
    return PlayPreflight(
      otherVpnActive: raw['otherVpnActive'] == true,
      canFloat: raw['canFloat'] == true,
      needsWindow: raw['needsWindow'] == true,
    );
  }

  Future<LinkCheck> check() async {
    final raw = await _call<Map<dynamic, dynamic>>('check') ?? const {};
    return LinkCheck(
      link: switch (raw['transport']) {
        'wifi' => CheckedLink.wifi,
        'mobile' => CheckedLink.mobile,
        'other' => CheckedLink.other,
        _ => CheckedLink.none,
      },
      modemDozing: _run(raw['modemDozing']) ?? PingRun.empty,
      modemAwake: _run(raw['modemAwake']) ?? PingRun.empty,
      internet: _run(raw['internet']) ?? PingRun.empty,
      mobile: _run(raw['mobile']),
      frequencyMhz: (raw['band'] as num?)?.toInt(),
      phoneMbps: (raw['phoneMbps'] as num?)?.toDouble() ?? 0,
    );
  }

  Future<bool> start(
    PlayApp app, {
    required bool pauseOthers,
    required Set<String> keepOpen,
    required Map<String, String> texts,
  }) async =>
      await _call<bool>('start', {
        'package': app.package,
        'label': app.label,
        'pauseOthers': pauseOthers,
        'keepOpen': keepOpen.toList(),
        'strings': texts,
      }) ??
      false;

  Future<void> stop() => _call<void>('stop');

  Future<void> openInternetPanel() => _call<bool>('openInternetPanel');

  Stream<PlaySessionLive?> watch() =>
      _live ??=
          _events
              .receiveBroadcastStream()
              .map((event) => event is Map ? parseLive(event) : null)
              .handleError((_) {}, test: (e) => e is MissingPluginException)
              .asBroadcastStream();

  static PlaySessionLive? parseLive(Map<dynamic, dynamic> raw) {
    if (raw['running'] != true) return null;
    return PlaySessionLive(
      appLabel: raw['focusLabel'] as String? ?? '',
      startedAt: DateTime.fromMillisecondsSinceEpoch(
        (raw['startedAt'] as num?)?.toInt() ?? 0,
      ),
      pausedCount: (raw['pausedCount'] as num?)?.toInt() ?? 0,
      latencyMs: (raw['latencyMs'] as num?)?.toDouble(),
      side: LagSide.values.where((s) => s.name == raw['side']).firstOrNull,
      offline: raw['offline'] == true,
      onWifi: raw['onWifi'] == true,
      lowLatency: raw['lowLatency'] == true,
    );
  }

  Future<PlaySessionSummary?> lastSession() async {
    final raw = await _call<String>('lastSummary');
    return raw == null ? null : parseSummary(raw);
  }

  static PlaySessionSummary? parseSummary(String json) {
    try {
      final raw = jsonDecode(json) as Map<String, dynamic>;
      DateTime at(String key) =>
          DateTime.fromMillisecondsSinceEpoch((raw[key] as num).toInt());
      return PlaySessionSummary(
        appLabel: raw['label'] as String? ?? '',
        startedAt: at('startedAt'),
        endedAt: at('endedAt'),
        answered: (raw['answered'] as num?)?.toInt() ?? 0,
        lost: (raw['lost'] as num?)?.toInt() ?? 0,
        medianMs: (raw['medianMs'] as num?)?.toDouble(),
        p95Ms: (raw['p95Ms'] as num?)?.toDouble(),
        pausedCount: (raw['pausedCount'] as num?)?.toInt() ?? 0,
        spikes: {
          for (final side in LagSide.values)
            if (raw['${side.name}Spikes'] case final num n when n > 0)
              side: n.toInt(),
        },
      );
    } catch (_) {
      return null;
    }
  }

  static PingRun? _run(Object? raw) =>
      raw is! List
          ? null
          : PingRun([for (final v in raw) (v as num?)?.toDouble()]);
}
