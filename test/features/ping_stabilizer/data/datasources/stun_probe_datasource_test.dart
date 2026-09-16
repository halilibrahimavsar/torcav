import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/features/ping_stabilizer/data/datasources/stun_probe_datasource.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/nat_type.dart';

void main() {
  test(
    'StunProbeDataSourceImpl performProbe returns non-null result without stream errors',
    () async {
      final dataSource = StunProbeDataSourceImpl();

      final result = await dataSource.performProbe();

      expect(result, isNotNull);
      expect(result.rttMs, greaterThanOrEqualTo(0.0));
      expect(result.jitterMs, greaterThanOrEqualTo(0.0));
      expect(result.packetLossPct, inInclusiveRange(0.0, 100.0));
      expect(result.natType, isA<NatType>());
    },
  );
}
