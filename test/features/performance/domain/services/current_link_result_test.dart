import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/features/performance/domain/entities/measured_on.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_result.dart';
import 'package:torcav/features/performance/domain/services/current_link_result.dart';

SpeedTestResult _r(double mbps, MeasuredOn on) => SpeedTestResult(
  recordedAt: DateTime(2026, 11, 24),
  latencyMs: 20,
  jitterMs: 2,
  downloadMbps: mbps,
  uploadMbps: 5,
  measuredOn: on,
);

void main() {
  const home = MeasuredOn(
    link: MeasuredLink.wifi,
    ssid: 'Home',
    bssid: 'aa:bb:cc:dd:ee:ff',
  );
  const office = MeasuredOn(link: MeasuredLink.wifi, ssid: 'Office');
  const mobile = MeasuredOn(link: MeasuredLink.mobile, carrier: 'Turkcell');

  final recent = [_r(15, mobile), _r(300, office), _r(80, home)];

  test('on Wi-Fi, a newer mobile-data test does not stand in', () {
    final picked = latestOnCurrentLink(
      recent,
      onWifi: true,
      bssid: 'AA:BB:CC:DD:EE:FF',
    );
    expect(picked!.downloadMbps, 80);
  });

  test('another band of the same router matches by name', () {
    final picked = latestOnCurrentLink(
      recent,
      onWifi: true,
      bssid: '11:11:11:11:11:11',
      ssid: 'Home',
    );
    expect(picked!.downloadMbps, 80);
  });

  test('over mobile data, the newest mobile result', () {
    expect(latestOnCurrentLink(recent, onWifi: false)!.downloadMbps, 15);
  });

  test('a result whose link was never recorded matches nothing', () {
    final legacy = [_r(50, MeasuredOn.unknown)];
    expect(latestOnCurrentLink(legacy, onWifi: true), isNull);
    expect(latestOnCurrentLink(legacy, onWifi: false), isNull);
  });
}
