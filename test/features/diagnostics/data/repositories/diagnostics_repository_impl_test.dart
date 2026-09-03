import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:torcav/core/errors/failures.dart';
import 'package:torcav/core/network/connected_signal.dart';
import 'package:torcav/core/network/network_context_type.dart';
import 'package:torcav/features/diagnostics/data/repositories/diagnostics_repository_impl.dart';
import 'package:torcav/features/diagnostics/domain/repositories/diagnostics_repository.dart';
import 'package:torcav/features/heatmap/domain/services/connected_signal_service.dart';
import 'package:torcav/features/monitoring/domain/usecases/ping_node_usecase.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_progress.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_result.dart';
import 'package:torcav/features/performance/domain/repositories/speed_test_history_repository.dart';
import 'package:torcav/features/performance/domain/usecases/run_speed_test_usecase.dart';
import 'package:torcav/features/security/data/datasources/dns_test_data_source.dart';
import 'package:torcav/features/security/domain/entities/dns_test_result.dart';
import 'package:torcav/features/security/domain/services/network_context_resolver.dart';
import 'package:torcav/features/wifi_scan/domain/entities/scan_request.dart';
import 'package:torcav/features/wifi_scan/domain/entities/scan_snapshot.dart';
import 'package:torcav/features/wifi_scan/domain/entities/wifi_network.dart';
import 'package:torcav/features/wifi_scan/domain/services/scan_session_store.dart';
import 'package:torcav/features/wifi_scan/domain/usecases/scan_wifi.dart';

import '../../../../helpers/fixtures.dart';

class _MockRunSpeedTest extends Mock implements RunSpeedTestUseCase {}

class _MockDnsDataSource extends Mock implements DnsDataSource {}

class _MockConnectedSignal extends Mock implements ConnectedSignalService {}

class _MockScanStore extends Mock implements ScanSessionStore {}

class _MockContextResolver extends Mock implements NetworkContextResolver {}

class _MockPingNode extends Mock implements PingNodeUseCase {}

class _MockNetworkInfo extends Mock implements NetworkInfo {}

class _MockSpeedHistory extends Mock implements SpeedTestHistoryRepository {}

class _MockScanWifi extends Mock implements ScanWifi {}

class _FakeWifiNetwork extends Fake implements WifiNetwork {}

class _FakeSpeedTestResult extends Fake implements SpeedTestResult {}

class _FakeScanRequest extends Fake implements ScanRequest {}

class _FakeScanSnapshot extends Fake implements ScanSnapshot {}

