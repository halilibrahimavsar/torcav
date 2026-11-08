import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/errors/failures.dart';
import 'package:torcav/core/network/connected_signal.dart';
import 'package:torcav/features/heatmap/domain/services/connected_signal_service.dart';
import 'package:torcav/features/monitoring/data/repositories/monitoring_repository_impl.dart';
import 'package:torcav/features/wifi_scan/domain/entities/scan_request.dart';
import 'package:torcav/features/wifi_scan/domain/entities/scan_snapshot.dart';
import 'package:torcav/features/wifi_scan/domain/entities/wifi_observation.dart';
import 'package:torcav/features/wifi_scan/domain/entities/wifi_network.dart';
import 'package:torcav/features/wifi_scan/domain/repositories/wifi_repository.dart';

import '../../../../helpers/fixtures.dart';

class _MockWifiRepository extends Mock implements WifiRepository {}

class _MockSignal extends Mock implements ConnectedSignalService {}

ScanSnapshot _snapshot(List<WifiNetwork> networks, {bool cached = false}) =>
    ScanSnapshot(
      timestamp: DateTime(2026, 11, 9),
      backendUsed: 'test',
      interfaceName: 'wlan0',
      networks: [
        for (final n in networks) WifiObservation.fromSingleNetwork(n),
      ],
      channelStats: const [],
      bandStats: const [],
      isFromCache: cached,
    );

void main() {
  late _MockWifiRepository wifi;
  late _MockSignal signal;
  late MonitoringRepositoryImpl repo;

  setUpAll(() {
    registerFallbackValue(const ScanRequest());
  });

  setUp(() {
    wifi = _MockWifiRepository();
    signal = _MockSignal();
    when(() => signal.getConnectedSignal()).thenAnswer((_) async => null);
    repo = MonitoringRepositoryImpl(wifi, signal);
  });

  group('monitorNetworks', () {
    test('yields scan results as they arrive', () async {
      final networks = [buildWifiNetwork(bssid: '00:11:22:33:44:55')];
      when(() => wifi.scanNetworks()).thenAnswer((_) async => Right(networks));

      final result =
          await repo
              .monitorNetworks(interval: const Duration(milliseconds: 1))
              .first;

      expect(result.isRight(), isTrue);
      result.fold((_) => fail('should be Right'), (list) {
        expect(list, hasLength(1));
        expect(list.first.bssid, '00:11:22:33:44:55');
      });
    });

    test('yields failure when underlying scan fails', () async {
      when(
        () => wifi.scanNetworks(),
      ).thenAnswer((_) async => const Left(ScanFailure('denied')));

      final result =
          await repo
              .monitorNetworks(interval: const Duration(milliseconds: 1))
              .first;
      expect(result.isLeft(), isTrue);
    });
  });

  group('monitorNetwork', () {
    test('yields Right(network) when BSSID is found in scan result', () async {
      when(() => wifi.scanSnapshot(any())).thenAnswer(
        (_) async => Right<Failure, ScanSnapshot>(
          _snapshot([
            buildWifiNetwork(),
            buildWifiNetwork(bssid: '11:22:33:44:55:66'),
          ]),
        ),
      );

      final result =
          await repo
              .monitorNetwork(
                'AA:BB:CC:DD:EE:FF',
                interval: const Duration(milliseconds: 1),
              )
              .first;

      expect(result.isRight(), isTrue);
      result.fold((_) => fail('should be Right'), (n) {
        expect(n.bssid, 'AA:BB:CC:DD:EE:FF');
      });
    });

    test('yields Left(ScanFailure) when BSSID is absent from scan', () async {
      when(() => wifi.scanSnapshot(any())).thenAnswer(
        (_) async => Right<Failure, ScanSnapshot>(
          _snapshot([buildWifiNetwork(bssid: '11:22:33:44:55:66')]),
        ),
      );

      final result =
          await repo
              .monitorNetwork(
                'AA:BB:CC:DD:EE:FF',
                interval: const Duration(milliseconds: 1),
              )
              .first;

      expect(result.isLeft(), isTrue);
      result.fold(
        (f) => expect(f, isA<ScanFailure>()),
        (_) => fail('should be Left'),
      );
    });

    test('propagates failures from underlying repository', () async {
      when(
        () => wifi.scanSnapshot(any()),
      ).thenAnswer((_) async => const Left(ScanFailure('boom')));

      final result =
          await repo
              .monitorNetwork(
                'AA:BB:CC:DD:EE:FF',
                interval: const Duration(milliseconds: 1),
              )
              .first;
      expect(result.isLeft(), isTrue);
    });

    test(
      'the connected access point is read from the radio, not rescanned',
      () async {
        when(() => wifi.scanSnapshot(any())).thenAnswer(
          (_) async => Right<Failure, ScanSnapshot>(
            _snapshot([buildWifiNetwork(signalStrength: -60)]),
          ),
        );
        var rssi = -50;
        when(() => signal.getConnectedSignal()).thenAnswer(
          (_) async => ConnectedSignal(
            ssid: 'Lab',
            bssid: 'AA:BB:CC:DD:EE:FF',
            rssi: rssi--,
            frequency: 2437,
            linkSpeedMbps: 300,
            timestamp: DateTime(2026, 11, 9),
          ),
        );

        final readings =
            await repo
                .monitorNetwork(
                  'aa:bb:cc:dd:ee:ff',
                  interval: const Duration(milliseconds: 1),
                )
                .take(3)
                .toList();

        final values = [
          for (final r in readings)
            r.getOrElse(() => throw 'left').signalStrength,
        ];
        // First from the scan, then live radio readings.
        expect(values, [-60, -50, -51]);
        verify(() => wifi.scanSnapshot(any())).called(1);
      },
    );

    test('a cached scan does not repeat an old reading as new', () async {
      var call = 0;
      when(() => wifi.scanSnapshot(any())).thenAnswer((_) async {
        call++;
        return Right<Failure, ScanSnapshot>(
          _snapshot([
            buildWifiNetwork(signalStrength: call == 3 ? -70 : -60),
          ], cached: call == 2),
        );
      });

      final readings =
          await repo
              .monitorNetwork(
                'AA:BB:CC:DD:EE:FF',
                interval: const Duration(milliseconds: 1),
              )
              .take(2)
              .toList();

      final values = [
        for (final r in readings)
          r.getOrElse(() => throw 'left').signalStrength,
      ];
      expect(values, [-60, -70]);
      expect(call, 3);
    });
  });
}
