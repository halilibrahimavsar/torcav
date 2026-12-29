import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/dns_candidate.dart';
import '../../domain/entities/jitter_sample.dart';
import '../../domain/entities/stabilization_session.dart';
import '../../domain/entities/stabilizer_preflight.dart';
import '../../domain/repositories/ping_stabilizer_repository.dart';
import '../datasources/ping_stabilizer_channel.dart';

@LazySingleton(as: PingStabilizerRepository)
class PingStabilizerRepositoryImpl implements PingStabilizerRepository {
  final PingStabilizerChannel _channel;
  final _uuid = const Uuid();

  PingStabilizerRepositoryImpl(this._channel);

  @override
  Future<Either<Failure, bool>> isVpnPrepared() async {
    try {
      return Right(await _channel.isPrepared());
    } catch (e) {
      return Left(PermissionFailure('Could not query VPN state: $e'));
    }
  }

  @override
  Future<bool> isTunnelRunning() async {
    try {
      return await _channel.isRunning();
    } catch (_) {
      return false;
    }
  }

  @override
  Future<StabilizerPreflight> preflight() async {
    try {
      return await _channel.preflight();
    } catch (_) {
      return StabilizerPreflight.clear;
    }
  }

  @override
  Future<bool> consumeUnexpectedStop() async {
    try {
      return await _channel.consumeUnexpectedStop();
    } catch (_) {
      return false;
    }
  }

  @override
  Future<List<String>> systemDnsServers() async {
    try {
      return await _channel.systemDns();
    } catch (_) {
      return const [];
    }
  }

  @override
  Future<Either<Failure, bool>> requestVpnPermission() async {
    try {
      return Right(await _channel.requestPermission());
    } catch (e) {
      return Left(PermissionFailure('VPN consent flow failed: $e'));
    }
  }

  @override
  Future<Either<Failure, StabilizationSession>> start() async {
    try {
      final ok = await _channel.start();
      if (!ok) {
        return const Left(
          ServerFailure('Native VPN service refused to start.'),
        );
      }
      return Right(
        StabilizationSession(id: _uuid.v4(), startedAt: DateTime.now()),
      );
    } catch (e) {
      return Left(ServerFailure('Failed to start tunnel: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> stop() async {
    try {
      await _channel.stop();
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to stop tunnel: $e'));
    }
  }

  @override
  Stream<JitterSample> observeSamples() => _channel.samples();

  @override
  Stream<StabilizerStopReason> observeTunnelStopped() =>
      _channel.tunnelStopped();

  @override
  Future<Either<Failure, List<DnsCandidate>>> benchmarkDns(
    List<DnsCandidate> candidates,
  ) async {
    try {
      return Right(await _channel.benchmarkDns(candidates));
    } catch (e) {
      return Left(ServerFailure('DNS benchmark failed: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> setActiveDns(DnsCandidate candidate) async {
    try {
      await _channel.setDns(candidate.ip);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('DNS update rejected: $e'));
    }
  }

  @override
  Future<void> pushNativeConfig({
    required double jitterThresholdMs,
    required bool autoSwitchDns,
    required List<DnsCandidate> candidates,
    required Map<String, String> notificationStrings,
  }) {
    return _channel.updateConfig(
      jitterThresholdMs: jitterThresholdMs,
      autoSwitchDns: autoSwitchDns,
      candidates: candidates,
      strings: notificationStrings,
    );
  }
}
