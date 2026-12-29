import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_inputs.dart';
import 'package:torcav/features/diagnostics/domain/entities/root_cause_category.dart';
import 'package:torcav/features/diagnostics/domain/usecases/diagnose_usecase.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_result.dart';
import 'package:torcav/features/security/domain/entities/dns_test_result.dart';
import 'package:torcav/core/network/network_context_type.dart';
import 'package:torcav/features/wifi_scan/domain/entities/wifi_network.dart';
import 'package:torcav/features/wifi_scan/domain/services/channel_rating_engine.dart';

void main() {
  late DiagnoseUseCase useCase;

  setUp(() {
    useCase = DiagnoseUseCase(ChannelRatingEngine());
  });

  WifiNetwork connected({
    int rssi = -50,
    int channel = 36,
    int frequency = 5180,
    double phy = 866,
  }) {
    return WifiNetwork(
      ssid: 'Home',
      bssid: 'AA:BB:CC:DD:EE:FF',
      signalStrength: rssi,
      channel: channel,
      frequency: frequency,
      security: SecurityType.wpa2,
      estimatedMaxThroughputMbps: phy,
    );
  }

  SpeedTestResult speed({
    double download = 100,
    double latency = 12,
    double loaded = 18,
  }) {
    return SpeedTestResult(
      recordedAt: DateTime.now(),
      latencyMs: latency,
      jitterMs: 1,
      downloadMbps: download,
      uploadMbps: download,
      loadedLatencyMs: loaded,
    );
  }

  DiagnosisInputs build({
    WifiNetwork? connectedNetwork,
    List<WifiNetwork> visible = const [],
    SpeedTestResult? speedTest,
    DnsBenchmarkResult? dns,
    NetworkContextType context = NetworkContextType.home,
    double? planMbps,
    int? linkSpeedMbps,
  }) {
    return DiagnosisInputs(
      connectedNetwork: connectedNetwork ?? connected(),
      visibleNetworks: visible,
      speedTest: speedTest ?? speed(),
      gatewayPingMs: null,
      dnsBenchmark: dns,
      context: context,
      planMbps: planMbps,
      linkSpeedMbps: linkSpeedMbps,
    );
  }

  test('healthy when every probe is well within thresholds', () {
    final result = useCase(
      build(
        connectedNetwork: connected(rssi: -45),
        speedTest: speed(download: 200, latency: 10, loaded: 14),
        dns: const DnsBenchmarkResult(
          name: 'Cloudflare',
          primaryIp: '1.1.1.1',
          latencyMs: 12,
          features: [],
        ),
      ),
    );
    expect(result.primaryCause, RootCauseCategory.healthy);
  });

  test('flags weak signal when RSSI is severe', () {
    final result = useCase(build(connectedNetwork: connected(rssi: -82)));
    expect(result.primaryCause, RootCauseCategory.weakSignal);
    final ev = result.allEvidence.firstWhere(
      (e) => e.category == RootCauseCategory.weakSignal,
    );
    expect(ev.severity, greaterThanOrEqualTo(0.9));
  });

  test('flags bufferbloat when induced latency is high', () {
    final result = useCase(build(speedTest: speed(latency: 15, loaded: 250)));
    expect(result.primaryCause, RootCauseCategory.bufferbloat);
  });

  test('flags slow DNS when best resolver latency is high', () {
    final result = useCase(
      build(
        dns: const DnsBenchmarkResult(
          name: 'Slow',
          primaryIp: '8.8.8.8',
          latencyMs: 280,
          features: [],
        ),
      ),
    );
    expect(result.primaryCause, RootCauseCategory.slowDns);
  });

  test('flags ISP slow when PHY is fast but download is low', () {
    final result = useCase(
      build(
        connectedNetwork: connected(),
        speedTest: speed(download: 5, latency: 10, loaded: 14),
      ),
    );
    expect(result.primaryCause, RootCauseCategory.ispSlow);
  });

  test('suppresses ISP-slow on public networks', () {
    final result = useCase(
      build(
        connectedNetwork: connected(),
        speedTest: speed(download: 5, latency: 10, loaded: 14),
        context: NetworkContextType.public,
      ),
    );
    expect(result.primaryCause, isNot(RootCauseCategory.ispSlow));
  });

  test('skips weak-signal when no connected network', () {
    final result = useCase(
      DiagnosisInputs(
        connectedNetwork: null,
        visibleNetworks: const [],
        speedTest: speed(),
        gatewayPingMs: null,
        dnsBenchmark: null,
        context: NetworkContextType.unknown,
      ),
    );
    final hasWeakSignal = result.allEvidence.any(
      (e) => e.category == RootCauseCategory.weakSignal,
    );
    expect(hasWeakSignal, isFalse);
  });

  group('against a declared plan', () {
    test('a line delivering most of the plan raises nothing', () {
      final result = useCase(
        build(speedTest: speed(download: 85), planMbps: 100),
      );
      expect(
        result.allEvidence.where(
          (e) => e.category == RootCauseCategory.ispSlow,
        ),
        isEmpty,
      );
      expect(result.primaryCause, RootCauseCategory.healthy);
    });

    test('69% of the plan is the primary cause, at attention level', () {
      final result = useCase(
        build(speedTest: speed(download: 69), planMbps: 100),
      );
      expect(result.primaryCause, RootCauseCategory.ispSlow);
      final isp = result.allEvidence.first;
      expect(isp.metricKey, 'sdMetricIspPlan');
      expect(isp.metricParams?['pct'], '69');
      expect(isp.severity, greaterThanOrEqualTo(0.4));
      expect(isp.severity, lessThan(0.7));
    });

    test('under half the plan is a problem', () {
      final result = useCase(
        build(speedTest: speed(download: 40), planMbps: 100),
      );
      expect(result.primaryCause, RootCauseCategory.ispSlow);
      expect(result.allEvidence.first.severity, greaterThanOrEqualTo(0.7));
    });

    test('a 100 Mbps download on a 1000 Mbps plan is still a shortfall', () {
      // The old absolute floor (25 Mbps) called this healthy.
      final result = useCase(build(speedTest: speed(), planMbps: 1000));
      expect(result.primaryCause, RootCauseCategory.ispSlow);
    });

    test('blames the Wi-Fi link when it cannot carry the plan', () {
      final result = useCase(
        build(speedTest: speed(download: 40), planMbps: 100, linkSpeedMbps: 72),
      );
      expect(result.primaryCause, RootCauseCategory.wifiLinkLimited);
      expect(result.allEvidence.first.metricParams?['link'], '72');
    });

    test('a link rate below the measured download is ignored', () {
      // Radios report a low rate when idle; 6 Mbps cannot have carried
      // 40 Mbps, so the reading says nothing about the ceiling.
      final result = useCase(
        build(speedTest: speed(download: 40), planMbps: 100, linkSpeedMbps: 6),
      );
      expect(result.primaryCause, RootCauseCategory.ispSlow);
    });

    test('a fast link leaves the blame with the line', () {
      final result = useCase(
        build(
          speedTest: speed(download: 40),
          planMbps: 100,
          linkSpeedMbps: 866,
        ),
      );
      expect(result.primaryCause, RootCauseCategory.ispSlow);
    });

    test('plan shortfall is still suppressed on public networks', () {
      final result = useCase(
        build(
          speedTest: speed(download: 10),
          planMbps: 100,
          context: NetworkContextType.public,
        ),
      );
      expect(
        result.allEvidence.where(
          (e) =>
              e.category == RootCauseCategory.ispSlow ||
              e.category == RootCauseCategory.wifiLinkLimited,
        ),
        isEmpty,
      );
    });

    test('severity bands line up with the plan card verdicts', () {
      expect(DiagnoseUseCase.planShortfallSeverity(0.8), 0);
      expect(DiagnoseUseCase.planShortfallSeverity(0.79), closeTo(0.41, 0.01));
      expect(DiagnoseUseCase.planShortfallSeverity(0.5), lessThan(0.7));
      expect(
        DiagnoseUseCase.planShortfallSeverity(0.49),
        greaterThanOrEqualTo(0.7),
      );
      expect(DiagnoseUseCase.planShortfallSeverity(0), 1.0);
    });
  });

  group('no internet', () {
    test('leads every other finding', () {
      final result = useCase(
        DiagnosisInputs(
          connectedNetwork: connected(rssi: -88),
          visibleNetworks: const [],
          speedTest: null,
          gatewayPingMs: null,
          dnsBenchmark: null,
          context: NetworkContextType.home,
          internetUnreachable: true,
        ),
      );
      expect(result.primaryCause, RootCauseCategory.noInternet);
      expect(result.allEvidence.length, greaterThan(1));
    });
  });

  group('slow DNS is about the resolver in use', () {
    DnsBenchmarkResult resolver(int ms) => DnsBenchmarkResult(
      name: 'r$ms',
      primaryIp: '0.0.0.0',
      latencyMs: ms,
      features: const [],
    );
    RootCauseCategory causeFor({required int system, required int best}) =>
        useCase(
          DiagnosisInputs(
            connectedNetwork: connected(),
            visibleNetworks: const [],
            speedTest: speed(),
            gatewayPingMs: null,
            dnsBenchmark: resolver(best),
            systemDns: resolver(system),
            context: NetworkContextType.home,
          ),
        ).primaryCause;

    test('slow here, fast elsewhere: worth switching', () {
      expect(causeFor(system: 240, best: 20), RootCauseCategory.slowDns);
    });

    test('slow everywhere: the line is the delay, not the DNS', () {
      expect(causeFor(system: 240, best: 230), RootCauseCategory.healthy);
    });

    test('fast already: nothing to do', () {
      expect(causeFor(system: 18, best: 12), RootCauseCategory.healthy);
    });
  });
}
