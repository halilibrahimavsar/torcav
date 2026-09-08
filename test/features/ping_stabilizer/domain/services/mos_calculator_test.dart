import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/call_health_result.dart';
import 'package:torcav/features/ping_stabilizer/domain/services/mos_calculator.dart';

void main() {
  group('MosCalculator (ITU-T G.107 E-model)', () {
    test('calculates excellent MOS score for pristine low-latency network', () {
      final r = MosCalculator.calculateRFactor(
        rttMs: 20.0,
        jitterMs: 2.0,
        packetLossPct: 0.0,
      );
      final mos = MosCalculator.rFactorToMos(r);

      expect(r, greaterThan(80.0));
      expect(mos, greaterThanOrEqualTo(4.2));
      expect(MosCalculator.rate(mos), CallQualityRating.excellent);
    });

    test(
      'calculates good or fair MOS score for moderate latency and minor jitter',
      () {
        final r = MosCalculator.calculateRFactor(
          rttMs: 120.0,
          jitterMs: 25.0,
          packetLossPct: 1.0,
        );
        final mos = MosCalculator.rFactorToMos(r);

        expect(mos, inInclusiveRange(3.4, 4.2));
        expect(
          MosCalculator.rate(mos),
          anyOf(CallQualityRating.good, CallQualityRating.fair),
        );
      },
    );

    test('penalizes high packet loss heavily according to Ie-eff', () {
      final r = MosCalculator.calculateRFactor(
        rttMs: 80.0,
        jitterMs: 10.0,
        packetLossPct: 12.0,
      );
      final mos = MosCalculator.rFactorToMos(r);

      expect(r, lessThan(50.0));
      expect(mos, lessThan(3.0));
      expect(
        MosCalculator.rate(mos),
        anyOf(CallQualityRating.poor, CallQualityRating.bad),
      );
    });

    test('handles extreme boundaries and clamps within [1.0, 4.5]', () {
      // Extremely bad network
      final badR = MosCalculator.calculateRFactor(
        rttMs: 2000.0,
        jitterMs: 500.0,
        packetLossPct: 90.0,
      );
      final badMos = MosCalculator.rFactorToMos(badR);
      expect(badR, 0.0);
      expect(badMos, 1.0);
      expect(MosCalculator.rate(badMos), CallQualityRating.bad);

      // Clamped high R
      expect(MosCalculator.rFactorToMos(150.0), 4.5);
    });
  });
}
