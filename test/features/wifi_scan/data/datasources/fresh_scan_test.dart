import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/features/wifi_scan/data/datasources/android_wifi_data_source.dart';
import 'package:wifi_scan/wifi_scan.dart';

class _MockWiFiScan extends Mock implements WiFiScan {}

class _MockAp extends Mock implements WiFiAccessPoint {}

WiFiAccessPoint _ap(int timestampUs) {
  final ap = _MockAp();
  when(() => ap.timestamp).thenReturn(timestampUs);
  return ap;
}

/// `startScan()` only queues a scan: reading right after it returned the
/// previous scan's networks while the app called them fresh. These pin the
/// wait for genuinely new results.
void main() {
  late _MockWiFiScan wifi;
  late StreamController<List<WiFiAccessPoint>> results;

  setUp(() {
    wifi = _MockWiFiScan();
    results = StreamController<List<WiFiAccessPoint>>.broadcast();
    when(
      () => wifi.onScannedResultsAvailable,
    ).thenAnswer((_) => results.stream);
    when(() => wifi.canStartScan()).thenAnswer((_) async => CanStartScan.yes);
    when(() => wifi.getScannedResults()).thenAnswer((_) async => [_ap(100)]);
  });

  tearDown(() => results.close());

  test('waits for results newer than the cache', () async {
    when(() => wifi.startScan()).thenAnswer((_) async {
      // The plugin replays the cached list on listen, then the scan lands.
      scheduleMicrotask(() => results.add([_ap(100)]));
      Future<void>.delayed(
        const Duration(milliseconds: 30),
        () => results.add([_ap(100), _ap(250)]),
      );
      return true;
    });

    final fresh = await AndroidWifiDataSource.requestFreshScan(
      wifi,
      timeout: const Duration(seconds: 1),
    );
    expect(fresh, isTrue);
  });

  test('the replayed cache alone does not count as fresh', () async {
    when(() => wifi.startScan()).thenAnswer((_) async {
      scheduleMicrotask(() => results.add([_ap(100)]));
      return true;
    });

    final fresh = await AndroidWifiDataSource.requestFreshScan(
      wifi,
      timeout: const Duration(milliseconds: 100),
    );
    expect(fresh, isFalse);
  });

  test('a throttled scan is reported as not fresh without waiting', () async {
    when(
      () => wifi.canStartScan(),
    ).thenAnswer((_) async => CanStartScan.notSupported);

    expect(await AndroidWifiDataSource.requestFreshScan(wifi), isFalse);
    verifyNever(() => wifi.startScan());
  });

  test('a refused scan is not waited for', () async {
    when(() => wifi.startScan()).thenAnswer((_) async => false);
    final sw = Stopwatch()..start();
    expect(await AndroidWifiDataSource.requestFreshScan(wifi), isFalse);
    expect(sw.elapsed, lessThan(const Duration(seconds: 1)));
  });
}
