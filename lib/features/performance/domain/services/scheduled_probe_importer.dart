import 'dart:async';

import 'package:injectable/injectable.dart';

import '../entities/speed_test_result.dart';
import '../repositories/speed_test_history_repository.dart';
import 'home_network_registry.dart';
import 'scheduled_speed_probe.dart';

/// Moves speed measurements the background worker took while the app was
/// closed (or in the background) into the encrypted history.
///
/// Runs at launch and every time the app returns to the foreground — not
/// only at a cold start, which left fresh measurements invisible for as long
/// as Android kept the process alive. Listeners on [imported] (the Status
/// screen) reload when something arrived.
@lazySingleton
class ScheduledProbeImporter {
  ScheduledProbeImporter(this._probe, this._history, this._networks);

  final ScheduledSpeedProbe _probe;
  final SpeedTestHistoryRepository _history;
  final HomeNetworkRegistry _networks;
  final StreamController<int> _imported = StreamController<int>.broadcast();
  Future<int>? _inFlight;

  /// Emits the number of results each import stored, when it stored any.
  Stream<int> get imported => _imported.stream;

  /// Stores pending results; concurrent calls share one run. Returns how
  /// many were stored. Never throws.
  Future<int> importPending() {
    final running = _inFlight;
    if (running != null) return running;
    final run = _import();
    _inFlight = run;
    return run.whenComplete(() => _inFlight = null);
  }

  Future<int> _import() async {
    try {
      final pending = await _probe.pending();
      if (pending.isEmpty) return 0;

      // An earlier import may have stored these but failed to acknowledge
      // them; don't count the same measurement twice.
      final recent = await _history.getRecent(limit: 100);
      final known = {for (final r in recent) _key(r)};

      var stored = 0;
      for (final item in pending) {
        if (known.contains(_key(item.result))) continue;
        // The probe runs on any unmetered network — a friend's, the office's.
        // It counts for the home line only when its fingerprint is one the
        // app has seen there.
        await _history.save(
          item.result.withMeasuredOn(_networks.lookup(item.network)),
        );
        stored++;
      }
      final newest = pending
          .map((item) => item.result.recordedAt)
          .reduce((a, b) => a.isAfter(b) ? a : b);
      await _probe.acknowledge(newest);
      if (stored > 0 && !_imported.isClosed) _imported.add(stored);
      return stored;
    } catch (_) {
      // Unacknowledged results stay queued for the next attempt.
      return 0;
    }
  }

  static String _key(SpeedTestResult r) =>
      '${r.recordedAt.millisecondsSinceEpoch}:${r.downloadMbps}';

  @disposeMethod
  void dispose() {
    _imported.close();
  }
}
