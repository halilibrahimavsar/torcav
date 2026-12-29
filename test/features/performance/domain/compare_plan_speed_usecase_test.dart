import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/features/performance/domain/entities/plan_comparison.dart';
import 'package:torcav/core/network/network_context_type.dart';
import 'package:torcav/features/performance/domain/entities/measured_on.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_result.dart';
import 'package:torcav/features/performance/domain/services/home_line_samples.dart';
import 'package:torcav/features/security/data/stores/network_context_override_store.dart';
import 'package:torcav/features/performance/domain/repositories/speed_test_history_repository.dart';
import 'package:torcav/features/performance/domain/usecases/compare_plan_speed_usecase.dart';
import 'package:torcav/core/settings/app_settings.dart';
import 'package:torcav/core/settings/app_settings_store.dart';

class _FakeHistory extends Fake implements SpeedTestHistoryRepository {
  List<SpeedTestResult> results = [];

  @override
  Future<List<SpeedTestResult>> getRecent({int limit = 20}) async =>
      results.take(limit).toList();
}

class _FakeSettingsStore extends Fake implements AppSettingsStore {
  AppSettings settings = const AppSettings();

  @override
  AppSettings get value => settings;

  @override
  Stream<AppSettings> get changes => const Stream.empty();
}

SpeedTestResult _result(double downloadMbps, {DateTime? at}) => SpeedTestResult(
  recordedAt: at ?? DateTime(2026, 7, 7),
  latencyMs: 20,
  jitterMs: 3,
  downloadMbps: downloadMbps,
  uploadMbps: 10,
  measuredOn: const MeasuredOn(link: MeasuredLink.wifi, ssid: 'Home'),
);

class _FakeOverrides extends Fake implements NetworkContextOverrideStore {
  final Map<String, NetworkContextType> byBssid = {};

  @override
  Future<NetworkContextType?> get(String bssid) async => byBssid[bssid];
}

void main() {
  late _FakeHistory history;
  late _FakeSettingsStore settings;
  late ComparePlanSpeedUseCase usecase;
  late _FakeOverrides overrides;

  setUp(() {
    history = _FakeHistory();
    settings = _FakeSettingsStore();
    overrides = _FakeOverrides();
    usecase = ComparePlanSpeedUseCase(
      HomeLineSamples(history, overrides),
      settings,
    );
  });

  test('returns null when no plan speed is declared', () async {
    history.results = [_result(50)];
    expect(await usecase(), isNull);
  });

  test('plan set but no tests → noData verdict', () async {
    settings.settings = const AppSettings(planDownloadMbps: 100);
    final comparison = await usecase();
    expect(comparison, isNotNull);
    expect(comparison!.sampleCount, 0);
    expect(comparison.verdict, PlanVerdict.noData);
    expect(comparison.deliveredRatio, 0);
  });

  test('averages recent tests and keeps the best sample', () async {
    settings.settings = const AppSettings(planDownloadMbps: 100);
    history.results = [
      _result(90, at: DateTime(2026, 7, 7, 12)),
      _result(70, at: DateTime(2026, 7, 6, 12)),
    ];

    final comparison = await usecase();
    expect(comparison!.avgDownloadMbps, closeTo(80, 0.001));
    expect(comparison.bestDownloadMbps, 90);
    expect(comparison.sampleCount, 2);
    expect(comparison.lastSampleAt, DateTime(2026, 7, 7, 12));
    expect(comparison.verdict, PlanVerdict.delivering);
  });

  test(
    'verdict thresholds: 80% delivering, 50% acceptable, below under',
    () async {
      settings.settings = const AppSettings(planDownloadMbps: 100);

      history.results = [_result(80)];
      expect((await usecase())!.verdict, PlanVerdict.delivering);

      history.results = [_result(79.9)];
      expect((await usecase())!.verdict, PlanVerdict.acceptable);

      history.results = [_result(50)];
      expect((await usecase())!.verdict, PlanVerdict.acceptable);

      history.results = [_result(49.9)];
      expect((await usecase())!.verdict, PlanVerdict.underDelivering);
    },
  );

  test('respects the sample limit', () async {
    settings.settings = const AppSettings(planDownloadMbps: 100);
    history.results = List.generate(20, (i) => _result(100 - i.toDouble()));

    final comparison = await usecase(sampleLimit: 5);
    expect(comparison!.sampleCount, 5);
    // Average of 100, 99, 98, 97, 96.
    expect(comparison.avgDownloadMbps, closeTo(98, 0.001));
  });

  group('only the home line counts against the plan', () {
    SpeedTestResult on(double mbps, MeasuredOn where) => SpeedTestResult(
      recordedAt: DateTime(2026, 11, 24),
      latencyMs: 20,
      jitterMs: 3,
      downloadMbps: mbps,
      uploadMbps: 10,
      measuredOn: where,
    );

    const homeWifi = MeasuredOn(
      link: MeasuredLink.wifi,
      ssid: 'Home',
      bssid: 'aa:bb:cc:dd:ee:ff',
      context: NetworkContextType.home,
    );
    const mobile = MeasuredOn(
      link: MeasuredLink.mobile,
      carrier: 'Turkcell',
      generation: '4G',
    );
    const cafe = MeasuredOn(
      link: MeasuredLink.wifi,
      ssid: 'Cafe',
      bssid: '11:22:33:44:55:66',
      context: NetworkContextType.public,
    );

    setUp(() {
      settings.settings = const AppSettings(planDownloadMbps: 100);
    });

    test('a mobile-data test is not compared with the home plan', () async {
      history.results = [on(15, mobile), on(90, homeWifi)];
      final comparison = await usecase();
      expect(comparison!.sampleCount, 1);
      expect(comparison.avgDownloadMbps, 90);
    });

    test('a test on public Wi-Fi is left out', () async {
      history.results = [on(8, cafe), on(80, homeWifi)];
      expect((await usecase())!.avgDownloadMbps, 80);
    });

    test('results saved before the link was recorded are left out', () async {
      history.results = [
        SpeedTestResult(
          recordedAt: DateTime(2026, 7, 7),
          latencyMs: 20,
          jitterMs: 3,
          downloadMbps: 12,
          uploadMbps: 5,
        ),
      ];
      expect((await usecase())!.sampleCount, 0);
    });

    test('cable counts like Wi-Fi: both are the home line', () async {
      history.results = [on(95, const MeasuredOn(link: MeasuredLink.ethernet))];
      expect((await usecase())!.sampleCount, 1);
    });

    test('a network the user later marked as home counts', () async {
      overrides.byBssid['11:22:33:44:55:66'] = NetworkContextType.home;
      history.results = [on(70, cafe)];
      expect((await usecase())!.sampleCount, 1);
    });

    test('mobile results do not use up the sample window', () async {
      history.results = [
        for (var i = 0; i < 30; i++) on(10, mobile),
        on(88, homeWifi),
      ];
      final comparison = await usecase();
      expect(comparison!.sampleCount, 1);
      expect(comparison.avgDownloadMbps, 88);
    });
  });
}
