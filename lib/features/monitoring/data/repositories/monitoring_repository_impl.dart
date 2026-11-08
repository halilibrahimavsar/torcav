import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../features/wifi_scan/domain/entities/scan_request.dart';
import '../../../../features/wifi_scan/domain/entities/wifi_network.dart';
import '../../../../features/wifi_scan/domain/repositories/wifi_repository.dart';
import '../../../heatmap/domain/services/connected_signal_service.dart';
import '../../domain/repositories/monitoring_repository.dart';

@LazySingleton(as: MonitoringRepository)
class MonitoringRepositoryImpl implements MonitoringRepository {
  final WifiRepository _wifiRepository;
  final ConnectedSignalService _signal;

  MonitoringRepositoryImpl(this._wifiRepository, this._signal);

  /// The connected access point is read from the radio this often.
  static const connectedInterval = Duration(seconds: 1);

  static const _maxBackoff = Duration(seconds: 60);

  @override
  Stream<Either<Failure, List<WifiNetwork>>> monitorNetworks({
    Duration interval = const Duration(seconds: 5),
  }) async* {
    var consecutiveErrors = 0;
    while (true) {
      final result = await _wifiRepository.scanNetworks();
      if (result.isLeft()) {
        consecutiveErrors++;
        final backoff = Duration(
          milliseconds: (interval.inMilliseconds *
                  (1 << consecutiveErrors.clamp(0, 6)))
              .clamp(interval.inMilliseconds, _maxBackoff.inMilliseconds),
        );
        yield result;
        await Future<void>.delayed(backoff);
      } else {
        consecutiveErrors = 0;
        yield result;
        await Future<void>.delayed(interval);
      }
    }
  }

  /// Follows one access point's signal.
  ///
  /// The one the phone is connected to is read straight from the radio
  /// every [connectedInterval] — no scan, so Android's scan throttle does
  /// not apply. Any other network can only be read by a scan, which Android
  /// allows about four times per two minutes; a scan the OS answered from
  /// its cache repeats an old reading, so it is not emitted as a new sample.
  @override
  Stream<Either<Failure, WifiNetwork>> monitorNetwork(
    String bssid, {
    Duration interval = const Duration(seconds: 5),
  }) async* {
    final target = bssid.toUpperCase();
    WifiNetwork? base;
    var consecutiveErrors = 0;
    while (true) {
      if (base != null) {
        final link = await _signal.getConnectedSignal().catchError(
          (Object _) => null,
        );
        if (link != null && link.bssid.toUpperCase() == target) {
          yield Right(base.copyWith(signalStrength: link.rssi));
          await Future<void>.delayed(connectedInterval);
          continue;
        }
      }

      final result = await _wifiRepository.scanSnapshot(
        const ScanRequest(passes: 1),
      );
      final failure = result.fold<Failure?>((f) => f, (_) => null);
      if (failure != null) {
        consecutiveErrors++;
        yield Left(failure);
        await Future<void>.delayed(_backoff(interval, consecutiveErrors));
        continue;
      }
      consecutiveErrors = 0;

      final snapshot = result.getOrElse(() => throw StateError('unreachable'));
      final network =
          snapshot
              .toLegacyNetworks()
              .where((n) => n.bssid.toUpperCase() == target)
              .firstOrNull;
      if (network == null) {
        yield const Left(
          ScanFailure(
            'Network not found',
            messageKey: 'failureNetworkNotFound',
          ),
        );
      } else if (base == null || !snapshot.isFromCache) {
        base = network;
        yield Right(network);
      }
      await Future<void>.delayed(interval);
    }
  }

  static Duration _backoff(Duration interval, int errors) => Duration(
    milliseconds: (interval.inMilliseconds * (1 << errors.clamp(0, 6))).clamp(
      interval.inMilliseconds,
      _maxBackoff.inMilliseconds,
    ),
  );
}
