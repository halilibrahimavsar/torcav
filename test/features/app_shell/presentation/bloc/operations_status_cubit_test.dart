import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/errors/failures.dart';
import 'package:torcav/features/app_shell/presentation/bloc/operations_status_cubit.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_record.dart';
import 'package:torcav/features/diagnostics/domain/entities/root_cause_category.dart';
import 'package:torcav/features/diagnostics/domain/repositories/diagnosis_history_repository.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_result.dart';
import 'package:torcav/features/performance/domain/repositories/speed_test_history_repository.dart';
import 'package:torcav/features/security/domain/entities/security_event.dart';
import 'package:torcav/features/security/domain/repositories/security_repository.dart';

import '../../../../helpers/fixtures.dart';

class _MockSecurity extends Mock implements SecurityRepository {}

class _MockSpeedHistory extends Mock implements SpeedTestHistoryRepository {}

class _MockDiagnoses extends Mock implements DiagnosisHistoryRepository {}

SpeedTestResult _speedTest() => SpeedTestResult(
  recordedAt: DateTime(2026, 9, 4, 12),
  latencyMs: 18,
  jitterMs: 3,
  downloadMbps: 48.2,
  uploadMbps: 12,
);

DiagnosisRecord _diagnosis() => DiagnosisRecord(
  recordedAt: DateTime(2026, 9, 4, 12),
  primaryCause: RootCauseCategory.crowdedChannel,
  primarySeverity: 0.72,
  evidence: const [],
);

void main() {
  late _MockSecurity security;
  late _MockSpeedHistory speedHistory;
  late _MockDiagnoses diagnoses;

  setUp(() {
    security = _MockSecurity();
    speedHistory = _MockSpeedHistory();
    diagnoses = _MockDiagnoses();

    when(
      () => security.getSecurityEvents(),
    ).thenAnswer((_) async => const Right(<SecurityEvent>[]));
    when(
      () => speedHistory.getRecent(limit: any(named: 'limit')),
    ).thenAnswer((_) async => <SpeedTestResult>[]);
    when(() => diagnoses.latest()).thenAnswer((_) async => null);
  });

  OperationsStatusCubit build() =>
      OperationsStatusCubit(security, speedHistory, diagnoses);

  blocTest<OperationsStatusCubit, OperationsStatus>(
    'counts only the unread security events',
    build: build,
    setUp: () {
      when(() => security.getSecurityEvents()).thenAnswer(
        (_) async => Right([
          buildSecurityEvent(), // unread
          buildSecurityEvent(), // unread
          buildSecurityEvent(isRead: true), // already seen
        ]),
      );
    },
    act: (cubit) => cubit.load(),
    verify: (cubit) => expect(cubit.state.unreadAlerts, 2),
  );

  blocTest<OperationsStatusCubit, OperationsStatus>(
    'carries the most recent speed test and diagnosis',
    build: build,
    setUp: () {
      when(
        () => speedHistory.getRecent(limit: any(named: 'limit')),
      ).thenAnswer((_) async => [_speedTest()]);
      when(() => diagnoses.latest()).thenAnswer((_) async => _diagnosis());
    },
    act: (cubit) => cubit.load(),
    verify: (cubit) {
      expect(cubit.state.lastSpeedTest?.downloadMbps, 48.2);
      expect(
        cubit.state.lastDiagnosis?.primaryCause,
        RootCauseCategory.crowdedChannel,
      );
    },
  );

  blocTest<OperationsStatusCubit, OperationsStatus>(
    'a failing store leaves its own status unknown, not the others',
    build: build,
    setUp: () {
      when(
        () => security.getSecurityEvents(),
      ).thenAnswer((_) async => const Left(CacheFailure('db gone')));
      when(
        () => speedHistory.getRecent(limit: any(named: 'limit')),
      ).thenAnswer((_) async => [_speedTest()]);
    },
    act: (cubit) => cubit.load(),
    verify: (cubit) {
      expect(
        cubit.state.unreadAlerts,
        isNull,
        reason: 'unknown must not render as "no open alerts"',
      );
      expect(cubit.state.lastSpeedTest, isNotNull);
    },
  );

  blocTest<OperationsStatusCubit, OperationsStatus>(
    'a throwing store is treated the same as a failing one',
    build: build,
    setUp: () {
      when(
        () => speedHistory.getRecent(limit: any(named: 'limit')),
      ).thenThrow(StateError('disk gone'));
    },
    act: (cubit) => cubit.load(),
    verify: (cubit) {
      expect(cubit.state.lastSpeedTest, isNull);
      expect(cubit.state.unreadAlerts, 0);
    },
  );

  blocTest<OperationsStatusCubit, OperationsStatus>(
    'no history yet leaves the rows without a status',
    build: build,
    act: (cubit) => cubit.load(),
    verify: (cubit) {
      expect(cubit.state.unreadAlerts, 0);
      expect(cubit.state.lastSpeedTest, isNull);
      expect(cubit.state.lastDiagnosis, isNull);
    },
  );
}
