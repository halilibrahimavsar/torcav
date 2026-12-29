import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:torcav/core/network/clean_network_info.dart';

class MockNetworkInfo extends Mock implements NetworkInfo {}

void main() {
  late MockNetworkInfo platform;
  late CleanNetworkInfo info;

  setUp(() {
    platform = MockNetworkInfo();
    info = CleanNetworkInfo(platform);
  });

  test('what Android withholds reads as unavailable', () async {
    when(
      () => platform.getWifiName(),
    ).thenAnswer((_) async => '<unknown ssid>');
    when(
      () => platform.getWifiBSSID(),
    ).thenAnswer((_) async => '02:00:00:00:00:00');

    expect(await info.getWifiName(), isNull);
    expect(await info.getWifiBSSID(), isNull);
  });

  test('a real network passes through unchanged', () async {
    when(() => platform.getWifiName()).thenAnswer((_) async => '"Home"');
    when(
      () => platform.getWifiBSSID(),
    ).thenAnswer((_) async => 'aa:bb:cc:dd:ee:ff');

    expect(await info.getWifiName(), '"Home"');
    expect(await info.getWifiBSSID(), 'aa:bb:cc:dd:ee:ff');
  });
}
