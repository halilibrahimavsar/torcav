import 'package:torcav/features/diagnostics/domain/services/latest_check.dart';
import 'dart:async';
import 'dart:ui';

import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:torcav/core/l10n/locale_cubit.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/errors/failures.dart';
import 'package:torcav/features/monitoring/domain/repositories/topology_repository.dart';
import 'package:torcav/features/monitoring/domain/usecases/ping_node_usecase.dart';
import 'package:torcav/features/ping_stabilizer/data/datasources/ping_stabilizer_settings_store.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/dns_candidate.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/jitter_sample.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/stabilization_session.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/stabilizer_preflight.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/stabilizer_recommendation.dart';
import 'package:torcav/features/ping_stabilizer/domain/services/dns_verdict.dart';
import 'package:torcav/features/ping_stabilizer/domain/repositories/ping_stabilizer_repository.dart';
import 'package:torcav/features/ping_stabilizer/domain/usecases/apply_dns_usecase.dart';
import 'package:torcav/features/ping_stabilizer/domain/usecases/baseline_ping_usecase.dart';
import 'package:torcav/features/ping_stabilizer/domain/usecases/benchmark_dns_usecase.dart';
import 'package:torcav/features/ping_stabilizer/domain/usecases/observe_live_stats_usecase.dart';
import 'package:torcav/features/ping_stabilizer/domain/usecases/start_stabilization_usecase.dart';
import 'package:torcav/features/ping_stabilizer/domain/usecases/stop_stabilization_usecase.dart';
import 'package:torcav/features/ping_stabilizer/presentation/bloc/ping_stabilizer_cubit.dart';
import 'package:torcav/features/ping_stabilizer/presentation/bloc/ping_stabilizer_state.dart';

class _FakeRepo extends Fake implements PingStabilizerRepository {
  bool startSucceeds = true;
  final _samplesCtrl = StreamController<JitterSample>.broadcast();
  final _stoppedCtrl = StreamController<StabilizerStopReason>.broadcast();
  int startCount = 0;
  int stopCount = 0;
  int pushConfigCount = 0;
  double? lastPushedJitterThreshold;
  bool? lastPushedAutoSwitch;

  /// Simulates a tunnel left running by a previous isolate.
  bool tunnelRunning = false;

  StabilizerPreflight preflightResult = StabilizerPreflight.clear;
  bool diedQuietly = false;
  List<String> systemServers = const [];

  /// RTT the benchmark reports per IP; IPs not listed answer in 10 ms.
  Map<String, double?> rtts = const {};
  int benchmarkCount = 0;

  @override
  Future<StabilizerPreflight> preflight() async => preflightResult;

  @override
  Future<bool> consumeUnexpectedStop() async => diedQuietly;

  @override
  Future<List<String>> systemDnsServers() async => systemServers;

  @override
  Future<Either<Failure, bool>> isVpnPrepared() async => const Right(true);

  @override
  Future<bool> isTunnelRunning() async => tunnelRunning;

  @override
  Future<Either<Failure, bool>> requestVpnPermission() async =>
      const Right(true);

  @override
  Future<Either<Failure, StabilizationSession>> start() async {
    startCount++;
    if (!startSucceeds) {
      return const Left(ServerFailure('boom'));
    }
    return Right(
      StabilizationSession(id: 'sess-$startCount', startedAt: DateTime.now()),
    );
  }

  @override
  Future<Either<Failure, void>> stop() async {
    stopCount++;
    return const Right(null);
  }

  @override
  Stream<JitterSample> observeSamples() => _samplesCtrl.stream;

  @override
  Stream<StabilizerStopReason> observeTunnelStopped() => _stoppedCtrl.stream;

  @override
  Future<Either<Failure, List<DnsCandidate>>> benchmarkDns(
    List<DnsCandidate> candidates,
  ) async {
    benchmarkCount++;
    return Right([
      for (final c in candidates)
        DnsCandidate(
          ip: c.ip,
          label: c.label,
          lastRttMs: rtts.containsKey(c.ip) ? rtts[c.ip] : 10,
        ),
    ]);
  }

  @override
  Future<Either<Failure, void>> setActiveDns(DnsCandidate c) async =>
      const Right(null);

  @override
  Future<void> pushNativeConfig({
    required double jitterThresholdMs,
    required bool autoSwitchDns,
    required List<DnsCandidate> candidates,
    required Map<String, String> notificationStrings,
  }) async {
    pushConfigCount++;
    lastPushedJitterThreshold = jitterThresholdMs;
    lastPushedAutoSwitch = autoSwitchDns;
  }

  void emitStopped([StabilizerStopReason reason = StabilizerStopReason.user]) =>
      _stoppedCtrl.add(reason);

