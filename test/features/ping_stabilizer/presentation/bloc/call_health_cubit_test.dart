import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/errors/failures.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/call_health_result.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/nat_type.dart';
import 'package:torcav/features/ping_stabilizer/domain/usecases/assess_call_health_usecase.dart';
import 'package:torcav/features/ping_stabilizer/presentation/bloc/call_health_cubit.dart';
import 'package:torcav/features/ping_stabilizer/presentation/bloc/call_health_state.dart';

class _MockAssessCallHealthUseCase extends Mock
    implements AssessCallHealthUseCase {}

void main() {
  late _MockAssessCallHealthUseCase useCase;
  late CallHealthCubit cubit;

  setUp(() {
    useCase = _MockAssessCallHealthUseCase();
    cubit = CallHealthCubit(useCase);
  });

  tearDown(() => cubit.close());

  final dummyResult = CallHealthResult(
    mosScore: 4.4,
    rFactor: 90.0,
    rttMs: 18.0,
    jitterMs: 1.8,
    packetLossPct: 0.0,
    natType: NatType.coneNat,
    publicIp: '203.0.113.10',
    testedAt: DateTime(2026, 9, 8),
  );

  test('initial state is CallHealthInitial', () {
    expect(cubit.state, const CallHealthInitial());
  });

  blocTest<CallHealthCubit, CallHealthState>(
    'runAssessment emits [Testing, Success] on Right',
    build: () {
      when(() => useCase()).thenAnswer((_) async => Right(dummyResult));
      return cubit;
    },
    act: (c) => c.runAssessment(),
    expect: () => [const CallHealthTesting(), CallHealthSuccess(dummyResult)],
  );

  blocTest<CallHealthCubit, CallHealthState>(
    'runAssessment emits [Testing, Failure] on Left',
    build: () {
      when(() => useCase()).thenAnswer(
        (_) async => const Left(NetworkFailure('STUN probe timeout')),
      );
      return cubit;
    },
    act: (c) => c.runAssessment(),
    expect:
        () => [
          const CallHealthTesting(),
          const CallHealthFailure(NetworkFailure('STUN probe timeout')),
        ],
  );

  blocTest<CallHealthCubit, CallHealthState>(
    'reset transitions back to CallHealthInitial',
    build: () => cubit,
    seed: () => CallHealthSuccess(dummyResult),
    act: (c) => c.reset(),
    expect: () => [const CallHealthInitial()],
  );
}
