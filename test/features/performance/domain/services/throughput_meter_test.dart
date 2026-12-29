import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/features/performance/domain/services/latency_stats.dart';
import 'package:torcav/features/performance/domain/services/throughput_meter.dart';

/// Bytes that arrive in 100 ms at [mbps].
int _bytesPer100ms(double mbps) => (mbps * 1e6 / 8 / 10).round();

void main() {
  group('ThroughputMeter', () {
    test('leaves the slow start out of the result', () {
      final meter = ThroughputMeter();
      for (var ms = 100; ms <= 10000; ms += 100) {
        meter.add(_bytesPer100ms(ms <= 1500 ? 10 : 100), ms);
      }
      expect(meter.averageMbps, closeTo(100, 0.5));
    });

    test('averages everything when there is no steady part yet', () {
      final meter = ThroughputMeter();
      for (var ms = 100; ms <= 1000; ms += 100) {
        meter.add(_bytesPer100ms(40), ms);
      }
      expect(meter.averageMbps, closeTo(40, 0.5));
    });

    test('live follows a change within a second and a stall to zero', () {
      final meter = ThroughputMeter();
      for (var ms = 100; ms <= 5000; ms += 100) {
        meter.add(_bytesPer100ms(ms <= 3000 ? 20 : 80), ms);
      }
      expect(meter.liveMbps(5000), closeTo(80, 1));
      expect(meter.liveMbps(6500), 0);
    });

    test('is zero, not NaN, before anything arrives', () {
      final meter = ThroughputMeter();
      expect(meter.liveMbps(0), 0);
      expect(meter.averageMbps, 0);
    });
  });

  group('LatencyStats', () {
    test('jitter follows arrival order, not sorted order', () {
      // Swings by 40 ms every time; sorted neighbours would say ~7 ms.
      expect(LatencyStats.jitter([20, 60, 20, 60, 20, 60]), 40);
      expect(LatencyStats.jitter([20]), 0);
    });

    test('median ignores one spike', () {
      expect(LatencyStats.median([20, 21, 400, 22, 19]), 21);
      expect(LatencyStats.median(const []), 0);
    });
  });
}
