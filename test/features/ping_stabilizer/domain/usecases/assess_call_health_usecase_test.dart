import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/errors/failures.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/call_health_result.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/nat_type.dart';
import 'package:torcav/features/ping_stabilizer/domain/repositories/call_health_repository.dart';
import 'package:torcav/features/ping_stabilizer/domain/usecases/assess_call_health_usecase.dart';

class _MockCallHealthRepository extends Mock implements CallHealthRepository {}

void main() {
  late _MockCallHealthRepository repository;
  late AssessCallHealthUseCase useCase;

  setUp(() {
    repository = _MockCallHealthRepository();
    useCase = AssessCallHealthUseCase(repository);
  });

  final dummyResult = CallHealthResult(
    mosScore: 4.3,
    rFactor: 88.0,
    rttMs: 24.0,
    jitterMs: 3.2,
    packetLossPct: 0.0,
    natType: NatType.coneNat,
    publicIp: '203.0.113.195',
    testedAt: DateTime(2026, 9, 8),
  );

  test('returns Right(CallHealthResult) when repository succeeds', () async {
    when(
      () => repository.assessCallHealth(),
    ).thenAnswer((_) async => Right(dummyResult));

    final result = await useCase();

    expect(result, Right(dummyResult));
    verify(() => repository.assessCallHealth()).called(1);
  });

  test('returns Left(Failure) when repository fails', () async {
    const failure = NetworkFailure('Probe timeout');
    when(
      () => repository.assessCallHealth(),
    ).thenAnswer((_) async => const Left(failure));

    final result = await useCase();

    expect(result, const Left(failure));
    verify(() => repository.assessCallHealth()).called(1);
  });
}
