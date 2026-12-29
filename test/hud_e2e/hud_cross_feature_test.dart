import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/errors/failures.dart';
import 'package:torcav/features/dashboard/domain/services/status_summary_builder.dart';
import 'package:torcav/features/dashboard/presentation/widgets/status_field.dart';
import 'package:torcav/features/dashboard/presentation/widgets/live_metrics_bento.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_progress.dart';
import 'package:torcav/features/performance/presentation/widgets/speed_stage/speed_dial.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/call_health_result.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/live_stats.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/nat_type.dart';
import 'package:torcav/features/ping_stabilizer/presentation/bloc/call_health_cubit.dart';
import 'package:torcav/features/ping_stabilizer/presentation/bloc/call_health_state.dart';
import 'package:torcav/features/ping_stabilizer/presentation/bloc/ping_stabilizer_cubit.dart';
import 'package:torcav/features/ping_stabilizer/presentation/bloc/ping_stabilizer_state.dart';
import 'package:torcav/features/ping_stabilizer/presentation/widgets/call_health_card.dart';
import 'package:torcav/features/security/domain/entities/security_event.dart';
import 'package:torcav/features/security/presentation/bloc/security_bloc.dart'
    hide SecurityEvent;
import 'package:torcav/features/security/presentation/widgets/security_header.dart';
import 'package:torcav/features/wifi_scan/domain/entities/channel_rating.dart';

import '../helpers/status_field.dart';
import '../helpers/widget_pump.dart';

class _MockCallHealthCubit extends MockCubit<CallHealthState>
    implements CallHealthCubit {}

