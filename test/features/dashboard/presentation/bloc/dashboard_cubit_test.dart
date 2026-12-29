import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/features/diagnostics/domain/services/latest_check.dart';
import 'package:torcav/core/settings/app_settings.dart';
import 'package:torcav/core/settings/app_settings_store.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:torcav/core/errors/failures.dart';
import 'package:torcav/core/network/connectivity_watcher.dart';
import 'package:torcav/features/cellular/data/services/connection_snapshot_service.dart';
import 'package:torcav/features/cellular/domain/entities/cellular_status.dart';
import 'package:torcav/features/monitoring/data/datasources/background_watch_log.dart';
import 'package:torcav/features/monitoring/domain/entities/background_finding.dart';
import 'package:torcav/features/monitoring/domain/services/background_findings_importer.dart';
import 'package:torcav/features/performance/domain/services/scheduled_probe_importer.dart';
import 'package:torcav/features/wifi_scan/domain/services/live_scan_service.dart';
import 'package:torcav/features/dashboard/data/datasources/score_history_local_data_source.dart';
import 'package:torcav/features/dashboard/presentation/bloc/dashboard_cubit.dart';
import 'package:torcav/features/dashboard/presentation/bloc/dashboard_state.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_inputs.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_result.dart';
import 'package:torcav/features/diagnostics/domain/entities/root_cause_category.dart';
import 'package:torcav/features/diagnostics/domain/usecases/diagnose_usecase.dart';
import 'package:torcav/features/diagnostics/domain/usecases/get_network_health_score_usecase.dart';
import 'package:torcav/core/network/connected_signal.dart';
import 'package:torcav/features/heatmap/domain/services/connected_signal_service.dart';
import 'package:torcav/features/performance/domain/repositories/speed_test_history_repository.dart';
import 'package:torcav/features/security/domain/entities/trusted_network_profile.dart';
import 'package:torcav/core/network/network_context_type.dart';
import 'package:torcav/features/security/domain/entities/security_event.dart';
import 'package:torcav/features/security/domain/repositories/security_repository.dart';
import 'package:torcav/features/security/domain/services/network_context_resolver.dart';
import 'package:torcav/features/security/domain/usecases/security_analyzer.dart';
import 'package:torcav/features/wifi_scan/domain/entities/channel_rating.dart';
import 'package:torcav/features/wifi_scan/domain/entities/scan_snapshot.dart';
import 'package:torcav/features/wifi_scan/domain/entities/wifi_network.dart';
import 'package:torcav/features/wifi_scan/domain/services/channel_rating_engine.dart';
import 'package:torcav/features/wifi_scan/domain/services/scan_session_store.dart';

import '../../../../helpers/fixtures.dart';

class _MockNetworkInfo extends Mock implements NetworkInfo {}

class _MockScanSessionStore extends Mock implements ScanSessionStore {}

class _MockSecurityAnalyzer extends Mock implements SecurityAnalyzer {}

class _MockNetworkContextResolver extends Mock
    implements NetworkContextResolver {}

class _MockScoreHistory extends Mock implements ScoreHistoryLocalDataSource {}

class _MockChannelRatingEngine extends Mock implements ChannelRatingEngine {}

class _MockConnectedSignalService extends Mock
    implements ConnectedSignalService {}

class _MockSecurityRepository extends Mock implements SecurityRepository {}

class _MockSpeedTestHistoryRepository extends Mock
    implements SpeedTestHistoryRepository {}

class _MockDiagnoseUseCase extends Mock implements DiagnoseUseCase {}

class _MockHealthScoreUseCase extends Mock
    implements GetNetworkHealthScoreUseCase {}

class _MockLiveScan extends Mock implements LiveScanService {}

class _MockConnectivity extends Mock implements ConnectivityWatcher {}

class _MockLinks extends Mock implements ConnectionSnapshotService {}

class _MockProbeImporter extends Mock implements ScheduledProbeImporter {}

