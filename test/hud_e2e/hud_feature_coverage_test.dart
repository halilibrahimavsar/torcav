import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/network/network_context_type.dart';
import 'package:torcav/core/presentation/widgets/cyber_neomorphic_button.dart';
import 'package:torcav/features/dashboard/presentation/widgets/health_hero_card.dart';
import 'package:torcav/features/dashboard/presentation/widgets/live_metrics_bento.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_evidence.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_inputs.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_result.dart';
import 'package:torcav/features/diagnostics/domain/entities/root_cause_category.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_progress.dart';
import 'package:torcav/features/performance/presentation/widgets/speedometer_arc.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/call_health_result.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/jitter_sample.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/live_stats.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/nat_type.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/stabilization_profile.dart';
import 'package:torcav/features/ping_stabilizer/presentation/bloc/call_health_cubit.dart';
import 'package:torcav/features/ping_stabilizer/presentation/bloc/call_health_state.dart';
import 'package:torcav/features/ping_stabilizer/presentation/bloc/ping_stabilizer_cubit.dart';
import 'package:torcav/features/ping_stabilizer/presentation/bloc/ping_stabilizer_state.dart';
import 'package:torcav/features/ping_stabilizer/presentation/widgets/call_health_card.dart';
import 'package:torcav/features/ping_stabilizer/presentation/widgets/live_jitter_chart.dart';
import 'package:torcav/features/ping_stabilizer/presentation/widgets/qos_stats_card.dart';
import 'package:torcav/features/security/domain/entities/security_event.dart';
import 'package:torcav/features/security/presentation/bloc/security_bloc.dart'
    hide SecurityEvent;
import 'package:torcav/features/security/presentation/widgets/security_alerts.dart';
import 'package:torcav/features/security/presentation/widgets/security_header.dart';
import 'package:torcav/features/security/presentation/widgets/security_status_radar.dart';
import 'package:torcav/features/wifi_scan/domain/entities/channel_rating.dart';

import '../helpers/widget_pump.dart';

class _MockCallHealthCubit extends MockCubit<CallHealthState>
    implements CallHealthCubit {}

