import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/core/network/network_context_type.dart';
import 'package:torcav/features/dashboard/domain/services/status_summary_builder.dart';
import 'package:torcav/features/dashboard/presentation/widgets/live_metrics_bento.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_evidence.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_inputs.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_result.dart';
import 'package:torcav/features/diagnostics/domain/entities/root_cause_category.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_progress.dart';
import 'package:torcav/features/performance/presentation/widgets/speed_stage/speed_dial.dart';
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
import 'package:torcav/features/wifi_scan/domain/entities/channel_rating.dart';

import '../helpers/status_field.dart';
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

  group('Tier 2: Boundary & Corner Cases - 360x780 Compact Viewport & Locales', () {
    for (final locale in AppLocalizations.supportedLocales) {
      testWidgets(
        'StatusHeroCard renders on 360x780 in locale ${locale.languageCode} with zero overflow',
        (tester) async {
          final diagnosis = DiagnosisResult(
            timestamp: DateTime.now(),
            primaryCause: RootCauseCategory.bufferbloat,
            allEvidence: const [
              DiagnosisEvidence(
                category: RootCauseCategory.bufferbloat,
                severity: 0.9,
                metricLabel: 'Extreme bufferbloat latency detected under load',
              ),
              DiagnosisEvidence(
                category: RootCauseCategory.weakSignal,
                severity: 0.7,
                metricLabel: 'Weak signal RSSI below threshold',
              ),
              DiagnosisEvidence(
                category: RootCauseCategory.crowdedChannel,
                severity: 0.6,
                metricLabel: 'Channel overlap detected',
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

          await pumpAppWidget(
            tester,
            SingleChildScrollView(
              child: statusFieldFor(
                const StatusSummaryBuilder().build(
                  isConnected: true,
                  diagnosis: diagnosis,
                ),
              ),
            ),
            surfaceSize: compactViewport,
            locale: locale,
          );
          await tester.pump(const Duration(milliseconds: 100));

          expect(tester.takeException(), isNull);
        },
      );

      testWidgets(
        'LiveMetricsBento renders on 360x780 in locale ${locale.languageCode} with zero overflow',
        (tester) async {
          final now = DateTime.now();
          await pumpAppWidget(
            tester,
            SingleChildScrollView(
              child: LiveMetricsBento(
                signalQualityPct: 45,
                rssiHistory: const [-82, -80, -85, -83, -79],
                scoreHistory: const [65, 60, 58, 55, 52],
                channelRatings: const [
                  ChannelRating(
                    channel: 1,
                    frequency: 2412,
                    rating: 5.5,
                    networkCount: 8,
                    quality: ChannelQuality.fair,
                  ),
                  ChannelRating(
                    channel: 6,
                    frequency: 2437,
                    rating: 2.1,
                    networkCount: 22,
                    quality: ChannelQuality.congested,
                  ),
                ],
                newNetworkCount: 14,
                recentEvents: [
                  SecurityEvent(
                    type: SecurityEventType.deauthAttackSuspected,
                    severity: SecurityEventSeverity.critical,
                    ssid: 'VeryLongNetworkNameForTestingGermanCompounds_WLAN',
                    bssid: '00:11:22:33:44:55',
                    timestamp: now,
                    evidence: 'Deauthentication frame storm',
                  ),
                ],
                lastDownloadMbps: 954.2,
                lastUploadMbps: 210.8,
                lastSpeedTestAt: now.subtract(const Duration(hours: 2)),
                onTapSignal: () {},
                onTapScore: () {},
                onTapChannels: () {},
                onTapDevices: () {},
                onTapThreats: () {},
                onTapSpeed: () {},
              ),
            ),
            surfaceSize: compactViewport,
            locale: locale,
          );
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 1200));

          expect(tester.takeException(), isNull);
        },
      );

      testWidgets(
        'SecurityCenterBentoHeader renders on 360x780 in locale ${locale.languageCode} with zero overflow',
        (tester) async {
          final state = SecurityLoaded(
            knownNetworks: const [],
            trustedNetworkProfiles: const [],
            recentEvents: [
              SecurityEvent(
                type: SecurityEventType.evilTwinDetected,
                severity: SecurityEventSeverity.critical,
                ssid: 'ExtremelyLongSSIDCorporateNetwork_WLAN_GmbH',
                bssid: 'DE:AD:BE:EF:00:01',
                timestamp: DateTime.now(),
                evidence: 'BSSID spoofing detected',
              ),
            ],
            overallScore: 35,
            scanSummary: const SecurityScanSummary(
              totalNetworks: 48,
              openCount: 5,
              wepCount: 2,
              wpsCount: 11,
            ),
          );

          await pumpAppWidget(
            tester,
            SingleChildScrollView(
              child: SecurityCenterBentoHeader(state: state),
            ),
            surfaceSize: compactViewport,
            locale: locale,
          );
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 1200));

          expect(tester.takeException(), isNull);
        },
      );
    }
  });

  group('Tier 2: Extreme Latency & Jitter Telemetry Boundaries', () {
    late _MockCallHealthCubit callHealthCubit;
    late _MockPingStabilizerCubit pingStabilizerCubit;

    setUp(() {
      callHealthCubit = _MockCallHealthCubit();
      pingStabilizerCubit = _MockPingStabilizerCubit();
    });

    testWidgets(
      'CallHealthCard handles minimum latency boundary (0.0 ms, MOS 5.0)',
      (tester) async {
        when(
          () => pingStabilizerCubit.state,
        ).thenReturn(PingStabilizerState(stats: LiveStats.empty()));

        final zeroResult = CallHealthResult(
          mosScore: 5.0,
          rFactor: 100.0,
          rttMs: 0.0,
          jitterMs: 0.0,
          packetLossPct: 0.0,
          natType: NatType.openInternet,
          testedAt: DateTime.now(),
        );

        when(
          () => callHealthCubit.state,
        ).thenReturn(CallHealthSuccess(zeroResult));

        await pumpAppWidget(
          tester,
          MultiBlocProvider(
            providers: [
              BlocProvider<CallHealthCubit>.value(value: callHealthCubit),
              BlocProvider<PingStabilizerCubit>.value(
                value: pingStabilizerCubit,
              ),
            ],
            child: const SingleChildScrollView(child: CallHealthCard()),
          ),
          surfaceSize: compactViewport,
        );
        await tester.pump(const Duration(milliseconds: 100));

        expect(find.text('5.0'), findsOneWidget);
        expect(find.text('0 ms'), findsOneWidget);
        expect(find.text('0.0 ms'), findsOneWidget);
        expect(find.text('0.0%'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'CallHealthCard handles extreme latency boundary (9999.9 ms, 5000 ms jitter, 100% loss, MOS 1.0)',
      (tester) async {
        when(
          () => pingStabilizerCubit.state,
        ).thenReturn(PingStabilizerState(stats: LiveStats.empty()));

        final extremeResult = CallHealthResult(
          mosScore: 1.0,
          rFactor: 0.0,
          rttMs: 9999.9,
          jitterMs: 5000.0,
          packetLossPct: 100.0,
          natType: NatType.symmetricNat,
          testedAt: DateTime.now(),
        );

        when(
          () => callHealthCubit.state,
        ).thenReturn(CallHealthSuccess(extremeResult));

        await pumpAppWidget(
          tester,
          MultiBlocProvider(
            providers: [
              BlocProvider<CallHealthCubit>.value(value: callHealthCubit),
              BlocProvider<PingStabilizerCubit>.value(
                value: pingStabilizerCubit,
              ),
            ],
            child: const SingleChildScrollView(child: CallHealthCard()),
          ),
          surfaceSize: compactViewport,
        );
        await tester.pump(const Duration(milliseconds: 100));

        expect(find.text('1.0'), findsOneWidget);
        expect(find.text('10000 ms'), findsOneWidget);
        expect(find.text('5000.0 ms'), findsOneWidget);
        expect(find.text('100.0%'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'LiveJitterChart handles extreme latency boundaries gracefully',
      (tester) async {
        var stats = LiveStats.empty();
        final now = DateTime.now();

        // Mixed samples with 0.0 ms, 9999.9 ms spikes
        stats = stats.add(
          JitterSample(ts: now, latencyMs: 0.0, jitterMs: 0.0, lossPct: 0.0),
        );
        stats = stats.add(
          JitterSample(
            ts: now.add(const Duration(seconds: 1)),
            latencyMs: 9999.9,
            jitterMs: 4500.0,
            lossPct: 80.0,
          ),
        );

        await pumpAppWidget(
          tester,
          LiveJitterChart(stats: stats),
          surfaceSize: compactViewport,
        );
        await tester.pump(const Duration(milliseconds: 100));

        expect(tester.takeException(), isNull);
      },
    );
  });

  group('Tier 2: Speedometer Boundary Values (0.0 Mbps vs 10000.0 Mbps)', () {
    testWidgets('SpeedDial handles 0.0 Mbps download and upload', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        const SpeedDial(
          progress: SpeedTestProgress(phase: SpeedTestPhase.download),
        ),
        surfaceSize: compactViewport,
      );
      await tester.pump();
      await tester.pump(const Duration(seconds: 2));

      expect(find.text('0.0'), findsWidgets);
      expect(tester.takeException(), isNull);
    });

    testWidgets('SpeedDial handles 10000.0 Mbps (10 Gbps) extreme speed', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        const SpeedDial(
          progress: SpeedTestProgress(
            phase: SpeedTestPhase.download,
            downloadMbps: 10000.0,
            uploadMbps: 10000.0,
          ),
        ),
        surfaceSize: compactViewport,
      );
      await tester.pump();
      await tester.pump(const Duration(seconds: 2));

      expect(find.text('10000.0'), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  });

  group(
    'Tier 2: Threat Boundary (0 Threats All Clear vs 50+ Maximum Threats)',
    () {
      testWidgets(
        'renders optimal zero-threat state with all clear indicators',
        (tester) async {
          const state = SecurityLoaded(
            // Checked: without a score the header says so instead.
            overallScore: 100,
            knownNetworks: [],
            trustedNetworkProfiles: [],
            recentEvents: [],
            scanSummary: SecurityScanSummary(
              totalNetworks: 8,
              openCount: 0,
              wepCount: 0,
              wpsCount: 0,
            ),
          );

          await pumpAppWidget(
            tester,
            const SingleChildScrollView(
              child: Column(
                children: [
                  SecurityCenterBentoHeader(state: state),
                  EvilTwinAlertBanner(state: state),
                  WpsWarningCard(state: state),
                ],
              ),
            ),
            surfaceSize: compactViewport,
          );
          await tester.pump(const Duration(milliseconds: 1000));

          // No evil twin or WPS banners should be rendered
          expect(find.byIcon(Icons.gpp_maybe_rounded), findsNothing);
          expect(find.byIcon(Icons.lock_open_rounded), findsNothing);
          expect(
            find.textContaining('no alerts'),
            findsOneWidget,
          ); // zero alerts, said in words
          expect(tester.takeException(), isNull);
        },
      );

      testWidgets('renders heavy 50-threat state without any layout overflow', (
        tester,
      ) async {
        final now = DateTime.now();
        final threats = <SecurityEvent>[];

        for (var i = 0; i < 50; i++) {
          final isCrit = i % 5 == 0;
          final isHigh = i % 3 == 0;
          threats.add(
            SecurityEvent(
              id: i,
              type:
                  isCrit
                      ? SecurityEventType.evilTwinDetected
                      : (isHigh
                          ? SecurityEventType.deauthBurstDetected
                          : SecurityEventType.arpSpoofingDetected),
              severity:
                  isCrit
                      ? SecurityEventSeverity.critical
                      : (isHigh
                          ? SecurityEventSeverity.high
                          : SecurityEventSeverity.medium),
              ssid: 'ThreatNetwork_$i',
              bssid: '00:11:22:33:44:${i.toString().padLeft(2, '0')}',
              timestamp: now.subtract(Duration(minutes: i)),
              evidence: 'Multiple anomalies and frame injections detected',
            ),
          );
        }

        final state = SecurityLoaded(
          knownNetworks: const [],
          trustedNetworkProfiles: const [],
          recentEvents: threats,
          overallScore: 18,
          scanSummary: const SecurityScanSummary(
            totalNetworks: 64,
            openCount: 12,
            wepCount: 5,
            wpsCount: 22,
          ),
        );

        await pumpAppWidget(
          tester,
          SingleChildScrollView(
            child: Column(
              children: [
                SecurityCenterBentoHeader(state: state),
                EvilTwinAlertBanner(state: state),
                WpsWarningCard(state: state),
              ],
            ),
          ),
          surfaceSize: compactViewport,
        );
        await tester.pump(const Duration(milliseconds: 1000));

        expect(find.byIcon(Icons.gpp_maybe_rounded), findsOneWidget);
        expect(find.byIcon(Icons.lock_open_rounded), findsOneWidget);
        expect(
          find.textContaining('50 alerts'),
          findsOneWidget,
        ); // 50 active threats
        expect(tester.takeException(), isNull);
      });
    },
  );
}