  Future<void> dispose() async {
    await _samplesCtrl.close();
    await _stoppedCtrl.close();
  }
}

class _FakeTopology extends Mock implements TopologyRepository {}

class _MockLocaleCubit extends Mock implements LocaleCubit {}

class _InMemorySettings extends Fake implements PingStabilizerSettingsStore {
  bool _autoDns = true;
  double _threshold = 30;
  bool _disclosure = false;

  @override
  bool get disclosureAccepted => _disclosure;
  @override
  Future<void> setDisclosureAccepted() async => _disclosure = true;

  @override
  bool get autoSwitchDns => _autoDns;
  @override
  Future<void> setAutoSwitchDns(bool v) async => _autoDns = v;

  @override
  double get jitterThresholdMs => _threshold;
  @override
  Future<void> setJitterThresholdMs(double v) async => _threshold = v;
}

PingStabilizerCubit _build(_FakeRepo repo, {_InMemorySettings? settings}) {
  final s = settings ?? _InMemorySettings();
  final topo = _FakeTopology();
  // BaselinePingUseCase delegates to PingNodeUseCase → TopologyRepository.
  // We don't care about the baseline value in cubit tests, but the chain
  // must construct without nulls.
  when(() => topo.pingNode(any())).thenAnswer((_) async => const Right(0));
  return PingStabilizerCubit(
    StartStabilizationUseCase(repo),
    StopStabilizationUseCase(repo),
    ObserveLiveStatsUseCase(repo),
    BenchmarkDnsUseCase(repo),
    ApplyDnsUseCase(repo),
    BaselinePingUseCase(PingNodeUseCase(topo)),
    repo,
    s,
    LatestCheck(),
  );
}

