import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/features/performance/domain/entities/measured_on.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_result.dart';
import 'package:torcav/features/performance/domain/repositories/speed_test_history_repository.dart';
import 'package:torcav/features/performance/domain/services/home_network_registry.dart';
import 'package:torcav/features/performance/domain/services/scheduled_probe_importer.dart';
import 'package:torcav/features/performance/domain/services/scheduled_speed_probe.dart';

class _MockProbe extends Mock implements ScheduledSpeedProbe {}

class _MockHistory extends Mock implements SpeedTestHistoryRepository {}

class _MockNetworks extends Mock implements HomeNetworkRegistry {}

SpeedTestResult _result(int minute, double mbps) => SpeedTestResult(
  recordedAt: DateTime(2026, 11, 9, 10, minute),
  latencyMs: 20,
  jitterMs: 0,
  downloadMbps: mbps,
  uploadMbps: 0,
);

QueuedProbe _queued(int minute, double mbps, {String? network}) =>
    QueuedProbe(_result(minute, mbps), network: network);

void main() {
  late _MockProbe probe;
  late _MockHistory history;
  late ScheduledProbeImporter importer;

  setUpAll(() {
    registerFallbackValue(_result(0, 0));
    registerFallbackValue(DateTime(2026));
  });

  setUp(() {
    probe = _MockProbe();
    history = _MockHistory();
    when(() => history.save(any())).thenAnswer((_) async {});
    when(
      () => history.getRecent(limit: any(named: 'limit')),
    ).thenAnswer((_) async => const []);
    when(() => probe.acknowledge(any())).thenAnswer((_) async {});
    final networks = _MockNetworks();
    when(
      () => networks.lookup('home'),
    ).thenReturn(const MeasuredOn(link: MeasuredLink.wifi, ssid: 'Home'));
    when(() => networks.lookup(null)).thenReturn(MeasuredOn.unknown);
    importer = ScheduledProbeImporter(probe, history, networks);
  });

  test('stores pending results, then acknowledges up to the newest', () async {
    when(() => probe.pending()).thenAnswer(
      (_) async => [_queued(1, 90, network: 'home'), _queued(5, 95)],
    );

    final emitted = <int>[];
    importer.imported.listen(emitted.add);
    expect(await importer.importPending(), 2);
    await Future<void>.delayed(Duration.zero);

    final saved =
        verify(
          () => history.save(captureAny()),
        ).captured.cast<SpeedTestResult>();
    // Only the sample from the network seen as home is credited to it.
    expect(saved.map((r) => r.measuredOn.countsForPlan()), [true, false]);
    verify(() => probe.acknowledge(DateTime(2026, 11, 9, 10, 5))).called(1);
    expect(emitted, [2]);
  });

  test('a failed save keeps the queue for the next attempt', () async {
    when(() => probe.pending()).thenAnswer((_) async => [_queued(1, 90)]);
    when(() => history.save(any())).thenThrow(StateError('db locked'));

    expect(await importer.importPending(), 0);
    verifyNever(() => probe.acknowledge(any()));
  });

  test('results already stored are not stored twice', () async {
    when(() => probe.pending()).thenAnswer((_) async => [_queued(1, 90)]);
    when(
      () => history.getRecent(limit: any(named: 'limit')),
    ).thenAnswer((_) async => [_result(1, 90)]);

    expect(await importer.importPending(), 0);
    verifyNever(() => history.save(any()));
    verify(() => probe.acknowledge(any())).called(1);
  });

  test('nothing pending touches nothing', () async {
    when(() => probe.pending()).thenAnswer((_) async => const []);
    expect(await importer.importPending(), 0);
    verifyNever(() => probe.acknowledge(any()));
  });
}