class _MockFindingsImporter extends Mock
    implements BackgroundFindingsImporter {}

class _MockWatchLog extends Mock implements BackgroundWatchLog {}

class _MockSettingsStore extends Mock implements AppSettingsStore {}

void main() {
  late _MockNetworkInfo networkInfo;
  late _MockScanSessionStore scanStore;
  late _MockSecurityAnalyzer securityAnalyzer;
  late _MockNetworkContextResolver contextResolver;
  late _MockScoreHistory scoreStore;
  late _MockChannelRatingEngine ratingEngine;
  late _MockConnectedSignalService signalService;
  late _MockSecurityRepository securityRepository;
  late _MockSpeedTestHistoryRepository speedRepository;
  late _MockDiagnoseUseCase diagnoseUseCase;
  late _MockHealthScoreUseCase healthScoreUseCase;
  late StreamController<ScanSnapshot> snapshotsController;
  late _MockLiveScan liveScan;
  late _MockConnectivity connectivity;
  late _MockLinks links;
  late _MockProbeImporter probeImporter;
  late _MockFindingsImporter findingsImporter;
  late _MockWatchLog watchLog;
  late _MockSettingsStore settingsStore;
  late StreamController<LinkState> linkController;
  late LatestCheck latestCheck;

  setUpAll(() {
    registerFallbackValue(DateTime(2026));
    registerFallbackValue(buildWifiNetwork());
    registerFallbackValue(<WifiNetwork>[]);
    registerFallbackValue(NetworkContextType.unknown);
    registerFallbackValue(
      const DiagnosisInputs(
        connectedNetwork: null,
        visibleNetworks: [],
        speedTest: null,
        gatewayPingMs: null,
        dnsBenchmark: null,
        context: NetworkContextType.unknown,
      ),
    );
    registerFallbackValue(buildSecurityAssessment());
    registerFallbackValue(
      DiagnosisResult(
        timestamp: DateTime(2026, 5, 25),
        primaryCause: RootCauseCategory.healthy,
        allEvidence: const [],
        inputs: const DiagnosisInputs(
          connectedNetwork: null,
          visibleNetworks: [],
          speedTest: null,
          gatewayPingMs: null,
          dnsBenchmark: null,
          context: NetworkContextType.unknown,
        ),
      ),
    );
  });

  setUp(() {
    latestCheck = LatestCheck();
    settingsStore = _MockSettingsStore();
    when(() => settingsStore.value).thenReturn(const AppSettings());
    when(
      () => settingsStore.changes,
    ).thenAnswer((_) => const Stream<AppSettings>.empty());
    networkInfo = _MockNetworkInfo();
    scanStore = _MockScanSessionStore();
    securityAnalyzer = _MockSecurityAnalyzer();
    contextResolver = _MockNetworkContextResolver();
    scoreStore = _MockScoreHistory();
    ratingEngine = _MockChannelRatingEngine();
    signalService = _MockConnectedSignalService();
    securityRepository = _MockSecurityRepository();
    speedRepository = _MockSpeedTestHistoryRepository();
    diagnoseUseCase = _MockDiagnoseUseCase();
    healthScoreUseCase = _MockHealthScoreUseCase();
    snapshotsController = StreamController<ScanSnapshot>.broadcast();
    liveScan = _MockLiveScan();
    connectivity = _MockConnectivity();
    links = _MockLinks();
    probeImporter = _MockProbeImporter();
    findingsImporter = _MockFindingsImporter();
    watchLog = _MockWatchLog();
    linkController = StreamController<LinkState>.broadcast();

    when(
      () => liveScan.refresh(force: any(named: 'force')),
    ).thenAnswer((_) async => LiveScanOutcome.skipped);
    when(() => connectivity.changes).thenAnswer((_) => linkController.stream);
    // Unknown link by default: the address heuristic decides, as before.
    when(() => connectivity.current()).thenAnswer((_) async => null);
    when(
      () => links.cellular(),
    ).thenAnswer((_) async => CellularStatus.unavailable);
    when(() => probeImporter.imported).thenAnswer((_) => const Stream.empty());
    when(
      () => findingsImporter.imported,
    ).thenAnswer((_) => const Stream.empty());
    when(() => watchLog.since(any())).thenReturn(const []);

    // ---- Default stubs (each test overrides only what matters) ---------
    when(() => networkInfo.getWifiName()).thenAnswer((_) async => '"Lab AP"');
    when(() => networkInfo.getWifiIP()).thenAnswer((_) async => '192.168.1.10');
    when(
      () => networkInfo.getWifiGatewayIP(),
    ).thenAnswer((_) async => '192.168.1.1');
    when(() => networkInfo.getWifiBSSID()).thenAnswer((_) async => null);

    when(
      () => scanStore.snapshots,
    ).thenAnswer((_) => snapshotsController.stream);
    when(() => scanStore.latest).thenReturn(null);
    when(() => scanStore.all).thenReturn(const []);

    when(
      () => speedRepository.getRecent(limit: any(named: 'limit')),
    ).thenAnswer((_) async => const []);

    when(() => scoreStore.saveScore(any())).thenAnswer((_) async {});
    when(
      () => scoreStore.getRecentScores(limit: any(named: 'limit')),
    ).thenAnswer((_) async => const []);

    when(
      () => ratingEngine.calculateRatings(any()),
    ).thenReturn(const <ChannelRating>[]);

    when(() => signalService.getLinkSignal()).thenAnswer((_) async => null);

    when(() => securityRepository.getTrustedNetworkProfiles()).thenAnswer(
      (_) async => const Right<Failure, List<TrustedNetworkProfile>>([]),
    );

    when(
      () => securityRepository.getSecurityEvents(),
    ).thenAnswer((_) async => const Right<Failure, List<SecurityEvent>>([]));

    when(
      () => contextResolver.resolve(any()),
    ).thenAnswer((_) async => NetworkContextType.unknown);

    when(
      () => securityAnalyzer.assess(
        any(),
        localBaseline: any(named: 'localBaseline'),
        context: any(named: 'context'),
      ),
    ).thenReturn(buildSecurityAssessment());

    when(
      () => healthScoreUseCase(
        securityAssessment: any(named: 'securityAssessment'),
        diagnosisResult: any(named: 'diagnosisResult'),
      ),
    ).thenReturn(buildNetworkHealthScore());

    when(() => diagnoseUseCase(any())).thenReturn(
      DiagnosisResult(
        timestamp: DateTime(2026, 5, 25),
        primaryCause: RootCauseCategory.healthy,
        allEvidence: const [],
        inputs: const DiagnosisInputs(
          connectedNetwork: null,
          visibleNetworks: [],
          speedTest: null,
          gatewayPingMs: null,
          dnsBenchmark: null,
          context: NetworkContextType.unknown,
        ),
      ),
    );
  });

  tearDown(() async {
    await snapshotsController.close();
    await linkController.close();
  });

  DashboardCubit buildCubit() => DashboardCubit(
    networkInfo,
    scanStore,
    securityAnalyzer,
    contextResolver,
    scoreStore,
    ratingEngine,
    signalService,
    securityRepository,
    speedRepository,
    diagnoseUseCase,
    healthScoreUseCase,
    liveScan,
    connectivity,
    links,
    probeImporter,
    findingsImporter,
    watchLog,
    settingsStore,
    latestCheck,
  );

  group('DashboardCubit.load() — empty network state', () {
    blocTest<DashboardCubit, DashboardState>(
      'emits Loading then Success with zeroed metrics when no snapshot',
      build: buildCubit,
      act: (cubit) => cubit.load(),
      verify: (cubit) {
        final state = cubit.state as DashboardSuccess;
        expect(state.networkCount, 0);
        // Nothing was assessed, so there is no score to show.
        expect(state.securityScore, isNull);
        expect(state.bestChannel, isNull);
        expect(state.connectedBssid, isNull);
        expect(state.connectedAssessment, isNull);
        expect(state.scoreHistory, isEmpty);
      },
    );

    test('does not call saveScore when there are no networks', () async {
      final cubit = buildCubit();
      await cubit.load();
      verifyNever(() => scoreStore.saveScore(any()));
      await cubit.close();
    });
  });

  group('DashboardCubit.load() — populated networks', () {
    final connected = buildWifiNetwork();
    final neighbor = buildWifiNetwork(
      ssid: 'NeighborWiFi',
      bssid: '11:22:33:44:55:66',
      channel: 11,
      frequency: 2462,
    );
    final snapshot = buildScanSnapshot(networks: [connected, neighbor]);

    blocTest<DashboardCubit, DashboardState>(
      'scores the connected network, not the neighbours',
      build: buildCubit,
      setUp: () {
        when(() => scanStore.latest).thenReturn(snapshot);
        when(() => scanStore.all).thenReturn([snapshot]);
        when(
          () => securityAnalyzer.assess(
            any(),
            localBaseline: any(named: 'localBaseline'),
            context: any(named: 'context'),
          ),
        ).thenAnswer((invocation) {
          final net = invocation.positionalArguments.first as WifiNetwork;
          return buildSecurityAssessment(score: net.ssid == 'Lab AP' ? 70 : 10);
        });
      },
      act: (cubit) => cubit.load(),
      verify: (cubit) {
        final state = cubit.state as DashboardSuccess;
        expect(state.networkCount, 2);
        expect(state.securityScore, 70);
        expect(state.connectedAssessment, isNotNull);
        expect(state.connectedBssid, 'AA:BB:CC:DD:EE:FF');
        expect(state.currentChannel, 6);
      },
    );

    blocTest<DashboardCubit, DashboardState>(
      'recommends bestChannel only when rating > 7.0 and differs from current',
      build: buildCubit,
      setUp: () {
        when(() => scanStore.latest).thenReturn(snapshot);
        when(() => scanStore.all).thenReturn([snapshot]);
        when(() => ratingEngine.calculateRatings(any())).thenReturn([
          buildChannelRating(rating: 4.0),
          buildChannelRating(channel: 1, frequency: 2412),
        ]);
      },
      act: (cubit) => cubit.load(),
      verify: (cubit) {
        final state = cubit.state as DashboardSuccess;
        expect(state.bestChannel?.channel, 1);
      },
    );

    blocTest<DashboardCubit, DashboardState>(
      'bestChannel is null when top-rated channel ≤ 7.0',
      build: buildCubit,
      setUp: () {
        when(() => scanStore.latest).thenReturn(snapshot);
        when(() => scanStore.all).thenReturn([snapshot]);
        when(() => ratingEngine.calculateRatings(any())).thenReturn([
          buildChannelRating(channel: 1, rating: 6.0),
          buildChannelRating(rating: 5.0),
        ]);
      },
      act: (cubit) => cubit.load(),
      verify: (cubit) {
        final state = cubit.state as DashboardSuccess;
        expect(state.bestChannel, isNull);
      },
    );

    blocTest<DashboardCubit, DashboardState>(
      'bestChannel is null when top-rated channel is the current channel',
      build: buildCubit,
      setUp: () {
        when(() => scanStore.latest).thenReturn(snapshot);
        when(() => scanStore.all).thenReturn([snapshot]);
        when(
          () => ratingEngine.calculateRatings(any()),
        ).thenReturn([buildChannelRating(rating: 9.5)]);
      },
      act: (cubit) => cubit.load(),
      verify: (cubit) {
        final state = cubit.state as DashboardSuccess;
        expect(state.bestChannel, isNull);
      },
    );

    test('saves computed score when networks present', () async {
      when(() => scanStore.latest).thenReturn(snapshot);
      when(() => scanStore.all).thenReturn([snapshot]);
      when(
        () => securityAnalyzer.assess(
          any(),
          localBaseline: any(named: 'localBaseline'),
          context: any(named: 'context'),
        ),
      ).thenReturn(buildSecurityAssessment(score: 65));

      final cubit = buildCubit();
      await cubit.load();

      verify(() => scoreStore.saveScore(65)).called(1);
      await cubit.close();
    });
  });

  group('DashboardCubit.load() — snapshot diff', () {
    final prev = buildScanSnapshot(
      networks: [buildWifiNetwork(bssid: 'AA:AA:AA:AA:AA:AA')],
    );
    final latest = buildScanSnapshot(
      networks: [
        buildWifiNetwork(bssid: 'AA:AA:AA:AA:AA:AA'),
        buildWifiNetwork(bssid: 'BB:BB:BB:BB:BB:BB'),
        buildWifiNetwork(bssid: 'CC:CC:CC:CC:CC:CC'),
      ],
    );

    blocTest<DashboardCubit, DashboardState>(
      'newNetworkCount equals BSSIDs new since previous snapshot',
      build: buildCubit,
      setUp: () {
        when(() => scanStore.latest).thenReturn(latest);
        when(() => scanStore.all).thenReturn([prev, latest]);
      },
      act: (cubit) => cubit.load(),
      verify: (cubit) {
        final state = cubit.state as DashboardSuccess;
        expect(state.newNetworkCount, 2);
      },
    );
  });

  group('DashboardCubit.load() — signal & rssi history', () {
    final snapshot = buildScanSnapshot(networks: [buildWifiNetwork()]);

    test(
      'rssiHistory accumulates across loads and caps at 20 samples',
      () async {
        when(() => scanStore.latest).thenReturn(snapshot);
        when(() => scanStore.all).thenReturn([snapshot]);

        var rssi = -40;
        when(
          () => signalService.getLinkSignal(),
        ).thenAnswer((_) async => buildConnectedSignal(rssi: rssi));

        final cubit = buildCubit();
        for (var i = 0; i < 25; i++) {
          rssi = -40 - i;
          when(
            () => signalService.getLinkSignal(),
          ).thenAnswer((_) async => buildConnectedSignal(rssi: rssi));
          await cubit.load();
        }

        final state = cubit.state as DashboardSuccess;
        expect(state.rssiHistory.length, 20);
        expect(state.rssiHistory.last, rssi);
        await cubit.close();
      },
    );

    blocTest<DashboardCubit, DashboardState>(
      'signal service errors are swallowed — signalQualityPct stays null',
      build: buildCubit,
      setUp: () {
        when(() => scanStore.latest).thenReturn(snapshot);
        when(() => scanStore.all).thenReturn([snapshot]);
        when(() => signalService.getLinkSignal()).thenAnswer(
          (_) => Future<ConnectedSignal?>.error(StateError('platform down')),
        );
      },
      act: (cubit) => cubit.load(),
      verify: (cubit) {
        final state = cubit.state as DashboardSuccess;
        expect(state.signalQualityPct, isNull);
      },
    );
  });

  group('DashboardCubit.load() — security events', () {
    blocTest<DashboardCubit, DashboardState>(
      'threatCount equals unread events; recentEvents capped at 20',
      build: buildCubit,
      setUp: () {
        final events = <SecurityEvent>[
          for (var i = 0; i < 25; i++)
            buildSecurityEvent(id: i, isRead: i.isEven),
        ];
        when(
          () => securityRepository.getSecurityEvents(),
        ).thenAnswer((_) async => Right<Failure, List<SecurityEvent>>(events));
      },
      act: (cubit) => cubit.load(),
      verify: (cubit) {
        final state = cubit.state as DashboardSuccess;
        expect(state.threatCount, 12); // ids 1,3,5,...,23 are unread
        expect(state.recentEvents.length, 20);
      },
    );

    blocTest<DashboardCubit, DashboardState>(
      'Left from repository yields empty events without crash',
      build: buildCubit,
      setUp: () {
        when(() => securityRepository.getSecurityEvents()).thenAnswer(
          (_) async =>
              const Left<Failure, List<SecurityEvent>>(ServerFailure('boom')),
        );
      },
      act: (cubit) => cubit.load(),
      verify: (cubit) {
        final state = cubit.state as DashboardSuccess;
        expect(state.threatCount, 0);
        expect(state.recentEvents, isEmpty);
      },
    );
  });

  group('DashboardCubit.load() — speed & health score', () {
    final snapshot = buildScanSnapshot(networks: [buildWifiNetwork()]);

    blocTest<DashboardCubit, DashboardState>(
      'lastSpeedTest null and healthScore present when assessment exists',
      build: buildCubit,
      setUp: () {
        when(() => scanStore.latest).thenReturn(snapshot);
        when(() => scanStore.all).thenReturn([snapshot]);
        when(
          () => speedRepository.getRecent(limit: any(named: 'limit')),
        ).thenAnswer((_) async => const []);
      },
      act: (cubit) => cubit.load(),
      verify: (cubit) {
        final state = cubit.state as DashboardSuccess;
        expect(state.lastSpeedTest, isNull);
        expect(state.networkHealthScore, isNotNull);
      },
    );

    blocTest<DashboardCubit, DashboardState>(
      'networkHealthScore null when no networks (no assessment)',
      build: buildCubit,
      act: (cubit) => cubit.load(),
      verify: (cubit) {
        final state = cubit.state as DashboardSuccess;
        expect(state.networkHealthScore, isNull);
      },
    );
  });

  group('DashboardCubit.load() — failure path', () {
    blocTest<DashboardCubit, DashboardState>(
      'emits DashboardFailure when NetworkInfo throws',
      build: buildCubit,
      setUp: () {
        when(
          () => networkInfo.getWifiName(),
        ).thenAnswer((_) async => throw StateError('permission denied'));
      },
      act: (cubit) => cubit.load(),
      verify: (cubit) {
        expect(cubit.state, isA<DashboardFailure>());
        final failure = (cubit.state as DashboardFailure).failure;
        expect(failure, isA<ServerFailure>());
      },
    );
  });

  group('DashboardCubit — stream-driven reload & ssid hygiene', () {
    test('snapshot emission triggers another load()', () async {
      final snapshot = buildScanSnapshot(networks: [buildWifiNetwork()]);
      when(() => scanStore.latest).thenReturn(snapshot);
      when(() => scanStore.all).thenReturn([snapshot]);

      final cubit = buildCubit();
      // First load (triggered by listener) needs a tick; trigger explicitly.
      await cubit.load();
      expect(cubit.state, isA<DashboardSuccess>());

      snapshotsController.add(snapshot);
      // Allow the listener to schedule load() and await its completion.
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(const Duration(milliseconds: 10));

      verify(() => networkInfo.getWifiName()).called(greaterThanOrEqualTo(2));
      await cubit.close();
    });

    blocTest<DashboardCubit, DashboardState>(
      'strips surrounding double quotes from SSID',
      build: buildCubit,
      setUp: () {
        when(
          () => networkInfo.getWifiName(),
        ).thenAnswer((_) async => '"Quoted SSID"');
      },
      act: (cubit) => cubit.load(),
      verify: (cubit) {
        final state = cubit.state as DashboardSuccess;
        expect(state.ssid, 'Quoted SSID');
      },
    );
  });

  group('DashboardCubit — live while visible', () {
    final snapshot = buildScanSnapshot(networks: [buildWifiNetwork()]);

    setUp(() {
      when(() => scanStore.latest).thenReturn(snapshot);
      when(() => scanStore.all).thenReturn([snapshot]);
    });

    test('becoming visible asks for a scan; hiding stops the loops', () async {
      final cubit = buildCubit();
      cubit.setActive(true);
      await Future<void>.delayed(const Duration(milliseconds: 20));
      verify(() => liveScan.refresh()).called(1);
      expect(linkController.hasListener, isTrue);

      cubit.setActive(false);
      expect(linkController.hasListener, isFalse);
      expect(cubit.isActive, isFalse);
      await cubit.close();
    });

    test('a signal poll moves only the signal, newest reading wins', () async {
      when(
        () => signalService.getLinkSignal(),
      ).thenAnswer((_) async => buildConnectedSignal(rssi: -50));
      final cubit = buildCubit();
      await cubit.load();
      final loadsBefore = verify(() => networkInfo.getWifiName()).callCount;

      when(
        () => signalService.getLinkSignal(),
      ).thenAnswer((_) async => buildConnectedSignal());
      await cubit.pollSignal();

      final state = cubit.state as DashboardSuccess;
      expect(state.connectedRssi, -55);
      expect(state.rssiHistory.last, -55);
      expect(state.signalAt, isNotNull);
      // Same band (strong): no full reload.
      verifyNever(() => networkInfo.getWifiName());
      expect(loadsBefore, 1);
      await cubit.close();
    });

    test('a signal crossing into another band re-runs the verdict', () async {
      when(
        () => signalService.getLinkSignal(),
      ).thenAnswer((_) async => buildConnectedSignal(rssi: -50));
      final cubit = buildCubit();
      await cubit.load();
      clearInteractions(networkInfo);

      when(
        () => signalService.getLinkSignal(),
      ).thenAnswer((_) async => buildConnectedSignal(rssi: -80));
      await cubit.pollSignal();
      await Future<void>.delayed(const Duration(milliseconds: 20));

      verify(() => networkInfo.getWifiName()).called(1);
      final state = cubit.state as DashboardSuccess;
      expect(state.connectedRssi, -80);
      await cubit.close();
    });

    test('the diagnosis judges the live signal, not the scan\'s', () async {
      when(
        () => signalService.getLinkSignal(),
      ).thenAnswer((_) async => buildConnectedSignal(rssi: -82));
      final cubit = buildCubit();
      await cubit.load();

      final inputs =
          verify(() => diagnoseUseCase(captureAny())).captured.last
              as DiagnosisInputs;
      expect(inputs.connectedNetwork?.signalStrength, -82);
      await cubit.close();
    });

    test('a network change forces a fresh scan after it settles', () async {
      final cubit = buildCubit();
      cubit.setActive(true);
      linkController.add(
        const LinkState(transport: LinkTransport.wifi, validated: true),
      );
      await Future<void>.delayed(Duration.zero);
      linkController.add(
        const LinkState(transport: LinkTransport.cellular, validated: true),
      );
      await Future<void>.delayed(
        DashboardCubit.linkSettleDelay + const Duration(milliseconds: 100),
      );
      verify(() => liveScan.refresh(force: true)).called(1);
      await cubit.close();
    });

    test('Wi-Fi without internet is named only once it lasts', () async {
      final usual = DashboardCubit.unreachableAfter;
      DashboardCubit.unreachableAfter = const Duration(milliseconds: 60);
      addTearDown(() => DashboardCubit.unreachableAfter = usual);
      when(() => connectivity.current()).thenAnswer(
        (_) async =>
            const LinkState(transport: LinkTransport.wifi, validated: false),
      );
      List<bool> unreachable() =>
          verify(() => diagnoseUseCase(captureAny())).captured
              .cast<DiagnosisInputs>()
              .map((i) => i.internetUnreachable)
              .toList();

      final cubit = buildCubit();
      cubit.setActive(true);
      await cubit.load();
      expect(unreachable(), everyElement(isFalse), reason: 'just joined');

      // Nobody touches the screen; it finds out by itself.
      await Future<void>.delayed(const Duration(milliseconds: 150));
      expect(unreachable().last, isTrue);
      await cubit.close();
    });

    test('recheck scans even inside the automatic interval', () async {
      final cubit = buildCubit();
      await cubit.recheck();
      verify(() => liveScan.refresh(force: true)).called(1);
      expect(cubit.state, isA<DashboardSuccess>());
      await cubit.close();
    });

    test('a burst of triggers costs at most two loads', () async {
      final cubit = buildCubit();
      await Future.wait([cubit.load(), cubit.load(), cubit.load()]);
      await Future<void>.delayed(const Duration(milliseconds: 20));
      verify(() => networkInfo.getWifiName()).called(2);
      await cubit.close();
    });

    test('the score history gets one entry per scan, not per reload', () async {
      final cubit = buildCubit();
      await cubit.load();
      await cubit.load();
      verify(() => scoreStore.saveScore(any())).called(1);
      await cubit.close();
    });

    test('the scan time is reported so old data never looks live', () async {
      final cubit = buildCubit();
      await cubit.load();
      final state = cubit.state as DashboardSuccess;
      expect(state.scannedAt, snapshot.timestamp);
      expect(state.dataAsOf, snapshot.timestamp);
      await cubit.close();
    });
  });

  group('DashboardCubit — off Wi-Fi and background findings', () {
    test('on mobile data the mobile link is read', () async {
      when(() => networkInfo.getWifiName()).thenAnswer((_) async => null);
      when(() => networkInfo.getWifiIP()).thenAnswer((_) async => null);
      when(() => networkInfo.getWifiGatewayIP()).thenAnswer((_) async => null);
      when(() => links.cellular()).thenAnswer(
        (_) async => const CellularStatus(
          operatorName: 'Turkcell',
          generation: '4G',
          level: 3,
          mobileDataActive: true,
        ),
      );

      final cubit = buildCubit();
      await cubit.load();

      final state = cubit.state as DashboardSuccess;
      expect(state.isConnected, isFalse);
      expect(state.onMobileData, isTrue);
      expect(state.mobile?.operatorName, 'Turkcell');
      await cubit.close();
    });

    test('over mobile data an operator IP does not pass for Wi-Fi', () async {
      // Android 12+: network_info_plus reports the active network's address
      // as the "Wi-Fi IP" — over mobile data, the operator's.
      when(() => networkInfo.getWifiName()).thenAnswer((_) async => null);
      when(() => networkInfo.getWifiIP()).thenAnswer((_) async => '100.64.3.7');
      when(() => networkInfo.getWifiGatewayIP()).thenAnswer((_) async => null);
      when(() => connectivity.current()).thenAnswer(
        (_) async =>
            const LinkState(transport: LinkTransport.cellular, validated: true),
      );
      when(
        () => links.cellular(),
      ).thenAnswer((_) async => const CellularStatus(mobileDataActive: true));

      final cubit = buildCubit();
      await cubit.load();

      final state = cubit.state as DashboardSuccess;
      expect(state.isConnected, isFalse);
      expect(state.onMobileData, isTrue);
      await cubit.close();
    });

    test('on Wi-Fi the mobile link is not read', () async {
      final cubit = buildCubit();
      await cubit.load();
      verifyNever(() => links.cellular());
      await cubit.close();
    });

    test('the last day of background findings reaches the state', () async {
      final finding = BackgroundFinding(
        kind: BackgroundFindingKind.internetDown,
        at: DateTime.now().subtract(const Duration(hours: 2)),
      );
      when(() => watchLog.since(any())).thenReturn([finding]);

      final cubit = buildCubit();
      await cubit.load();

      final state = cubit.state as DashboardSuccess;
      expect(state.backgroundFindings, [finding]);
      await cubit.close();
    });
  });
}