void main() {
  setUpAll(() {
    registerFallbackValue('1.1.1.1');
  });

  group('PingStabilizerCubit', () {
    test('initial state mirrors persisted settings', () async {
      final settings =
          _InMemorySettings()
            .._autoDns = false
            .._threshold = 55;
      final repo = _FakeRepo();
      final cubit = _build(repo, settings: settings);
      expect(cubit.state.autoSwitchDns, isFalse);
      expect(cubit.state.jitterThresholdMs, 55);
      await cubit.close();
      await repo.dispose();
    });

    test('startStabilizer transitions idle → starting → active', () async {
      final repo = _FakeRepo();
      final cubit = _build(repo);
      await cubit.bootstrap();
      await cubit.startStabilizer();

      expect(cubit.state.status, StabilizerStatus.active);
      expect(cubit.state.session, isNotNull);
      expect(repo.startCount, 1);

      await cubit.close();
      await repo.dispose();
    });

    test('startStabilizer arms the native alert engine with config', () async {
      final repo = _FakeRepo();
      final cubit = _build(repo);
      await cubit.bootstrap();
      await cubit.startStabilizer();
      await Future<void>.delayed(Duration.zero);

      expect(repo.pushConfigCount, 1);
      expect(repo.lastPushedJitterThreshold, cubit.state.jitterThresholdMs);

      await cubit.close();
      await repo.dispose();
    });

    test('setAutoSwitchDns re-pushes native config', () async {
      final repo = _FakeRepo();
      final cubit = _build(repo);
      cubit.setAutoSwitchDns(false);
      await Future<void>.delayed(Duration.zero);

      expect(repo.pushConfigCount, 1);
      expect(repo.lastPushedAutoSwitch, isFalse);

      await cubit.close();
      await repo.dispose();
    });

    test(
      'native stop event resets cubit to idle without calling repo.stop()',
      () async {
        final repo = _FakeRepo();
        final cubit = _build(repo);
        await cubit.bootstrap();
        await cubit.startStabilizer();
        expect(cubit.state.status, StabilizerStatus.active);

        repo.emitStopped();
        await Future<void>.delayed(const Duration(milliseconds: 10));

        expect(cubit.state.status, StabilizerStatus.idle);
        expect(cubit.state.session, isNull);
        expect(
          repo.stopCount,
          0,
          reason: 'native side already tore down — cubit must not double-stop',
        );

        await cubit.close();
        await repo.dispose();
      },
    );

    test('failure path surfaces error and lands in failure state', () async {
      final repo = _FakeRepo()..startSucceeds = false;
      final cubit = _build(repo);
      await cubit.bootstrap();
      await cubit.startStabilizer();

      expect(cubit.state.status, StabilizerStatus.failure);
      expect(cubit.state.errorMessage, isNotNull);

      await cubit.close();
      await repo.dispose();
    });

    test('setAutoSwitchDns persists', () async {
      final settings = _InMemorySettings();
      final repo = _FakeRepo();
      final cubit = _build(repo, settings: settings);
      cubit.setAutoSwitchDns(false);
      await Future<void>.delayed(Duration.zero);
      expect(settings.autoSwitchDns, isFalse);
      await cubit.close();
      await repo.dispose();
    });

    test('setJitterThreshold persists', () async {
      final settings = _InMemorySettings();
      final repo = _FakeRepo();
      final cubit = _build(repo, settings: settings);
      cubit.setJitterThreshold(80);
      await Future<void>.delayed(Duration.zero);
      expect(settings.jitterThresholdMs, 80);
      await cubit.close();
      await repo.dispose();
    });

    test('bootstrap needs no profile to start the stabilizer', () async {
      final repo = _FakeRepo();
      final cubit = _build(repo);
      await cubit.bootstrap();
      await cubit.startStabilizer();
      expect(repo.startCount, 1);
      expect(cubit.state.status, StabilizerStatus.active);
      await cubit.close();
      await repo.dispose();
    });

    test('bootstrap re-attaches to a tunnel that outlived the app', () async {
      // Samples feed the recommendation cards, which are worded in the
      // in-app language.
      final locale = _MockLocaleCubit();
      when(() => locale.state).thenReturn(const Locale('en'));
      GetIt.I.registerSingleton<LocaleCubit>(locale);
      addTearDown(() => GetIt.I.unregister<LocaleCubit>());

      final repo = _FakeRepo()..tunnelRunning = true;
      final cubit = _build(repo);
      await cubit.bootstrap();

      // Shown as running without being started again.
      expect(cubit.state.status, StabilizerStatus.active);
      expect(repo.startCount, 0);

      // And the live samples reach the screen.
      repo._samplesCtrl.add(
        JitterSample(
          ts: DateTime.now(),
          latencyMs: 42,
          jitterMs: 3,
          lossPct: 0,
        ),
      );
      await Future<void>.delayed(Duration.zero);
      expect(cubit.state.stats.samples, isNotEmpty);

      await cubit.close();
      await repo.dispose();
    });

    test('a tunnel a play session brought back is picked up again', () async {
      final repo = _FakeRepo();
      final cubit = _build(repo);
      await cubit.bootstrap();
      await cubit.reattachIfRunning();
      expect(cubit.state.status, StabilizerStatus.idle);

      repo.tunnelRunning = true;
      await cubit.reattachIfRunning();
      expect(cubit.state.status, StabilizerStatus.active);
      expect(repo.startCount, 0);
      await cubit.close();
      await repo.dispose();
    });

    test('bootstrap leaves an idle tunnel idle', () async {
      final repo = _FakeRepo();
      final cubit = _build(repo);
      await cubit.bootstrap();
      expect(cubit.state.status, StabilizerStatus.idle);
      await cubit.close();
      await repo.dispose();
    });
  });

  group('PingStabilizerCubit — honest start and DNS verdict', () {
    void registerLocale() {
      final locale = _MockLocaleCubit();
      when(() => locale.state).thenReturn(const Locale('en'));
      GetIt.I.registerSingleton<LocaleCubit>(locale);
      addTearDown(() => GetIt.I.unregister<LocaleCubit>());
    }

    test('auto DNS is on by default', () async {
      final repo = _FakeRepo();
      final cubit = _build(repo);
      expect(cubit.state.autoSwitchDns, isTrue);
      await cubit.bootstrap();
      await cubit.startStabilizer();
      await Future<void>.delayed(Duration.zero);
      expect(repo.lastPushedAutoSwitch, isTrue);
      await cubit.close();
      await repo.dispose();
    });

    test('strict Private DNS blocks the start', () async {
      final repo =
          _FakeRepo()
            ..preflightResult = const StabilizerPreflight(
              privateDnsName: 'dns.google',
            );
      final cubit = _build(repo);
      await cubit.bootstrap();
      final check = await cubit.checkBeforeStart();
      expect(check.blocked, isTrue);
      expect(check.privateDnsName, 'dns.google');
      await cubit.close();
      await repo.dispose();
    });

    test(
      'no answering resolver blocks the start, after re-measuring',
      () async {
        final repo =
            _FakeRepo()
              ..rtts = {for (final c in DnsCandidate.defaults) c.ip: null};
        final cubit = _build(repo);
        await cubit.bootstrap();
        expect(cubit.state.dnsVerdict.kind, DnsVerdictKind.unreachable);
        final before = repo.benchmarkCount;

        final check = await cubit.checkBeforeStart();
        expect(repo.benchmarkCount, before + 1);
        expect(check.dnsUnreachable, isTrue);
        expect(check.blocked, isTrue);
        await cubit.close();
        await repo.dispose();
      },
    );

    test('another VPN needs confirmation but does not block', () async {
      final repo =
          _FakeRepo()
            ..preflightResult = const StabilizerPreflight(otherVpnActive: true);
      final cubit = _build(repo);
      await cubit.bootstrap();
      final check = await cubit.checkBeforeStart();
      expect(check.blocked, isFalse);
      expect(check.otherVpnActive, isTrue);
      await cubit.close();
      await repo.dispose();
    });

    test('none under 50 ms warns before starting', () async {
      final repo =
          _FakeRepo()..rtts = {for (final c in DnsCandidate.defaults) c.ip: 80};
      final cubit = _build(repo);
      await cubit.bootstrap();
      final check = await cubit.checkBeforeStart();
      expect(check.blocked, isFalse);
      expect(check.dnsWarning?.kind, DnsVerdictKind.allSlow);
      await cubit.close();
      await repo.dispose();
    });

    test(
      'the network DNS is measured as a reference, not a candidate',
      () async {
        final repo =
            _FakeRepo()
              ..systemServers = ['192.168.1.1']
              ..rtts = {'192.168.1.1': 4};
        final cubit = _build(repo);
        await cubit.bootstrap();
        expect(cubit.state.systemDns?.lastRttMs, 4);
        expect(
          cubit.state.dnsCandidates.map((c) => c.ip),
          isNot(contains('192.168.1.1')),
        );
        expect(cubit.state.dnsVerdict.kind, DnsVerdictKind.systemFaster);
        await cubit.close();
        await repo.dispose();
      },
    );

    test('the disclosure is remembered once accepted', () async {
      final settings = _InMemorySettings();
      final repo = _FakeRepo();
      final cubit = _build(repo, settings: settings);
      expect(cubit.disclosureAccepted, isFalse);
      await cubit.acceptDisclosure();
      expect(cubit.disclosureAccepted, isTrue);
      await cubit.close();
      await repo.dispose();
    });

    test('a stop the user did not ask for is explained', () async {
      final repo = _FakeRepo();
      final cubit = _build(repo);
      await cubit.bootstrap();
      await cubit.startStabilizer();
      repo.emitStopped(StabilizerStopReason.privateDns);
      await Future<void>.delayed(const Duration(milliseconds: 10));
      expect(cubit.state.status, StabilizerStatus.idle);
      expect(cubit.state.stopReason, StabilizerStopReason.privateDns);

      // Starting again clears it; a user stop never sets it.
      await cubit.startStabilizer();
      expect(cubit.state.stopReason, isNull);
      repo.emitStopped();
      await Future<void>.delayed(const Duration(milliseconds: 10));
      expect(cubit.state.stopReason, isNull);
      await cubit.close();
      await repo.dispose();
    });

    test('a tunnel that died quietly is reported on bootstrap', () async {
      final repo = _FakeRepo()..diedQuietly = true;
      final cubit = _build(repo);
      await cubit.bootstrap();
      expect(cubit.state.unexpectedStop, isTrue);
      cubit.dismissStopNotice();
      expect(cubit.state.unexpectedStop, isFalse);
      await cubit.close();
      await repo.dispose();
    });

    test('alert cards follow the native episodes', () async {
      registerLocale();
      final repo = _FakeRepo();
      final cubit = _build(repo);
      await cubit.bootstrap();
      await cubit.startStabilizer();

      JitterSample sample(Set<StabilizerAlertKind> alerts) => JitterSample(
        ts: DateTime.now(),
        latencyMs: 120,
        jitterMs: 4,
        lossPct: 0,
        baselineMs: 40,
        activeAlerts: alerts,
      );

      repo._samplesCtrl.add(sample({StabilizerAlertKind.latency}));
      await Future<void>.delayed(Duration.zero);
      expect(cubit.state.recommendations.map((r) => r.type), [
        RecommendationType.latencyRise,
      ]);

      // Dismissed: stays hidden while the episode lasts…
      cubit.dismissRecommendation(cubit.state.recommendations.single);
      repo._samplesCtrl.add(sample({StabilizerAlertKind.latency}));
      await Future<void>.delayed(Duration.zero);
      expect(cubit.state.recommendations, isEmpty);

      // …the episode ends, and a new one shows the card again.
      repo._samplesCtrl.add(sample({}));
      await Future<void>.delayed(Duration.zero);
      repo._samplesCtrl.add(sample({StabilizerAlertKind.latency}));
      await Future<void>.delayed(Duration.zero);
      expect(cubit.state.recommendations, hasLength(1));

      await cubit.close();
      await repo.dispose();
    });
  });
}