void main() {
  late _MockRunSpeedTest runSpeedTest;
  late _MockDnsDataSource dns;
  late _MockConnectedSignal connectedSignal;
  late _MockScanStore scanStore;
  late _MockContextResolver contextResolver;
  late _MockPingNode pingNode;
  late _MockNetworkInfo networkInfo;
  late _MockSpeedHistory speedHistory;
  late _MockScanWifi scanWifi;

  setUpAll(() {
    registerFallbackValue(_FakeWifiNetwork());
    registerFallbackValue(_FakeSpeedTestResult());
    registerFallbackValue(_FakeScanRequest());
    registerFallbackValue(_FakeScanSnapshot());
  });

  setUp(() {
    runSpeedTest = _MockRunSpeedTest();
    dns = _MockDnsDataSource();
    connectedSignal = _MockConnectedSignal();
    scanStore = _MockScanStore();
    contextResolver = _MockContextResolver();
    pingNode = _MockPingNode();
    networkInfo = _MockNetworkInfo();
    speedHistory = _MockSpeedHistory();
    scanWifi = _MockScanWifi();

    // Neutral defaults; individual tests override what they care about.
    when(() => scanStore.latest).thenReturn(null);
    when(() => scanStore.add(any())).thenReturn(null);
    // Default: the refresh is refused, so tests exercise the fallback path
    // unless they say otherwise.
    when(
      () => scanWifi(request: any(named: 'request')),
    ).thenAnswer((_) async => const Left(ScanFailure('scan refused')));
    when(
      () => scanWifi(),
    ).thenAnswer((_) async => const Left(ScanFailure('scan refused')));
    when(() => connectedSignal.getConnectedSignal()).thenAnswer(
      (_) async => ConnectedSignal(
        ssid: 'Lab AP',
        bssid: 'AA:BB:CC:DD:EE:FF',
        rssi: -58,
        frequency: 2437,
        linkSpeedMbps: 130,
        timestamp: DateTime(2026, 9, 4),
      ),
    );
    when(
      () => dns.runBenchmarkWithDnssec(),
    ).thenAnswer((_) async => throw StateError('no dns'));
    when(
      () => contextResolver.resolve(any()),
    ).thenAnswer((_) async => NetworkContextType.home);
    when(() => networkInfo.getWifiGatewayIP()).thenAnswer((_) async => null);
    when(
      () => pingNode(any()),
    ).thenAnswer((_) async => const Left(ServerFailure('no ping')));
    when(() => speedHistory.save(any())).thenAnswer((_) async {});
    when(
      () => runSpeedTest(),
    ).thenAnswer((_) => const Stream<SpeedTestProgress>.empty());
  });

  DiagnosticsRepositoryImpl build() => DiagnosticsRepositoryImpl(
    runSpeedTest,
    dns,
    connectedSignal,
    scanStore,
    contextResolver,
    pingNode,
    networkInfo,
    speedHistory,
    scanWifi,
  );

  group('progress', () {
    test(
      'advances within the download phase instead of pinning to one value',
      () async {
        // Three readings from the same phase, a third of the budget apart —
        // the shape the real speed test emits every 200 ms for ten seconds.
        when(() => runSpeedTest()).thenAnswer(
          (_) => Stream.fromIterable(const [
            SpeedTestProgress(
              phase: SpeedTestPhase.download,
              downloadMbps: 10,
              phaseProgress: 0.1,
            ),
            SpeedTestProgress(
              phase: SpeedTestPhase.download,
              downloadMbps: 40,
              phaseProgress: 0.5,
            ),
            SpeedTestProgress(
              phase: SpeedTestPhase.download,
              downloadMbps: 45,
              phaseProgress: 1.0,
            ),
          ]),
        );

        final events = await build().collectInputs().toList();
        final download =
            events
                .where((e) => e.speedSample?.phase == SpeedTestPhase.download)
                .map((e) => e.progress)
                .toList();

        expect(download, hasLength(3));
        expect(download[0], lessThan(download[1]));
        expect(download[1], lessThan(download[2]));
      },
    );

    test('never moves backwards across phases', () async {
      when(() => runSpeedTest()).thenAnswer(
        (_) => Stream.fromIterable(const [
          SpeedTestProgress(phase: SpeedTestPhase.latency),
          SpeedTestProgress(phase: SpeedTestPhase.download, phaseProgress: 1.0),
          SpeedTestProgress(phase: SpeedTestPhase.upload),
          SpeedTestProgress(phase: SpeedTestPhase.upload, phaseProgress: 1.0),
          SpeedTestProgress(phase: SpeedTestPhase.done, phaseProgress: 1.0),
        ]),
      );

      final progresses = (await build().collectInputs().toList()).map(
        (e) => e.progress,
      );

      var previous = -1.0;
      for (final p in progresses) {
        expect(p, greaterThanOrEqualTo(previous));
        previous = p;
      }
      expect(previous, 1.0);
    });

    test('carries the live speed sample on speed-step events', () async {
      when(() => runSpeedTest()).thenAnswer(
        (_) => Stream.fromIterable(const [
          SpeedTestProgress(
            phase: SpeedTestPhase.download,
            downloadMbps: 42.8,
            loadedLatencyMs: 68,
            phaseProgress: 0.4,
          ),
        ]),
      );

      final events = await build().collectInputs().toList();
      final sample =
          events.firstWhere((e) => e.speedSample != null).speedSample!;

      expect(sample.downloadMbps, 42.8);
      expect(sample.loadedLatencyMs, 68);
    });
  });

  group('scan freshness', () {
    ScanSnapshot snapshotAt(DateTime at, {int channel = 11}) =>
        buildScanSnapshot(
          timestamp: at,
          networks: [
            // Default fixture BSSID — the AP the setUp signal reports as
            // connected.
            buildWifiNetwork(channel: channel),
            buildWifiNetwork(bssid: '11:22:33:44:55:66', channel: channel),
            buildWifiNetwork(bssid: '22:33:44:55:66:77', channel: channel),
            buildWifiNetwork(bssid: '33:44:55:66:77:88', channel: 1),
          ],
        );

    test('runs its own scan and reports the result as current', () async {
      final fresh = snapshotAt(DateTime.now());
      when(() => scanStore.latest).thenReturn(null);
      when(() => scanWifi()).thenAnswer((_) async => Right(fresh));

      final events = await build().collectInputs().toList();
      final findings = events.last.findings;

      expect(findings.rssi, -58, reason: 'live RSSI wins over the scan sample');
      expect(findings.channel, 11);
      expect(
        findings.neighbourCount,
        2,
        reason: 'co-channel neighbours exclude the connected AP itself',
      );
      expect(findings.scanAgeSeconds, 0);
      expect(findings.channelDataAvailable, isTrue);
      verify(() => scanStore.add(any())).called(1);
    });

    test('reuses a scan taken moments ago instead of re-scanning', () async {
      when(() => scanStore.latest).thenReturn(snapshotAt(DateTime.now()));

      final events = await build().collectInputs().toList();

      expect(events.last.findings.channel, 11);
      verifyNever(() => scanWifi());
    });

    test('falls back to the stale sample and reports how old it is', () async {
      // Older than the freshness window, and the refresh is refused — the
      // path that used to present days-old data as a current reading.
      when(() => scanStore.latest).thenReturn(
        snapshotAt(DateTime.now().subtract(const Duration(hours: 30))),
      );

      final events = await build().collectInputs().toList();
      final findings = events.last.findings;

      expect(findings.channel, 11);
      expect(findings.channelDataAvailable, isTrue);
      expect(findings.scanAgeSeconds, greaterThan(3600));
    });

    test(
      'marks channel data unavailable when nothing could be scanned',
      () async {
        when(() => scanStore.latest).thenReturn(null);

        final events = await build().collectInputs().toList();

        expect(events.last.findings.channelDataAvailable, isFalse);
        expect(events.last.findings.channel, isNull);
        expect(events.last.findings.scanAgeSeconds, isNull);
      },
    );

    test('a throwing scan does not fail the diagnosis', () async {
      when(() => scanWifi()).thenThrow(StateError('platform channel died'));

      final events = await build().collectInputs().toList();

      expect(events.last.step, DiagnosticsStep.finalize);
    });
  });

  group('findings', () {
    test('reports the winning resolver once the benchmark lands', () async {
      when(() => dns.runBenchmarkWithDnssec()).thenAnswer(
        (_) async => DnsBenchmarkResultGroup(
          dnssecSupported: true,
          benchmarks: const [
            DnsBenchmarkResult(
              name: 'Cloudflare',
              primaryIp: '1.1.1.1',
              latencyMs: 14,
              features: [],
            ),
            DnsBenchmarkResult(
              name: 'Google',
              primaryIp: '8.8.8.8',
              latencyMs: 22,
              features: [],
            ),
          ],
        ),
      );

      final events = await build().collectInputs().toList();

      expect(events.last.findings.dnsName, 'Cloudflare');
      expect(events.last.findings.dnsLatencyMs, 14);
    });
  });

  group('speed test persistence', () {
    test('saves the completed measurement with every field', () async {
      when(() => runSpeedTest()).thenAnswer(
        (_) => Stream.fromIterable(const [
          SpeedTestProgress(
            phase: SpeedTestPhase.done,
            latencyMs: 18,
            jitterMs: 3,
            downloadMbps: 200,
            uploadMbps: 40,
            packetLoss: 1.5,
            loadedLatencyMs: 95,
          ),
        ]),
      );

      await build().collectInputs().toList();

      final saved =
          verify(() => speedHistory.save(captureAny())).captured.single
              as SpeedTestResult;
      expect(saved.downloadMbps, 200);
      expect(saved.uploadMbps, 40);
      expect(saved.latencyMs, 18);
      expect(saved.jitterMs, 3);
      expect(saved.packetLoss, 1.5);
      expect(
        saved.loadedLatencyMs,
        95,
        reason: 'bufferbloat is derived from this downstream',
      );
    });

    test('does not save when the speed test never completed', () async {
      when(() => runSpeedTest()).thenAnswer(
        (_) => Stream.fromIterable(const [
          SpeedTestProgress(phase: SpeedTestPhase.download, downloadMbps: 10),
        ]),
      );

      await build().collectInputs().toList();

      verifyNever(() => speedHistory.save(any()));
    });

    test('a storage failure does not fail the diagnosis', () async {
      when(() => runSpeedTest()).thenAnswer(
        (_) => Stream.fromIterable(const [
          SpeedTestProgress(phase: SpeedTestPhase.done, downloadMbps: 50),
        ]),
      );
      when(() => speedHistory.save(any())).thenThrow(StateError('disk full'));

      final events = await build().collectInputs().toList();

      expect(events.last.step, DiagnosticsStep.finalize);
      expect(events.last.partialInputs!.speedTest!.downloadMbps, 50);
    });
  });
}