class _MockPingStabilizerCubit extends MockCubit<PingStabilizerState>
    implements PingStabilizerCubit {}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('Tier 1: Feature Coverage - HealthHeroCard', () {
    testWidgets('renders score, category verdict, and action button', (
      tester,
    ) async {
      final diagnosis = DiagnosisResult(
        timestamp: DateTime.now(),
        primaryCause: RootCauseCategory.crowdedChannel,
        allEvidence: const [
          DiagnosisEvidence(
            category: RootCauseCategory.crowdedChannel,
            severity: 0.8,
            metricLabel: 'Channel 6 crowded',
          ),
          DiagnosisEvidence(
            category: RootCauseCategory.slowDns,
            severity: 0.5,
            metricLabel: 'DNS latency high',
          ),
        ],
        inputs: const DiagnosisInputs(
          connectedNetwork: null,
          visibleNetworks: [],
          speedTest: null,
          gatewayPingMs: null,
          dnsBenchmark: null,
          context: NetworkContextType.home,
        ),
      );

      var scoreTapped = false;
      var fullDiagnosisTapped = false;
      RootCauseCategory? actionCategory;

      await pumpAppWidget(
        tester,
        HealthHeroCard(
          score: 82,
          isConnected: true,
          diagnosis: diagnosis,
          onTapScore: () => scoreTapped = true,
          onAction: (cat) => actionCategory = cat,
          onFullDiagnosis: () => fullDiagnosisTapped = true,
        ),
      );
      await tester.pump(const Duration(milliseconds: 50));

      expect(find.text('82'), findsOneWidget);
      expect(find.text('/100'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Score tap
      await tester.tap(find.text('82'));
      expect(scoreTapped, isTrue);

      // Action button tap
      await tester.tap(find.byType(InkWell).first);
      expect(actionCategory, isNotNull);

      // Secondary issue chip is present
      expect(find.byType(InkWell), findsWidgets);

      // See full diagnosis tap
      final fullDiagButton = find.text('See full diagnosis');
      if (fullDiagButton.evaluate().isNotEmpty) {
        await tester.tap(fullDiagButton);
        expect(fullDiagnosisTapped, isTrue);
      }
    });

    testWidgets('renders disconnected body when isConnected is false', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        HealthHeroCard(
          score: 0,
          isConnected: false,
          diagnosis: null,
          onTapScore: () {},
          onAction: (_) {},
          onFullDiagnosis: () {},
        ),
      );
      await tester.pump(const Duration(milliseconds: 50));

      expect(find.byIcon(Icons.wifi_off_rounded), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('Tier 1: Feature Coverage - LiveMetricsBento', () {
    testWidgets('renders 6 tactical bento tiles with graphs and counters', (
      tester,
    ) async {
      final now = DateTime.now();
      final channelRatings = [
        const ChannelRating(
          channel: 1,
          frequency: 2412,
          rating: 8.5,
          networkCount: 3,
          quality: ChannelQuality.excellent,
        ),
        const ChannelRating(
          channel: 6,
          frequency: 2437,
          rating: 4.2,
          networkCount: 14,
          quality: ChannelQuality.fair,
        ),
        const ChannelRating(
          channel: 11,
          frequency: 2462,
          rating: 9.1,
          networkCount: 2,
          quality: ChannelQuality.excellent,
        ),
      ];

      final recentEvents = [
        SecurityEvent(
          type: SecurityEventType.deauthAttackSuspected,
          severity: SecurityEventSeverity.high,
          ssid: 'Lab_Net',
          bssid: '00:11:22:33:44:55',
          timestamp: now,
          evidence: 'Burst of 25 deauth frames detected',
        ),
        SecurityEvent(
          type: SecurityEventType.encryptionDowngraded,
          severity: SecurityEventSeverity.medium,
          ssid: 'Guest_AP',
          bssid: 'AA:BB:CC:DD:EE:FF',
          timestamp: now,
          evidence: 'Insecure legacy encryption',
        ),
      ];

      var signalTapped = false;
      var scoreTapped = false;
      var channelsTapped = false;
      var devicesTapped = false;
      var threatsTapped = false;
      var speedTapped = false;

      await pumpAppWidget(
        tester,
        SingleChildScrollView(
          child: LiveMetricsBento(
            signalQualityPct: 84,
            rssiHistory: const [-65, -60, -55, -52, -50],
            scoreHistory: const [70, 75, 80, 85, 88],
            channelRatings: channelRatings,
            newDeviceCount: 3,
            recentEvents: recentEvents,
            lastDownloadMbps: 128.4,
            lastUploadMbps: 42.1,
            lastSpeedTestAt: now.subtract(const Duration(minutes: 15)),
            onTapSignal: () => signalTapped = true,
            onTapScore: () => scoreTapped = true,
            onTapChannels: () => channelsTapped = true,
            onTapDevices: () => devicesTapped = true,
            onTapThreats: () => threatsTapped = true,
            onTapSpeed: () => speedTapped = true,
          ),
        ),
        surfaceSize: const Size(412, 915),
      );
      // Wait for StaggeredEntry animations
      await tester.pump(const Duration(milliseconds: 600));

      expect(find.text('84%'), findsOneWidget);
      expect(find.text('88%'), findsOneWidget);
      expect(find.text('128.4'), findsOneWidget);
      expect(find.text('42.1'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Verify tapping tiles invokes callbacks
      final buttons = find.byType(CyberNeomorphicButton);
      expect(buttons, findsNWidgets(6));

      await tester.tap(buttons.at(0));
      expect(signalTapped, isTrue);

      await tester.tap(buttons.at(1));
      expect(scoreTapped, isTrue);

      await tester.tap(buttons.at(2));
      expect(channelsTapped, isTrue);

      await tester.tap(buttons.at(3));
      expect(devicesTapped, isTrue);

      await tester.tap(buttons.at(4));
      expect(threatsTapped, isTrue);

      await tester.tap(buttons.at(5));
      expect(speedTapped, isTrue);
    });
  });

  group('Tier 1: Feature Coverage - SpeedometerArc Gauge', () {
    testWidgets('renders all gauge phases with needle, arcs, and labels', (
      tester,
    ) async {
      // 1. Idle Phase
      await pumpAppWidget(
        tester,
        const SpeedometerArc(maxSpeed: 200.0),
      );
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.byIcon(Icons.speed_rounded), findsOneWidget);
      expect(tester.takeException(), isNull);

      // 2. Download Phase
      await pumpAppWidget(
        tester,
        const SpeedometerArc(
          download: 145.8,
          maxSpeed: 200.0,
          phase: SpeedTestPhase.download,
        ),
      );
      await tester.pump(const Duration(milliseconds: 900));
      expect(find.text('145.8'), findsWidgets);
      expect(find.text('DL'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // 3. Upload Phase
      await pumpAppWidget(
        tester,
        const SpeedometerArc(
          download: 145.8,
          upload: 52.4,
          maxSpeed: 200.0,
          phase: SpeedTestPhase.upload,
        ),
      );
      await tester.pump(const Duration(milliseconds: 900));
      final centerText = find.byWidgetPredicate(
        (w) => w is Text && w.data == '52.4' && (w.style?.fontSize ?? 0) >= 40,
      );
      expect(centerText, findsOneWidget);
      expect(find.text('UL'), findsOneWidget);
      expect(tester.takeException(), isNull);

      // 4. Done Phase
      await pumpAppWidget(
        tester,
        const SpeedometerArc(
          download: 145.8,
          upload: 52.4,
          maxSpeed: 200.0,
          phase: SpeedTestPhase.done,
        ),
      );
      await tester.pump(const Duration(milliseconds: 900));
      expect(find.text('DL'), findsNothing);
      expect(tester.takeException(), isNull);
    });
  });

  group('Tier 1: Feature Coverage - Radar Sweeps & Security Header', () {
    testWidgets('SecurityStatusRadar paints sweep and rings without error', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        const Center(
          child: SecurityStatusRadar(
            score: 85.0,
            isScanning: true,
            size: 240.0,
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.byType(SecurityStatusRadar), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Transition to isScanning: false
      await pumpAppWidget(
        tester,
        const Center(child: SecurityStatusRadar(score: 95.0, size: 240.0)),
      );
      await tester.pump(const Duration(milliseconds: 100));
      expect(tester.takeException(), isNull);
    });

    testWidgets('SecurityCenterBentoHeader displays radar, score and stats', (
      tester,
    ) async {
      final state = SecurityLoaded(
        knownNetworks: const [],
        trustedNetworkProfiles: const [],
        recentEvents: [
          SecurityEvent(
            type: SecurityEventType.evilTwinDetected,
            severity: SecurityEventSeverity.critical,
            ssid: 'EvilTwin_Corporate',
            bssid: 'DE:AD:BE:EF:00:01',
            timestamp: DateTime.now(),
            evidence: 'Cloned MAC with rogue signal strength',
          ),
        ],
        overallScore: 68,
        scanSummary: const SecurityScanSummary(
          totalNetworks: 15,
          openCount: 2,
          wepCount: 1,
          wpsCount: 4,
        ),
      );

      await pumpAppWidget(
        tester,
        SecurityCenterBentoHeader(state: state),
        surfaceSize: const Size(412, 500),
      );
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.byType(SecurityStatusRadar), findsOneWidget);
      expect(find.text('/100'), findsOneWidget);
      expect(find.text('1'), findsOneWidget); // activeThreats count
      expect(tester.takeException(), isNull);
    });

    testWidgets('EvilTwinAlertBanner and WpsWarningCard render accurately', (
      tester,
    ) async {
      final state = SecurityLoaded(
        knownNetworks: const [],
        trustedNetworkProfiles: const [],
        recentEvents: [
          SecurityEvent(
            type: SecurityEventType.evilTwinDetected,
            severity: SecurityEventSeverity.critical,
            ssid: 'RogueCorp',
            bssid: '00:99:88:77:66:55',
            timestamp: DateTime.now(),
            evidence: 'BSSID spoofing detected',
          ),
        ],
        overallScore: 50,
        scanSummary: const SecurityScanSummary(
          totalNetworks: 12,
          openCount: 1,
          wepCount: 0,
          wpsCount: 3,
        ),
      );

      await pumpAppWidget(
        tester,
        Column(
          children: [
            EvilTwinAlertBanner(state: state),
            WpsWarningCard(state: state),
          ],
        ),
      );
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.byType(EvilTwinAlertBanner), findsOneWidget);
      expect(find.byType(WpsWarningCard), findsOneWidget);
      expect(find.byIcon(Icons.gpp_maybe_rounded), findsOneWidget);
      expect(find.byIcon(Icons.lock_open_rounded), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('Tier 1: Feature Coverage - Ping Stabilizer & Telemetry Waves', () {
    late _MockCallHealthCubit callHealthCubit;
    late _MockPingStabilizerCubit pingStabilizerCubit;

    setUp(() {
      callHealthCubit = _MockCallHealthCubit();
      pingStabilizerCubit = _MockPingStabilizerCubit();

      when(
        () => pingStabilizerCubit.state,
      ).thenReturn(PingStabilizerState(stats: LiveStats.empty()));
    });

    testWidgets('CallHealthCard renders ITU-T MOS score and 4 metric chips', (
      tester,
    ) async {
      final successResult = CallHealthResult(
        mosScore: 4.3,
        rFactor: 91.0,
        rttMs: 28.0,
        jitterMs: 1.8,
        packetLossPct: 0.0,
        natType: NatType.openInternet,
        testedAt: DateTime.now(),
      );

      when(
        () => callHealthCubit.state,
      ).thenReturn(CallHealthSuccess(successResult));

      await pumpAppWidget(
        tester,
        MultiBlocProvider(
          providers: [
            BlocProvider<CallHealthCubit>.value(value: callHealthCubit),
            BlocProvider<PingStabilizerCubit>.value(value: pingStabilizerCubit),
          ],
          child: const CallHealthCard(),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('4.3'), findsOneWidget);
      expect(find.text('28 ms'), findsOneWidget);
      expect(find.text('1.8 ms'), findsOneWidget);
      expect(find.text('0.0%'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('LiveJitterChart renders wave curve and responds to samples', (
      tester,
    ) async {
      var stats = LiveStats.empty();
      final now = DateTime.now();
      for (var i = 0; i < 20; i++) {
        stats = stats.add(
          JitterSample(
            ts: now.add(Duration(seconds: i)),
            latencyMs: 20.0 + (i % 5) * 4.0,
            jitterMs: 2.0 + (i % 3),
            lossPct: 0.0,
          ),
        );
      }

      await pumpAppWidget(tester, LiveJitterChart(stats: stats));
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.byType(LiveJitterChart), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Handles empty stats gracefully
      await pumpAppWidget(tester, LiveJitterChart(stats: LiveStats.empty()));
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('—'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('QosStatsCard displays dual-queue telemetry and DSCP badge', (
      tester,
    ) async {
      final confProfile = StabilizationProfile.builtIns().firstWhere(
        (p) => p.isConference,
      );

      when(() => pingStabilizerCubit.state).thenReturn(
        PingStabilizerState(
          status: StabilizerStatus.active,
          profile: confProfile,
          stats: LiveStats.empty().add(
            JitterSample(
              ts: DateTime.now(),
              latencyMs: 22.0,
              jitterMs: 1.5,
              lossPct: 0.0,
              gamePacketsDelta: 2450,
              packetsAcceptedDelta: 8900,
            ),
          ),
        ),
      );

      await pumpAppWidget(
        tester,
        BlocProvider<PingStabilizerCubit>.value(
          value: pingStabilizerCubit,
          child: const QosStatsCard(),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('DSCP 46/34 • EF/AF41'), findsOneWidget);
      expect(find.text('2.5k'), findsOneWidget);
      expect(find.text('8.9k'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('Tier 1: Responsive Viewport Scaling', () {
    const viewports = [
      Size(360, 780), // Compact mobile
      Size(412, 915), // Standard Android
      Size(800, 1200), // Tablet / Desktop
    ];

    for (final vp in viewports) {
      testWidgets('HUD components scale cleanly on ${vp.width}x${vp.height}', (
        tester,
      ) async {
        await pumpAppWidget(
          tester,
          SingleChildScrollView(
            child: Column(
              children: [
                HealthHeroCard(
                  score: 92,
                  isConnected: true,
                  diagnosis: null,
                  onTapScore: () {},
                  onAction: (_) {},
                  onFullDiagnosis: () {},
                ),
                const SizedBox(height: 16),
                const SpeedometerArc(
                  download: 85.0,
                  upload: 35.0,
                  phase: SpeedTestPhase.download,
                ),
              ],
            ),
          ),
          surfaceSize: vp,
        );
        await tester.pump(const Duration(milliseconds: 200));

        expect(tester.takeException(), isNull);
      });
    }
  });
}
