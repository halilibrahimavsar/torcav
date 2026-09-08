import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/errors/failures.dart';
import 'package:torcav/features/ping_stabilizer/data/datasources/stun_probe_datasource.dart';
import 'package:torcav/features/ping_stabilizer/data/repositories/call_health_repository_impl.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/call_health_result.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/nat_type.dart';

class _MockStunProbeDataSource extends Mock implements StunProbeDataSource {}

void main() {
  late _MockStunProbeDataSource dataSource;
  late CallHealthRepositoryImpl repository;

  setUp(() {
    dataSource = _MockStunProbeDataSource();
    repository = CallHealthRepositoryImpl(dataSource);
  });

  test('successfully maps probe metrics into CallHealthResult', () async {
    const raw = StunProbeRawResult(
      rttMs: 25.0,
      jitterMs: 2.5,
      packetLossPct: 0.0,
      natType: NatType.coneNat,
      publicIp: '198.51.100.22',
    );

    when(() => dataSource.performProbe()).thenAnswer((_) async => raw);

    final result = await repository.assessCallHealth();

    expect(result.isRight(), isTrue);
    final res = (result as Right<Failure, CallHealthResult>).value;
    expect(res.rttMs, 25.0);
    expect(res.jitterMs, 2.5);
    expect(res.packetLossPct, 0.0);
    expect(res.natType, NatType.coneNat);
    expect(res.publicIp, '198.51.100.22');
    expect(res.mosScore, greaterThanOrEqualTo(4.0));
  });

  test('returns Left(NetworkFailure) on unexpected exception', () async {
    when(() => dataSource.performProbe()).thenThrow(Exception('Socket drop'));

    final result = await repository.assessCallHealth();

    expect(result.isLeft(), isTrue);
    final failure = (result as Left<Failure, CallHealthResult>).value;
    expect(failure, isA<NetworkFailure>());
    expect(failure.message, contains('Socket drop'));
  });
}
