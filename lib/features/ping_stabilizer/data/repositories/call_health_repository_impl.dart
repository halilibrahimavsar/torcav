import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/call_health_result.dart';
import '../../domain/repositories/call_health_repository.dart';
import '../../domain/services/mos_calculator.dart';
import '../datasources/stun_probe_datasource.dart';

@LazySingleton(as: CallHealthRepository)
class CallHealthRepositoryImpl implements CallHealthRepository {
  final StunProbeDataSource _dataSource;

  const CallHealthRepositoryImpl(this._dataSource);

  @override
  Future<Either<Failure, CallHealthResult>> assessCallHealth() async {
    try {
      final probe = await _dataSource.performProbe();

      // Nothing came back: there is no latency or jitter to score, and a
      // "bad call quality" made of zeros would blame the line for it.
      if (probe.packetLossPct >= 100) {
        return const Left(
          NetworkFailure(
            'Call health: the STUN server did not answer',
            messageKey: 'failureCallHealthNoReply',
          ),
        );
      }

      final rFactor = MosCalculator.calculateRFactor(
        rttMs: probe.rttMs,
        jitterMs: probe.jitterMs,
        packetLossPct: probe.packetLossPct,
      );

      final mos = MosCalculator.rFactorToMos(rFactor);

      final result = CallHealthResult(
        mosScore: double.parse(mos.toStringAsFixed(1)),
        rFactor: double.parse(rFactor.toStringAsFixed(1)),
        rttMs: double.parse(probe.rttMs.toStringAsFixed(1)),
        jitterMs: double.parse(probe.jitterMs.toStringAsFixed(1)),
        packetLossPct: double.parse(probe.packetLossPct.toStringAsFixed(1)),
        natType: probe.natType,
        publicIp: probe.publicIp,
        testedAt: DateTime.now(),
      );

      return Right(result);
    } catch (e) {
      return Left(
        NetworkFailure(
          'Call health assessment failed: $e',
          messageKey: 'failureCallHealth',
        ),
      );
    }
  }
}