class _MockPingStabilizerCubit extends MockCubit<PingStabilizerState>
    implements PingStabilizerCubit {}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group(
    'Tier 3: Cross-Feature Combinations - Theme Switching + HUD Rendering',
    () {
      testWidgets(
        'HUD components seamlessly adapt between Dark and Light theme modes',
        (tester) async {
          const compactSize = Size(360, 780);

          Widget buildHudSuite() {
            return SingleChildScrollView(
              child: Column(
                children: [
                  statusFieldFor(
                    const StatusSummaryBuilder().build(isConnected: true),
                  ),
                  const SizedBox(height: 12),
                  const SpeedDial(
                    progress: SpeedTestProgress(
                      phase: SpeedTestPhase.download,
                      downloadMbps: 75.0,
                      uploadMbps: 25.0,
                    ),
                  ),
                ],
              ),
            );
          }

          // 1. Mount in Dark Mode
          await pumpAppWidget(
            tester,
            buildHudSuite(),
            surfaceSize: compactSize,
          );
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 900));

          expect(find.byType(StatusField), findsOneWidget);
          expect(tester.takeException(), isNull);

          // 2. Switch to Light Mode
          await pumpAppWidget(
            tester,
            buildHudSuite(),
            themeMode: ThemeMode.light,
            surfaceSize: compactSize,
          );
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 900));

          expect(find.byType(StatusField), findsOneWidget);
          expect(tester.takeException(), isNull);

          // 3. Switch back to Dark Mode
          await pumpAppWidget(
            tester,
            buildHudSuite(),
            surfaceSize: compactSize,
          );
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 900));

          expect(tester.takeException(), isNull);
        },
      );
    },
  );

  group(
    'Tier 3: Cross-Feature Combinations - Language Switching + Bento Grid Layout',
    () {
      testWidgets(
        'LiveMetricsBento dynamically transitions locales EN -> DE -> TR -> KU without overflow',
        (tester) async {
          final now = DateTime.now();
          final channelRatings = [
            const ChannelRating(
              channel: 1,
              frequency: 2412,
              rating: 8.2,
              networkCount: 4,
              quality: ChannelQuality.excellent,
            ),
            const ChannelRating(
              channel: 6,
              frequency: 2437,
              rating: 5.1,
              networkCount: 12,
              quality: ChannelQuality.good,
            ),
          ];

          final recentEvents = [
            SecurityEvent(
              type: SecurityEventType.deauthBurstDetected,
              severity: SecurityEventSeverity.high,
              ssid: 'Mesh_Corporate',
              bssid: '11:22:33:44:55:66',
              timestamp: now,
              evidence: 'Deauthentication anomalies detected',
            ),
          ];

          Widget buildBento() {
            return SingleChildScrollView(
              child: LiveMetricsBento(
                signalQualityPct: 80,
                rssiHistory: const [-60, -58, -55, -53, -50],
                scoreHistory: const [75, 80, 82, 85, 89],
                channelRatings: channelRatings,
                newNetworkCount: 5,
                recentEvents: recentEvents,
                lastDownloadMbps: 154.6,
                lastUploadMbps: 48.2,
                lastSpeedTestAt: now.subtract(const Duration(minutes: 30)),
                onTapSignal: () {},
                onTapScore: () {},
                onTapChannels: () {},
                onTapDevices: () {},
                onTapThreats: () {},
                onTapSpeed: () {},
              ),
            );
          }

          final sequence = [
            const Locale('en'),
            const Locale('de'),
            const Locale('tr'),
            const Locale('ku'),
          ];

          for (final loc in sequence) {
            await pumpAppWidget(
              tester,
              buildBento(),
              locale: loc,
              surfaceSize: const Size(360, 780),
            );
            await tester.pump();
            await tester.pump(const Duration(milliseconds: 1200));

            expect(
              tester.takeException(),
              isNull,
              reason: 'Locale ${loc.languageCode} overflowed or threw',
            );
          }
        },
      );
    },
  );

  group('Tier 3: Cross-Feature Combinations - Scanning State Transitions', () {
    testWidgets('Security Scanner: Initial -> Scanning -> Loaded state cycle', (
      tester,
    ) async {
      // 1. Initial State
      await pumpAppWidget(
        tester,
        SecurityCenterBentoHeader(state: SecurityInitial()),
        surfaceSize: const Size(360, 500),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);

      // 2. Loading / Scanning State
      await pumpAppWidget(
        tester,
        SecurityCenterBentoHeader(state: SecurityLoading()),
        surfaceSize: const Size(360, 500),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      final err = tester.takeException();
      if (err is FlutterError) {
        debugPrint('DEBUG DEEP ERROR:\n${err.toStringDeep()}');
      }
      expect(find.text('Checking…'), findsOneWidget);
      expect(err, isNull);

      // 3. Loaded State with secure evaluation
      const loadedState = SecurityLoaded(
        knownNetworks: [],
        trustedNetworkProfiles: [],
        recentEvents: [],
        overallScore: 94,
        scanSummary: SecurityScanSummary(
          totalNetworks: 14,
          openCount: 0,
          wepCount: 0,
          wpsCount: 0,
        ),
      );

      await pumpAppWidget(
        tester,
        const SecurityCenterBentoHeader(state: loadedState),
        surfaceSize: const Size(360, 500),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 1000));
      expect(find.text('Your network looks protected'), findsOneWidget);
      expect(find.text('Security score 94/100 · no alerts'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
      'Call Health Diagnostics: Initial -> Testing -> Success / Failure transition',
      (tester) async {
        final callHealthCubit = _MockCallHealthCubit();
        final pingStabilizerCubit = _MockPingStabilizerCubit();

        when(
          () => pingStabilizerCubit.state,
        ).thenReturn(PingStabilizerState(stats: LiveStats.empty()));

        // Fresh key per state: BlocBuilder reads a mocked cubit's state once
        // at mount, so re-pumping the same tree would keep the first state.
        Widget buildCallHealthCard() {
          return MultiBlocProvider(
            key: UniqueKey(),
            providers: [
              BlocProvider<CallHealthCubit>.value(value: callHealthCubit),
              BlocProvider<PingStabilizerCubit>.value(
                value: pingStabilizerCubit,
              ),
            ],
            child: const SingleChildScrollView(child: CallHealthCard()),
          );
        }

        // 1. Initial State
        when(() => callHealthCubit.state).thenReturn(const CallHealthInitial());
        await pumpAppWidget(
          tester,
          buildCallHealthCard(),
          surfaceSize: const Size(360, 780),
        );
        await tester.pump(const Duration(milliseconds: 100));
        expect(find.byType(FilledButton), findsOneWidget);
        expect(tester.takeException(), isNull);

        // 2. Testing State
        when(() => callHealthCubit.state).thenReturn(const CallHealthTesting());
        await pumpAppWidget(
          tester,
          buildCallHealthCard(),
          surfaceSize: const Size(360, 780),
        );
        await tester.pump(const Duration(milliseconds: 100));
        expect(find.byType(CircularProgressIndicator), findsWidgets);
        expect(tester.takeException(), isNull);

        // 3. Success State
        when(() => callHealthCubit.state).thenReturn(
          CallHealthSuccess(
            CallHealthResult(
              mosScore: 4.2,
              rFactor: 88.0,
              rttMs: 32.0,
              jitterMs: 2.4,
              packetLossPct: 0.1,
              natType: NatType.coneNat,
              testedAt: DateTime.now(),
            ),
          ),
        );
        await pumpAppWidget(
          tester,
          buildCallHealthCard(),
          surfaceSize: const Size(360, 780),
        );
        await tester.pump(const Duration(milliseconds: 100));
        expect(find.text('4.2'), findsOneWidget);
        expect(find.text('32 ms'), findsOneWidget);
        expect(tester.takeException(), isNull);

        // 4. Failure State
        when(() => callHealthCubit.state).thenReturn(
          const CallHealthFailure(
            NetworkFailure(
              'STUN server unreachable (timeout)',
              messageKey: 'failureCallHealth',
            ),
          ),
        );
        await pumpAppWidget(
          tester,
          buildCallHealthCard(),
          surfaceSize: const Size(360, 780),
        );
        await tester.pump(const Duration(milliseconds: 100));
        // The localized sentence, never the raw English detail.
        expect(
          find.textContaining('call quality test could not finish'),
          findsOneWidget,
        );
        expect(find.text('STUN server unreachable (timeout)'), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Speed Test Phase Transitions: Idle -> Download -> Upload -> Done gauge cycle',
      (tester) async {
        const compact = Size(360, 780);

        // Phase 1: Idle
        await pumpAppWidget(
          tester,
          const SpeedDial(
            progress: SpeedTestProgress(phase: SpeedTestPhase.idle),
          ),
          surfaceSize: compact,
        );
        await tester.pump(const Duration(milliseconds: 100));
        expect(find.text('0.0'), findsOneWidget);
        expect(tester.takeException(), isNull);

        // Phase 2: Download active
        await pumpAppWidget(
          tester,
          const SpeedDial(
            progress: SpeedTestProgress(
              phase: SpeedTestPhase.download,
              downloadMbps: 182.5,
            ),
          ),
          surfaceSize: compact,
        );
        await tester.pump();
        await tester.pump(const Duration(seconds: 2));
        expect(find.text('182.5'), findsWidgets);
        expect(tester.takeException(), isNull);

        // Phase 3: Upload active
        await pumpAppWidget(
          tester,
          const SpeedDial(
            progress: SpeedTestProgress(
              phase: SpeedTestPhase.upload,
              downloadMbps: 182.5,
              uploadMbps: 64.2,
            ),
          ),
          surfaceSize: compact,
        );
        await tester.pump();
        await tester.pump(const Duration(seconds: 2));
        final centerUl = find.byWidgetPredicate(
          (w) =>
              w is Text && w.data == '64.2' && (w.style?.fontSize ?? 0) >= 40,
        );
        expect(centerUl, findsOneWidget);
        expect(tester.takeException(), isNull);

        // Phase 4: Done
        await pumpAppWidget(
          tester,
          const SpeedDial(
            progress: SpeedTestProgress(
              phase: SpeedTestPhase.done,
              downloadMbps: 182.5,
              uploadMbps: 64.2,
            ),
          ),
          surfaceSize: compact,
        );
        await tester.pump();
        await tester.pump(const Duration(seconds: 2));
        // The result stays labelled with what it measured.
        expect(find.text('Download'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
