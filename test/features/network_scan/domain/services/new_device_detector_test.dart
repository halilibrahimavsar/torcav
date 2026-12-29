import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:torcav/core/storage/hive_storage_service.dart';
import 'package:torcav/features/network_scan/domain/entities/host_scan_result.dart';
import 'package:torcav/features/network_scan/domain/services/new_device_detector.dart';

class _MockHiveStorage extends Mock implements HiveStorageService {}

class _MockNetworkInfo extends Mock implements NetworkInfo {}

/// What Android gives for every other device on the LAN.
const _noMac = '00:00:00:00:00:00';

HostScanResult _host(int last, {String name = '', String mac = _noMac}) =>
    HostScanResult(
      ip: '192.168.1.$last',
      mac: mac,
      vendor: 'Unknown',
      hostName: name,
      osGuess: '',
      latency: 0,
      services: const [],
      exposureFindings: const [],
      exposureScore: 0,
      deviceType: 'device',
    );

void main() {
  late _MockHiveStorage storage;
  late _MockNetworkInfo info;
  late NewDeviceDetector detector;
  Map<dynamic, dynamic>? saved;

  setUp(() {
    saved = null;
    storage = _MockHiveStorage();
    info = _MockNetworkInfo();
    when(
      () => storage.get<Map<dynamic, dynamic>>('known_devices'),
    ).thenAnswer((_) => saved);
    when(() => storage.save('known_devices', any<dynamic>())).thenAnswer((
      call,
    ) async {
      saved = call.positionalArguments[1] as Map<dynamic, dynamic>;
    });
    when(info.getWifiName).thenAnswer((_) async => '"Home"');
    detector = NewDeviceDetector(storage, info);
  });

  Future<List<String>> scan(List<HostScanResult> hosts) async => [
    for (final h in await detector.review(hosts, subnet: '192.168.1.0/24'))
      h.ip,
  ];

  test('the first scan of a network only learns it', () async {
    expect(await scan([_host(1), _host(20)]), isEmpty);
    expect(saved, isNotNull);
  });

  test('a later device is new, although no device has a MAC', () async {
    await scan([_host(1), _host(20)]);
    expect(await scan([_host(1), _host(20), _host(31)]), ['192.168.1.31']);
    // Reported once, then known.
    expect(await scan([_host(1), _host(31)]), isEmpty);
  });

  test('a new name on a reused address is new', () async {
    await scan([_host(20, name: 'laptop')]);
    expect(await scan([_host(20, name: 'phone')]), ['192.168.1.20']);
  });

  test('a known name on a new address is not', () async {
    await scan([_host(20, name: 'laptop')]);
    expect(await scan([_host(42, name: 'laptop')]), isEmpty);
  });

  test('a name that resolves later does not make the device new', () async {
    await scan([_host(20)]);
    expect(await scan([_host(20, name: 'printer')]), isEmpty);
  });

  test('another network has its own baseline', () async {
    await scan([_host(1)]);
    when(info.getWifiName).thenAnswer((_) async => '"Office"');
    expect(await scan([_host(1), _host(99)]), isEmpty);
  });

  test('an empty scan learns nothing', () async {
    expect(await scan([]), isEmpty);
    expect(saved, isNull);
  });
}
