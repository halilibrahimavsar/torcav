import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/l10n/locale_cubit.dart';
import '../../domain/entities/background_finding.dart';
import '../../domain/services/background_monitor.dart';

/// Platform-channel-backed [BackgroundMonitor]. Android schedules a
/// WorkManager periodic worker (see `MonitoringWorker.kt`); iOS schedules a
/// `BGAppRefreshTask`. Other platforms are no-ops.
@LazySingleton(as: BackgroundMonitor)
class BackgroundMonitorImpl implements BackgroundMonitor {
  /// Production constructor — the one `injectable` wires.
  BackgroundMonitorImpl() : _isSupportedPlatform = _defaultPlatformCheck;

  /// Overrides the platform gate so the channel contract can be tested on the
  /// Dart VM. Without it every assertion short-circuits on `Platform.isAndroid`
  /// and the test proves nothing.
  @visibleForTesting
  BackgroundMonitorImpl.forPlatform(this._isSupportedPlatform);

  static bool _defaultPlatformCheck() => Platform.isAndroid || Platform.isIOS;

  final bool Function() _isSupportedPlatform;

  static const _channel = MethodChannel('torcav/background_monitor');

  @override
  Future<bool> start({
    Duration tickInterval = const Duration(minutes: 30),
  }) async {
    if (!_isSupportedPlatform()) return false;
    try {
      final ok = await _channel.invokeMethod<bool>('start', {
        'tickMs': tickInterval.inMilliseconds,
        // The worker fires with no Dart isolate around, so it can't ask us
        // for translations at notification time — ship them up-front in the
        // user's in-app language. `{from}`/`{to}` are substituted natively.
        'strings': _notificationStrings(),
      });
      return ok ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  @override
  Future<bool> stop() async {
    if (!_isSupportedPlatform()) return false;
    try {
      final ok = await _channel.invokeMethod<bool>('stop');
      return ok ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  @override
  Future<BackgroundMonitorStatus> status() async {
    if (!_isSupportedPlatform()) return BackgroundMonitorStatus.unknown;
    try {
      final raw = await _channel.invokeMethod<Map<Object?, Object?>>('status');
      if (raw == null) return BackgroundMonitorStatus.unknown;
      final lastRunMs = raw['lastRunAtMs'];
      return BackgroundMonitorStatus(
        lastRunAt:
            lastRunMs is num
                ? DateTime.fromMillisecondsSinceEpoch(lastRunMs.toInt())
                : null,
        accessPointWatch: raw['accessPointWatch'] == true,
        accessPointWatchAvailable: raw['accessPointWatchAvailable'] == true,
        batteryRestricted: raw['batteryRestricted'] == true,
      );
    } on PlatformException {
      return BackgroundMonitorStatus.unknown;
    } on MissingPluginException {
      return BackgroundMonitorStatus.unknown;
    }
  }

  @override
  Future<List<BackgroundFinding>> pendingFindings() async {
    if (!_isSupportedPlatform()) return const [];
    try {
      final raw = await _channel.invokeMethod<String>('peekEvents');
      return parseFindings(raw);
    } on PlatformException {
      return const [];
    } on MissingPluginException {
      return const [];
    }
  }

  @override
  Future<void> acknowledgeFindings(DateTime upTo) async {
    if (!_isSupportedPlatform()) return;
    try {
      await _channel.invokeMethod<void>('ackEvents', {
        'upToMs': upTo.millisecondsSinceEpoch,
      });
    } on PlatformException {
      // Left queued; the importer skips duplicates next time.
    } on MissingPluginException {
      // No native side.
    }
  }

  /// Parses the worker's JSON log; malformed input yields nothing.
  @visibleForTesting
  static List<BackgroundFinding> parseFindings(String? raw) {
    if (raw == null || raw.isEmpty) return const [];
    final Object? decoded;
    try {
      decoded = jsonDecode(raw);
    } on FormatException {
      return const [];
    }
    if (decoded is! List) return const [];
    final findings = <BackgroundFinding>[];
    for (final entry in decoded) {
      if (entry is! Map) continue;
      final finding = BackgroundFinding.fromJson(entry);
      if (finding != null) findings.add(finding);
    }
    return findings;
  }

  Map<String, String> _notificationStrings() {
    final l10n = lookupAppLocalizations(getIt<LocaleCubit>().state);
    return {
      'channelName': l10n.monitorChannelName,
      'channelDesc': l10n.monitorChannelDesc,
      'noInternetTitle': l10n.monitorNoInternetTitle,
      'noInternetBody': l10n.monitorNoInternetBody,
      'dnsFailureTitle': l10n.monitorDnsFailureTitle,
      'dnsFailureBody': l10n.monitorDnsFailureBody,
      'bssidChangedTitle': l10n.monitorBssidChangedTitle,
      'bssidChangedBody': l10n.monitorBssidChangedBody,
      'envChangedTitle': l10n.monitorEnvironmentChangedTitle,
      'envChangedBody': l10n.monitorEnvironmentChangedBody('{from}', '{to}'),
    };
  }
}
