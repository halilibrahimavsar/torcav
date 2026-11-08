import '../entities/speed_test_result.dart';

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
  Future<List<SpeedTestResult>> pending();

  /// Removes queued results recorded at or before [upTo]. Results the
  /// worker queued after [pending] was read stay for the next import.
  Future<void> acknowledge(DateTime upTo);
}
