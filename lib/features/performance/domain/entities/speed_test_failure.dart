/// Why a speed test ended without a number.
enum SpeedTestFailureReason {
  /// Nothing answered: no internet behind the link, or it blocks the test
  /// server.
  offline,

  /// The test server answered but refused to send data (rate limit, outage).
  serverBusy,
}

/// The test could not measure anything.
///
/// Thrown instead of finishing with zeros: a "0 Mbps" result would be saved
/// as a measurement, drag the plan average down and make the diagnosis blame
/// the provider for a test that never ran.
class SpeedTestFailure implements Exception {
  const SpeedTestFailure(this.reason);

  final SpeedTestFailureReason reason;

  @override
  String toString() => 'SpeedTestFailure(${reason.name})';
}
