import 'dart:async';

import 'package:injectable/injectable.dart';

import '../../../security/domain/entities/security_event.dart';
import '../../../security/domain/repositories/security_repository.dart';
import '../../data/datasources/background_watch_log.dart';
import '../entities/background_finding.dart';
import 'background_monitor.dart';

/// Moves what the background check logged into the app: the watch log for
/// the Status screen, and access-point alerts into the security events so
/// the bell shows them too.
///
/// Runs at launch and on every return to the foreground. Listeners on
/// [imported] reload when something new arrived.
@lazySingleton
class BackgroundFindingsImporter {
  BackgroundFindingsImporter(this._monitor, this._log, this._security);

  final BackgroundMonitor _monitor;
  final BackgroundWatchLog _log;
  final SecurityRepository _security;
  final StreamController<int> _imported = StreamController<int>.broadcast();
  Future<int>? _inFlight;

  Stream<int> get imported => _imported.stream;

  /// Concurrent calls share one run. Returns how many findings were new.
  /// Never throws.
  Future<int> importPending() {
    final running = _inFlight;
    if (running != null) return running;
    final run = _import();
    _inFlight = run;
    return run.whenComplete(() => _inFlight = null);
  }

  Future<int> _import() async {
    try {
      final pending = await _monitor.pendingFindings();
      if (pending.isEmpty) return 0;

      final added = await _log.addAll(pending);
      if (added > 0) {
        final alerts = pending.where(
          (f) => f.kind == BackgroundFindingKind.unfamiliarAccessPoint,
        );
        for (final f in alerts) {
          await _security.saveSecurityEvent(
            SecurityEvent(
              type: SecurityEventType.rogueApSuspected,
              severity: SecurityEventSeverity.warning,
              ssid: f.ssid ?? '',
              bssid: '',
              timestamp: f.at,
              evidence:
                  'Background check: joined an access point not seen on '
                  'this network before.',
            ),
          );
        }
      }

      final newest = pending
          .map((f) => f.at)
          .reduce((a, b) => a.isAfter(b) ? a : b);
      await _monitor.acknowledgeFindings(newest);
      if (added > 0 && !_imported.isClosed) _imported.add(added);
      return added;
    } catch (_) {
      return 0;
    }
  }

  @disposeMethod
  void dispose() {
    _imported.close();
  }
}
