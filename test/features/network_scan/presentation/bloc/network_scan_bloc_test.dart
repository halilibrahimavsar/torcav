import 'package:torcav/core/errors/failures.dart';
import 'package:dartz/dartz.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/features/network_scan/domain/repositories/network_scan_repository.dart';
import 'package:torcav/features/network_scan/domain/services/new_device_detector.dart';
import 'package:torcav/features/network_scan/presentation/bloc/network_scan_bloc.dart';
import 'package:torcav/core/settings/app_settings_store.dart';
import 'package:torcav/core/settings/app_settings.dart';
import 'package:torcav/features/network_scan/domain/entities/network_scan_profile.dart';

class MockNetworkScanRepository extends Mock implements NetworkScanRepository {}

class MockNewDeviceDetector extends Mock implements NewDeviceDetector {}

class MockAppSettingsStore extends Mock implements AppSettingsStore {}

void main() {
  late NetworkScanBloc bloc;
  late MockNetworkScanRepository mockRepository;
  late MockNewDeviceDetector mockDetector;
  late MockAppSettingsStore mockSettingsStore;
  late AppSettings settings;

  setUpAll(() {
    registerFallbackValue(NetworkScanProfile.fast);
    registerFallbackValue(PortScanMethod.auto);
    registerFallbackValue(const AppSettings());
  });

  setUp(() {
    mockRepository = MockNetworkScanRepository();
    mockDetector = MockNewDeviceDetector();
    mockSettingsStore = MockAppSettingsStore();

    // A real-ish store: consent is persisted through update().
    settings = const AppSettings();
    when(() => mockSettingsStore.value).thenAnswer((_) => settings);
    when(() => mockSettingsStore.update(any())).thenAnswer((inv) {
      settings = inv.positionalArguments.first as AppSettings;
    });

    when(
      () => mockDetector.review(any(), subnet: any(named: 'subnet')),
    ).thenAnswer((_) async => []);

    bloc = NetworkScanBloc(mockRepository, mockDetector, mockSettingsStore);
  });

  tearDown(() {
    bloc.close();
  });

  group('NetworkScanBloc Safety Enforcement', () {
    blocTest<NetworkScanBloc, NetworkScanState>(
      'emits NetworkScanError when deepScan is requested in strictSafetyMode',
      build: () {
        // Need to give consent first for the logic to reach safety check
        bloc.add(const AcknowledgeLegalRisk(true));
        return bloc;
      },
      act:
          (bloc) => bloc.add(
            const StartNetworkScan(target: '192.168.1.0/24', deepScan: true),
          ),
      expect:
          () => [
            NetworkScanInitial(),
            // The key is the part that matters: the message is English
            // detail for logs, the key is what the user actually reads.
            const NetworkScanError(
              'Deep scanning is disabled when Strict Safety Mode is active.',
              messageKey: 'failureDeepScanBlocked',
            ),
          ],
    );

    blocTest<NetworkScanBloc, NetworkScanState>(
      'allows deepScan when strictSafetyMode is OFF',
      build: () {
        settings = const AppSettings(strictSafetyMode: false);
        when(
          () => mockRepository.scanWithProfile(
            any(),
            profile: any(named: 'profile'),
            method: any(named: 'method'),
          ),
        ).thenAnswer((_) => const Stream.empty());

        bloc.add(const AcknowledgeLegalRisk(true));
        return bloc;
      },
      act:
          (bloc) => bloc.add(
            const StartNetworkScan(target: '192.168.1.0/24', deepScan: true),
          ),
      expect:
          () => [
            NetworkScanInitial(),
            isA<NetworkScanLoading>(),
            isA<NetworkScanLoaded>()
                .having((s) => s.devices, 'devices', isEmpty)
                .having((s) => s.hosts, 'hosts', isEmpty),
          ],
    );
  });

  group('a refused scan', () {
    blocTest<NetworkScanBloc, NetworkScanState>(
      'keeps saying why instead of showing an empty network',
      build: () {
        settings = const AppSettings(lanScanConsentGiven: true);
        when(
          () => mockRepository.scanWithProfile(
            any(),
            profile: any(named: 'profile'),
            method: any(named: 'method'),
          ),
        ).thenAnswer(
          (_) => Stream.value(
            const Left(
              ScanFailure(
                'No Wi-Fi or cable network.',
                messageKey: 'failureScanNeedsLocalNetwork',
              ),
            ),
          ),
        );
        return bloc;
      },
      act: (bloc) => bloc.add(const StartNetworkScan(target: '192.168.1.0/24')),
      expect:
          () => [
            isA<NetworkScanLoading>(),
            const NetworkScanError(
              'No Wi-Fi or cable network.',
              messageKey: 'failureScanNeedsLocalNetwork',
            ),
          ],
    );
  });

  group('consent', () {
    blocTest<NetworkScanBloc, NetworkScanState>(
      'accepting runs the scan that asked for consent',
      build: () {
        when(
          () => mockRepository.scanWithProfile(
            any(),
            profile: any(named: 'profile'),
            method: any(named: 'method'),
          ),
        ).thenAnswer((_) => const Stream.empty());
        return bloc;
      },
      act: (bloc) async {
        bloc.add(const StartNetworkScan(target: '192.168.1.0/24'));
        await Future<void>.delayed(Duration.zero);
        bloc.add(const AcknowledgeLegalRisk(true));
      },
      expect:
          () => [
            NetworkScanConsentRequired(),
            NetworkScanInitial(),
            isA<NetworkScanLoading>(),
            isA<NetworkScanLoaded>(),
          ],
      verify: (_) => expect(settings.lanScanConsentGiven, isTrue),
    );

    blocTest<NetworkScanBloc, NetworkScanState>(
      'consent given once is not asked for again',
      build: () {
        settings = const AppSettings(lanScanConsentGiven: true);
        when(
          () => mockRepository.scanWithProfile(
            any(),
            profile: any(named: 'profile'),
            method: any(named: 'method'),
          ),
        ).thenAnswer((_) => const Stream.empty());
        return bloc;
      },
      act: (bloc) => bloc.add(const StartNetworkScan(target: '192.168.1.0/24')),
      expect: () => [isA<NetworkScanLoading>(), isA<NetworkScanLoaded>()],
    );
  });
}
