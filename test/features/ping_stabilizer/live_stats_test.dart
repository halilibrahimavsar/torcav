import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/jitter_sample.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/live_stats.dart';

JitterSample _s(
  double latency, {
  double jitter = 0,
  double loss = 0,
  bool lost = false,
  bool offline = false,
  Set<StabilizerAlertKind> alerts = const {},
}) => JitterSample(
  ts: DateTime.now(),
  latencyMs: latency,
  jitterMs: jitter,
  lossPct: loss,
  lost: lost,
  offline: offline,
  activeAlerts: alerts,
);

void main() {
  group('LiveStats EWMA', () {
    test('first sample seeds the EWMA', () {
      final s = LiveStats.empty().add(_s(20));
      expect(s.ewmaLatencyMs, closeTo(20, 0.001));
      expect(s.jitterMs, closeTo(0, 0.001));
    });

    test('subsequent samples weight recent values more heavily', () {
      var s = LiveStats.empty().add(_s(20));
      s = s.add(_s(60));
      // alpha=0.25 → 0.25*60 + 0.75*20 = 30
      expect(s.ewmaLatencyMs, closeTo(30, 0.001));
    });

    test('rolling window caps at LiveStats.windowSize', () {
      var s = LiveStats.empty();
      for (var i = 0; i < LiveStats.windowSize + 20; i++) {
        s = s.add(_s(i.toDouble()));
      }
      expect(s.samples.length, LiveStats.windowSize);
    });

    test('jitter is the native figure of the last answered probe', () {
      var s = LiveStats.empty().add(_s(20, jitter: 4));
      s = s.add(_s(20, jitter: 9));
      expect(s.jitterMs, 9);
      s = s.add(_s(20, jitter: 99, lost: true));
      expect(s.jitterMs, 9);
    });
  });

  group('outages', () {
    test('lost probes do not move the average nor reach the chart', () {
      var s = LiveStats.empty().add(_s(20));
      // The native side repeats the last good RTT for a lost probe.
      s = s.add(_s(20, lost: true)).add(_s(20, lost: true));
      expect(s.ewmaLatencyMs, closeTo(20, 0.001));
      expect(s.answeredLatencies, [20]);
    });

    test('three unanswered probes in a row read as no response', () {
      var s = LiveStats.empty().add(_s(20));
      s = s.add(_s(20, lost: true)).add(_s(20, lost: true));
      expect(s.noResponse, isFalse);
      s = s.add(_s(20, lost: true));
      expect(s.noResponse, isTrue);
      s = s.add(_s(22));
      expect(s.noResponse, isFalse);
    });

    test('no network is reported as offline, not as no response', () {
      var s = LiveStats.empty().add(_s(20));
      for (var i = 0; i < 5; i++) {
        s = s.add(_s(20, lost: true, offline: true));
      }
      expect(s.offline, isTrue);
      expect(s.noResponse, isFalse);
      expect(s.answeredLatencies, [20]);
    });

    test('active alerts follow the latest sample', () {
      var s = LiveStats.empty().add(
        _s(120, alerts: {StabilizerAlertKind.latency}),
      );
      expect(s.activeAlerts, {StabilizerAlertKind.latency});
      s = s.add(_s(30));
      expect(s.activeAlerts, isEmpty);
    });
  });
}
