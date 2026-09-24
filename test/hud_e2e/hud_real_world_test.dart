import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/network/network_context_type.dart';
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
import 'package:torcav/features/ping_stabilizer/presentation/bloc/call_health_cubit.dart';
import 'package:torcav/features/ping_stabilizer/presentation/bloc/call_health_state.dart';
import 'package:torcav/features/ping_stabilizer/presentation/bloc/ping_stabilizer_cubit.dart';
import 'package:torcav/features/ping_stabilizer/presentation/bloc/ping_stabilizer_state.dart';
import 'package:torcav/features/ping_stabilizer/presentation/widgets/call_health_card.dart';
import 'package:torcav/features/ping_stabilizer/presentation/widgets/live_jitter_chart.dart';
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
  const compactViewport = Size(360, 780);

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('Tier 4: Real-World Application Scenarios', () {
    testWidgets(
      'Scenario 1: Operational Health & Live Telemetry Monitoring Session in Turkish',
      (tester) async {
        final now = DateTime.now();
        var scoreTapped = false;
        var fullDiagTapped = false;
        RootCauseCategory? triggeredCategory;

        final diagnosis = DiagnosisResult(
          timestamp: now,
          primaryCause: RootCauseCategory.bufferbloat,
          allEvidence: const [
            DiagnosisEvidence(
              category: RootCauseCategory.bufferbloat,
              severity: 0.45,
              metricLabel: 'Hafif tampon şişmesi gecikmesi',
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

        final channelRatings = [
          const ChannelRating(
            channel: 1,
            frequency: 2412,
            rating: 8.5,
            networkCount: 3,
            quality: ChannelQuality.excellent,
          ),
          const ChannelRating(
            channel: 36,
            frequency: 5180,
            rating: 9.4,
            networkCount: 1,
            quality: ChannelQuality.excellent,
          ),
        ];

        final recentEvents = [
          SecurityEvent(
            type: SecurityEventType.deauthBurstDetected,
            severity: SecurityEventSeverity.low,
            ssid: 'Ev_Agi_5G',
            bssid: 'AA:BB:CC:DD:EE:FF',
            timestamp: now.subtract(const Duration(minutes: 15)),
            evidence: 'Normal ağ geçidi anonsu',
          ),
        ];

        Widget buildMonitoringDashboard() {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                HealthHeroCard(
                  score: 92,
                  isConnected: true,
                  diagnosis: diagnosis,
                  onTapScore: () => scoreTapped = true,
                  onAction: (category) => triggeredCategory = category,
                  onFullDiagnosis: () => fullDiagTapped = true,
                ),
                const SizedBox(height: 12),
                LiveMetricsBento(
                  signalQualityPct: 88,
                  rssiHistory: const [-68, -65, -62, -59, -55],
                  scoreHistory: const [82, 85, 87, 90, 92],
                  channelRatings: channelRatings,
                  newDeviceCount: 2,
                  recentEvents: recentEvents,
                  lastDownloadMbps: 185.4,
                  lastUploadMbps: 54.2,
                  lastSpeedTestAt: now.subtract(const Duration(minutes: 45)),
                  onTapSignal: () {},
                  onTapScore: () {},
                  onTapChannels: () {},
                  onTapDevices: () {},
                  onTapThreats: () {},
                  onTapSpeed: () {},
                ),
              ],
            ),
          );
        }

        await pumpAppWidget(
          tester,
          buildMonitoringDashboard(),
          surfaceSize: compactViewport,
          locale: const Locale('tr'),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 1200));

        // Verify Hero metrics & UI rendering
        expect(find.text('92'), findsOneWidget);
        expect(find.text('/100'), findsOneWidget);
        expect(find.byType(HealthHeroCard), findsOneWidget);
        expect(find.byType(LiveMetricsBento), findsOneWidget);
        expect(tester.takeException(), isNull);

        // Tap score interaction
        await tester.tap(find.text('92'));
        await tester.pump(const Duration(milliseconds: 50));
        expect(scoreTapped, isTrue);

        // Action button tap
        final actionFinder = find.byType(InkWell);
        if (actionFinder.evaluate().isNotEmpty) {
          await tester.tap(actionFinder.first);
          await tester.pump(const Duration(milliseconds: 50));
          expect(triggeredCategory, equals(RootCauseCategory.bufferbloat));
        }

        // Full diagnosis button tap
        final fullDiagFinder = find.byType(TextButton);
        if (fullDiagFinder.evaluate().isNotEmpty) {
          await tester.tap(fullDiagFinder.first);
          await tester.pump(const Duration(milliseconds: 50));
          expect(fullDiagTapped, isTrue);
        }

        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Scenario 2: Critical Cyber Threat Incident Detection & Triage in German',
      (tester) async {
        final now = DateTime.now();

        final criticalState = SecurityLoaded(
          knownNetworks: const [],
          trustedNetworkProfiles: const [],
          recentEvents: [
            SecurityEvent(
              type: SecurityEventType.evilTwinDetected,
              severity: SecurityEventSeverity.critical,
              ssid: 'Corporate_Guest_WLAN',
              bssid: 'DE:AD:BE:EF:CA:FE',
              timestamp: now,
              evidence: 'Gefälschte BSSID mit identischer SSID erkannt',
            ),
            SecurityEvent(
              type: SecurityEventType.deauthAttackSuspected,
              severity: SecurityEventSeverity.critical,
              ssid: 'Corporate_Guest_WLAN',
              bssid: 'DE:AD:BE:EF:CA:FE',
              timestamp: now.subtract(const Duration(seconds: 40)),
              evidence: 'Deauthentifizierungs-Angriff im Gange',
            ),
          ],
          overallScore: 34,
          scanSummary: const SecurityScanSummary(
            totalNetworks: 16,
            openCount: 3,
            wepCount: 1,
            wpsCount: 4,
          ),
        );

        Widget buildSecurityTriageView() {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SecurityCenterBentoHeader(
                  key: const ValueKey('de_sec_header'),
                  state: criticalState,
                ),
                const SizedBox(height: 12),
                EvilTwinAlertBanner(state: criticalState),
                const SizedBox(height: 12),
                WpsWarningCard(state: criticalState),
              ],
            ),
          );
        }

        await pumpAppWidget(
          tester,
          buildSecurityTriageView(),
          surfaceSize: compactViewport,
          locale: const Locale('de'),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 2000));

        // Verifies radar sweep, animated score, and warning banners
        expect(find.byType(SecurityStatusRadar), findsOneWidget);
        expect(find.byType(EvilTwinAlertBanner), findsOneWidget);
        expect(find.byType(WpsWarningCard), findsOneWidget);
        expect(find.text('34'), findsOneWidget);
        expect(find.byIcon(Icons.gpp_maybe_rounded), findsOneWidget);
        expect(find.byIcon(Icons.lock_open_rounded), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Scenario 3: VoIP & Gaming Call Degradation Diagnostic Session in Kurdish',
      (tester) async {
        final callHealthCubit = _MockCallHealthCubit();
        final pingStabilizerCubit = _MockPingStabilizerCubit();

        final poorResult = CallHealthResult(
          mosScore: 1.9,
          rFactor: 42.0,
          rttMs: 148.0,
          jitterMs: 52.4,
          packetLossPct: 14.8,
          natType: NatType.symmetricNat,
          testedAt: DateTime.now(),
        );

        var jitterStats = LiveStats.empty();
        final baseTime = DateTime.now();
        for (var i = 0; i < 15; i++) {
          jitterStats = jitterStats.add(
            JitterSample(
              ts: baseTime.add(Duration(seconds: i)),
              latencyMs: 120.0 + (i % 4) * 35.0,
              jitterMs: 40.0 + (i % 3) * 12.0,
              lossPct: 12.0,
            ),
          );
        }

        when(
          () => pingStabilizerCubit.state,
        ).thenReturn(PingStabilizerState(stats: jitterStats));

        Widget buildDiagnosticsHub({required Key cardKey}) {
          return MultiBlocProvider(
            key: cardKey,
            providers: [
              BlocProvider<CallHealthCubit>.value(value: callHealthCubit),
              BlocProvider<PingStabilizerCubit>.value(
                value: pingStabilizerCubit,
              ),
            ],
            child: SingleChildScrollView(
              child: Column(
                children: [
                  CallHealthCard(key: cardKey),
                  const SizedBox(height: 12),
                  LiveJitterChart(stats: jitterStats),
                ],
              ),
            ),
          );
        }

        // 1. Initial State
        when(() => callHealthCubit.state).thenReturn(const CallHealthInitial());
        await pumpAppWidget(
          tester,
          buildDiagnosticsHub(cardKey: const ValueKey('ku_diag_initial')),
          surfaceSize: compactViewport,
          locale: const Locale('ku'),
        );
        await tester.pump(const Duration(milliseconds: 100));
        expect(find.byType(CallHealthCard), findsOneWidget);
        expect(find.byType(LiveJitterChart), findsOneWidget);
        expect(tester.takeException(), isNull);

        // 2. Testing State
        when(() => callHealthCubit.state).thenReturn(const CallHealthTesting());
        await pumpAppWidget(
          tester,
          buildDiagnosticsHub(cardKey: const ValueKey('ku_diag_testing')),
          surfaceSize: compactViewport,
          locale: const Locale('ku'),
        );
        await tester.pump(const Duration(milliseconds: 100));
        expect(find.byType(CircularProgressIndicator), findsNWidgets(2));
        expect(tester.takeException(), isNull);

        // 3. Poor / Degraded Result State
        when(
          () => callHealthCubit.state,
        ).thenReturn(CallHealthSuccess(poorResult));
        await pumpAppWidget(
          tester,
          buildDiagnosticsHub(cardKey: const ValueKey('ku_diag_poor')),
          surfaceSize: compactViewport,
          locale: const Locale('ku'),
        );
        await tester.pump(const Duration(milliseconds: 100));
        expect(find.text('1.9'), findsOneWidget);
        expect(find.text('148 ms'), findsOneWidget);
        expect(find.text('52.4 ms'), findsOneWidget);
        expect(find.text('14.8%'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Scenario 4: Multi-Stage High-Throughput Speed Test Lifecycle in English',
      (tester) async {
        // Stage 1: Idle state (0 Mbps)
        await pumpAppWidget(
          tester,
          const SpeedometerArc(
            key: ValueKey('speed_idle'),
          ),
          surfaceSize: compactViewport,
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.text('TAP TO START'), findsOneWidget);
        expect(find.byIcon(Icons.speed_rounded), findsOneWidget);
        expect(tester.takeException(), isNull);

        // Stage 2: Download Phase (Ramp-up to 480.5 Mbps)
        await pumpAppWidget(
          tester,
          const SpeedometerArc(
            key: ValueKey('speed_download'),
            download: 480.5,
            phase: SpeedTestPhase.download,
          ),
          surfaceSize: compactViewport,
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 1000));
        expect(find.text('480.5'), findsAtLeastNWidgets(1));
        expect(find.textContaining('DOWNLOAD'), findsOneWidget);
        expect(tester.takeException(), isNull);

        // Stage 3: Upload Phase (112.4 Mbps)
        await pumpAppWidget(
          tester,
          const SpeedometerArc(
            key: ValueKey('speed_upload'),
            download: 480.5,
            upload: 112.4,
            phase: SpeedTestPhase.upload,
          ),
          surfaceSize: compactViewport,
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 1000));
        expect(find.text('112.4'), findsAtLeastNWidgets(1));
        expect(find.textContaining('UPLOAD'), findsOneWidget);
        expect(tester.takeException(), isNull);

        // Stage 4: Test Completion Summary
        await pumpAppWidget(
          tester,
          const SpeedometerArc(
            key: ValueKey('speed_done'),
            download: 480.5,
            upload: 112.4,
            phase: SpeedTestPhase.done,
          ),
          surfaceSize: const Size(412, 915),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 1000));
        expect(find.text('480.5'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Scenario 5: Multi-Language Resilient Operations Session across TR, EN, DE, KU',
      (tester) async {
        final diagnosis = DiagnosisResult(
          timestamp: DateTime.now(),
          primaryCause: RootCauseCategory.crowdedChannel,
          allEvidence: const [
            DiagnosisEvidence(
              category: RootCauseCategory.crowdedChannel,
              severity: 0.6,
              metricLabel: 'High channel occupancy detected',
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

        final locales = [
          const Locale('tr'),
          const Locale('en'),
          const Locale('de'),
          const Locale('ku'),
        ];

        final jitterStats = LiveStats.empty().add(
          JitterSample(
            ts: DateTime.now(),
            latencyMs: 24.5,
            jitterMs: 1.8,
            lossPct: 0.0,
          ),
        );

        for (final loc in locales) {
          final sessionKey = ValueKey('ops_session_${loc.languageCode}');

          await pumpAppWidget(
            tester,
            SingleChildScrollView(
              key: sessionKey,
              child: Column(
                children: [
                  HealthHeroCard(
                    score: 86,
                    isConnected: true,
                    diagnosis: diagnosis,
                    onTapScore: () {},
                    onAction: (_) {},
                    onFullDiagnosis: () {},
                  ),
                  const SizedBox(height: 12),
                  SpeedometerArc(
                    key: ValueKey('ops_speed_${loc.languageCode}'),
                    download: 220.0,
                    upload: 65.0,
                    phase: SpeedTestPhase.download,
                  ),
                  const SizedBox(height: 12),
                  LiveJitterChart(stats: jitterStats),
                ],
              ),
            ),
            surfaceSize: compactViewport,
            locale: loc,
          );

          await tester.pump();
          await tester.pump(const Duration(milliseconds: 1000));

          expect(
            tester.takeException(),
            isNull,
            reason:
                'Session encountered overflow in locale ${loc.languageCode}',
          );
          expect(find.text('86'), findsOneWidget);
          expect(find.text('220.0'), findsAtLeastNWidgets(1));
        }
      },
    );
  });
}
