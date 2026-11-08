import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/settings/app_settings_store.dart';
import '../entities/scan_request.dart';
import '../usecases/scan_wifi.dart';
import 'scan_session_store.dart';

/// What a [LiveScanService.refresh] call did.
enum LiveScanOutcome {
  /// A new scan ran and its snapshot was stored.
  fresh,

  /// Android refused or throttled the scan; nothing new was stored.
  cached,

  /// Skipped: another scan ran less than [LiveScanService.minInterval] ago.
  skipped,

  /// The scan failed (no permission, Wi-Fi or location off, …).
  failed,
}

/// Keeps the shared scan history fresh for the screens that show "now" —
/// the Status tab above all — so no screen has to own a scan timer.
///
/// Until this existed, the only automatic scanner was a timer inside the
/// expert "Nearby networks" page; once that page left the tab bar, Status
/// kept re-reading whatever scan was restored at launch.
///
/// Android lets a foreground app scan about four times per two minutes;
/// [minInterval] keeps automatic refreshes well inside that budget so a
/// manual scan elsewhere still gets through. Results the OS served from its
/// cache are never stored as a new snapshot when one already exists — that
/// would dress old data in a new timestamp.
@lazySingleton
class LiveScanService {
  LiveScanService(this._scanWifi, this._store, this._settings);

  static const minInterval = Duration(seconds: 30);

  final ScanWifi _scanWifi;
  final ScanSessionStore _store;
  final AppSettingsStore _settings;

  Future<LiveScanOutcome>? _inFlight;
  DateTime? _lastAttempt;

  /// Clock seam for tests.
  @visibleForTesting
  DateTime Function() now = DateTime.now;

  /// Runs one scan unless one is already running (its result is shared) or
  /// the last attempt is younger than [minInterval]. [force] skips the
  /// interval check for a scan the user explicitly asked for; Android's own
  /// throttle still applies and shows up as [LiveScanOutcome.cached].
  Future<LiveScanOutcome> refresh({bool force = false}) {
    final inFlight = _inFlight;
    if (inFlight != null) return inFlight;

    final last = _lastAttempt;
    if (!force && last != null && now().difference(last) < minInterval) {
      return Future.value(LiveScanOutcome.skipped);
    }
    _lastAttempt = now();

    final run = _run();
    _inFlight = run;
    return run.whenComplete(() => _inFlight = null);
  }

  Future<LiveScanOutcome> _run() async {
    final settings = _settings.value;
    try {
      final result = await _scanWifi(
        request: ScanRequest(
          // One pass: this is a freshness check, not a deep survey.
          passes: 1,
          includeHidden: settings.includeHiddenSsids,
          backendPreference: settings.defaultBackendPreference,
        ),
      );
      return result.fold((_) => LiveScanOutcome.failed, (snapshot) {
        if (snapshot.isFromCache && _store.latest != null) {
          return LiveScanOutcome.cached;
        }
        _store.add(snapshot.sortedBySignal());
        return snapshot.isFromCache
            ? LiveScanOutcome.cached
            : LiveScanOutcome.fresh;
      });
    } catch (_) {
      return LiveScanOutcome.failed;
    }
  }
}
