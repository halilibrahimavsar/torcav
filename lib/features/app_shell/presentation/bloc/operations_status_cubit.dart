import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../diagnostics/domain/entities/diagnosis_record.dart';
import '../../../diagnostics/domain/repositories/diagnosis_history_repository.dart';
import '../../../performance/domain/entities/speed_test_result.dart';
import '../../../performance/domain/repositories/speed_test_history_repository.dart';
import '../../../security/domain/repositories/security_repository.dart';

class OperationsStatus extends Equatable {
  const OperationsStatus({
    this.unreadAlerts,
    this.lastSpeedTest,
    this.lastDiagnosis,
  });

  /// Unread security events, or null while unknown. Null and zero mean
  /// different things: "not loaded yet" must not render as "all clear".
  final int? unreadAlerts;

  final SpeedTestResult? lastSpeedTest;
  final DiagnosisRecord? lastDiagnosis;

  @override
  List<Object?> get props => [unreadAlerts, lastSpeedTest, lastDiagnosis];
}

/// Live state for the operations rows.
///
/// The hub used to show a fixed sentence under each entry, which said the
/// same thing whether or not there was anything to act on. These are the
/// statuses that were already a cheap read away.
@injectable
class OperationsStatusCubit extends Cubit<OperationsStatus> {
  OperationsStatusCubit(this._security, this._speedTests, this._diagnoses)
    : super(const OperationsStatus());

  final SecurityRepository _security;
  final SpeedTestHistoryRepository _speedTests;
  final DiagnosisHistoryRepository _diagnoses;

  Future<void> load() async {
    final results = await Future.wait([
      _unreadAlerts(),
      _lastSpeedTest(),
      _lastDiagnosis(),
    ]);
    if (isClosed) return;
    emit(
      OperationsStatus(
        unreadAlerts: results[0] as int?,
        lastSpeedTest: results[1] as SpeedTestResult?,
        lastDiagnosis: results[2] as DiagnosisRecord?,
      ),
    );
  }

  /// Each read degrades on its own: one unavailable store leaves its row
  /// without a status rather than blanking the others.
  Future<int?> _unreadAlerts() async {
    try {
      final result = await _security.getSecurityEvents();
      return result.fold(
        (_) => null,
        (events) => events.where((e) => !e.isRead).length,
      );
    } catch (_) {
      return null;
    }
  }

  Future<SpeedTestResult?> _lastSpeedTest() async {
    try {
      final rows = await _speedTests.getRecent(limit: 1);
      return rows.isEmpty ? null : rows.first;
    } catch (_) {
      return null;
    }
  }

  Future<DiagnosisRecord?> _lastDiagnosis() async {
    try {
      return await _diagnoses.latest();
    } catch (_) {
      return null;
    }
  }
}
