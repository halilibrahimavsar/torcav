import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/errors/failures.dart';
import 'package:torcav/core/settings/app_settings.dart';
import 'package:torcav/core/settings/app_settings_store.dart';
import 'package:torcav/features/wifi_scan/domain/entities/scan_request.dart';
import 'package:torcav/features/wifi_scan/domain/entities/scan_snapshot.dart';
import 'package:torcav/features/wifi_scan/domain/services/live_scan_service.dart';
import 'package:torcav/features/wifi_scan/domain/services/scan_session_store.dart';
import 'package:torcav/features/wifi_scan/domain/usecases/scan_wifi.dart';

import '../../../../helpers/fixtures.dart';

class _MockScanWifi extends Mock implements ScanWifi {}

class _MockStore extends Mock implements ScanSessionStore {}

class _MockSettings extends Mock implements AppSettingsStore {}

ScanSnapshot _snap({bool cached = false}) => ScanSnapshot(
  timestamp: DateTime(2026, 11, 9),
  backendUsed: 'android',
  interfaceName: 'wlan0',
  networks: const [],
  channelStats: const [],
  bandStats: const [],
  isFromCache: cached,
);

void main() {
  late _MockScanWifi scanWifi;
  late _MockStore store;
  late _MockSettings settings;
  late LiveScanService service;
  late DateTime now;

  setUpAll(() {
    registerFallbackValue(const ScanRequest());
    registerFallbackValue(_snap());
  });

  setUp(() {
    scanWifi = _MockScanWifi();
    store = _MockStore();
    settings = _MockSettings();
    when(() => settings.value).thenReturn(const AppSettings());
    when(() => store.latest).thenReturn(buildScanSnapshot());
    now = DateTime(2026, 11, 9, 12);
    service = LiveScanService(scanWifi, store, settings)..now = () => now;
  });

  void scanReturns(ScanSnapshot snapshot) {
    when(
      () => scanWifi(request: any(named: 'request')),
    ).thenAnswer((_) async => Right(snapshot));
  }

  test('a fresh scan is stored', () async {
    scanReturns(_snap());
    expect(await service.refresh(), LiveScanOutcome.fresh);
    verify(() => store.add(any())).called(1);
  });

  test('a cached answer is not stored as a new snapshot', () async {
    scanReturns(_snap(cached: true));
    expect(await service.refresh(), LiveScanOutcome.cached);
    verifyNever(() => store.add(any()));
  });

  test(
    'with no history yet, even cached results are better than none',
    () async {
      when(() => store.latest).thenReturn(null);
      scanReturns(_snap(cached: true));
      expect(await service.refresh(), LiveScanOutcome.cached);
      verify(() => store.add(any())).called(1);
    },
  );

  test('automatic refreshes stay inside the interval', () async {
    scanReturns(_snap());
    await service.refresh();
    now = now.add(const Duration(seconds: 10));
    expect(await service.refresh(), LiveScanOutcome.skipped);
    now = now.add(LiveScanService.minInterval);
    expect(await service.refresh(), LiveScanOutcome.fresh);
    verify(() => scanWifi(request: any(named: 'request'))).called(2);
  });

  test('a forced refresh ignores the interval', () async {
    scanReturns(_snap());
    await service.refresh();
    expect(await service.refresh(force: true), LiveScanOutcome.fresh);
  });

  test('concurrent calls share one scan', () async {
    scanReturns(_snap());
    final results = await Future.wait([
      service.refresh(),
      service.refresh(force: true),
    ]);
    expect(results, [LiveScanOutcome.fresh, LiveScanOutcome.fresh]);
    verify(() => scanWifi(request: any(named: 'request'))).called(1);
  });

  test('a failed scan reports failure without storing', () async {
    when(
      () => scanWifi(request: any(named: 'request')),
    ).thenAnswer((_) async => const Left(PermissionFailure('no')));
    expect(await service.refresh(), LiveScanOutcome.failed);
    verifyNever(() => store.add(any()));
  });
}
