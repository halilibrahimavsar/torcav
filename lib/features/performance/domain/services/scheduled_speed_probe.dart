import '../entities/speed_test_result.dart';

/// A background measurement waiting to be stored, with the fingerprint of
/// the network it ran on (null when it could not be read).
class QueuedProbe {
  const QueuedProbe(this.result, {this.network});

  final SpeedTestResult result;
  final String? network;
}

/// Opt-in background download probe: measures the line periodically on
/// unmetered networks so the paying-vs-getting trend builds itself.
abstract class ScheduledSpeedProbe {
  /// Schedules (or re-schedules) the periodic probe.
  Future<bool> start({Duration interval = const Duration(hours: 12)});

  /// Cancels the periodic probe.
  Future<bool> stop();

  /// Results the background worker collected and nobody has imported yet,
  /// oldest first. Reading does not remove them — call [acknowledge] once
  /// they are safely stored, so a failed database write loses nothing.
  Future<List<QueuedProbe>> pending();

  /// The fingerprint of the Wi-Fi or cable network in use now, as recorded
  /// with queued results. Null off Android or off a local network.
  Future<String?> networkSignature();

  /// Removes queued results recorded at or before [upTo]. Results the
  /// worker queued after [pending] was read stay for the next import.
  Future<void> acknowledge(DateTime upTo);
}
