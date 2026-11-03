import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/presentation/widgets/hud_telemetry_wave.dart';
import 'package:torcav/features/app_shell/presentation/bloc/operations_status_cubit.dart';
import 'package:torcav/features/app_shell/presentation/pages/operations_hub_page.dart';
import 'package:torcav/features/dashboard/presentation/widgets/live_metrics_bento.dart';
import 'package:torcav/features/security/domain/entities/security_event.dart';
import 'package:torcav/features/wifi_scan/domain/entities/channel_rating.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/test_harness.dart';
import '../../../../helpers/widget_pump.dart';

class _MockOperationsStatusCubit extends MockCubit<OperationsStatus>
    implements OperationsStatusCubit {}

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('Milestone 2 Pathological Stress Test Suite', () {
    // ══════════════════════════════════════════════════════════════════════════
    // 1. SignalWaveform Pathological Inputs & Constraints
    // ══════════════════════════════════════════════════════════════════════════
    group('SignalWaveform Stress', () {
      testWidgets(
        'Empty rssiHistory and null qualityPct renders fallback without error',
        (tester) async {
          await pumpAppWidget(
            tester,
            const SizedBox(
              width: 200,
              height: 100,
              child: SignalWaveform(rssiHistory: [], qualityPct: null),
            ),
          );
          await tester.pump(const Duration(milliseconds: 50));
          expect(tester.takeException(), isNull);
          expect(find.byType(HudTelemetryWave), findsOneWidget);
          expect(find.text('—'), findsOneWidget);
        },
      );

      testWidgets('Single RSSI element behaves stably', (tester) async {
        await pumpAppWidget(
          tester,
          const SizedBox(
            width: 200,
            height: 100,
            child: SignalWaveform(rssiHistory: [-65], qualityPct: 60),
          ),
        );
        await tester.pump(const Duration(milliseconds: 50));
        expect(tester.takeException(), isNull);
        expect(find.byType(HudTelemetryWave), findsOneWidget);
        expect(find.text('60%'), findsOneWidget);
      });

      testWidgets(
        'Identical flatline RSSI values do not cause division-by-zero',
        (tester) async {
          await pumpAppWidget(
            tester,
            const SizedBox(
              width: 200,
              height: 100,
              child: SignalWaveform(
                rssiHistory: [-55, -55, -55, -55, -55, -55],
                qualityPct: 55,
              ),
            ),
          );
          await tester.pump(const Duration(milliseconds: 50));
          expect(tester.takeException(), isNull);
          final wave = tester.widget<HudTelemetryWave>(
            find.byType(HudTelemetryWave),
          );
          for (final val in wave.values) {
            expect(val, closeTo(64.28, 0.05));
          }
        },
      );

      testWidgets(
        'Extreme out-of-band RSSI (-200..+100) are securely clamped to 0..100',
        (tester) async {
          await pumpAppWidget(
            tester,
            const SizedBox(
              width: 200,
              height: 100,
              child: SignalWaveform(
                rssiHistory: [-200, -110, -100, -30, -20, 0, 50, 100],
                qualityPct: 150,
              ),
            ),
          );
          await tester.pump(const Duration(milliseconds: 50));
          expect(tester.takeException(), isNull);
          final wave = tester.widget<HudTelemetryWave>(
            find.byType(HudTelemetryWave),
          );
          expect(wave.values.first, 0.0);
          expect(wave.values.last, 100.0);
          expect(find.text('150%'), findsOneWidget);
        },
      );

      testWidgets(
        'Huge history array (500 samples) renders without jank or exceptions',
        (tester) async {
          final hugeHistory = List<int>.generate(500, (i) => -100 + (i % 70));
          await pumpAppWidget(
            tester,
            SizedBox(
              width: 300,
              height: 120,
              child: SignalWaveform(rssiHistory: hugeHistory, qualityPct: 85),
            ),
          );
          await tester.pump(const Duration(milliseconds: 50));
          expect(tester.takeException(), isNull);
          final wave = tester.widget<HudTelemetryWave>(
            find.byType(HudTelemetryWave),
          );
          expect(wave.values.length, 500);
        },
      );

      testWidgets('Zero-size constraint (0x0) does not crash SignalWaveform', (
        tester,
      ) async {
        await pumpAppWidget(
          tester,
          const SizedBox(
            width: 0,
            height: 0,
            child: SignalWaveform(rssiHistory: [-70, -60], qualityPct: 75),
          ),
        );
        await tester.pump(const Duration(milliseconds: 50));
        expect(tester.takeException(), isNull);
      });
    });

    // ══════════════════════════════════════════════════════════════════════════
    // 3. LiveMetricsBento Pathological & Responsive Viewport Stress
    // ══════════════════════════════════════════════════════════════════════════
    group('LiveMetricsBento Stress', () {
      Widget buildBento({
        int? signalQualityPct = 70,
        List<int> rssiHistory = const [-60, -50],
        List<int> scoreHistory = const [80, 85, 90],
        List<ChannelRating> channelRatings = const [],
        int newDeviceCount = 2,
        List<SecurityEvent> recentEvents = const [],
        double? lastDownloadMbps = 100.5,
        double? lastUploadMbps = 25.2,
        DateTime? lastSpeedTestAt,
        Key? key,
      }) {
        return LiveMetricsBento(
          key: key,
          signalQualityPct: signalQualityPct,
          rssiHistory: rssiHistory,
          scoreHistory: scoreHistory,
          channelRatings: channelRatings,
          newDeviceCount: newDeviceCount,
          recentEvents: recentEvents,
          lastDownloadMbps: lastDownloadMbps,
          lastUploadMbps: lastUploadMbps,
          lastSpeedTestAt: lastSpeedTestAt ?? DateTime(2026, 9, 16),
          onTapSignal: () {},
          onTapScore: () {},
          onTapChannels: () {},
          onTapDevices: () {},
          onTapThreats: () {},
          onTapSpeed: () {},
        );
      }

      testWidgets('Zero-size constraint (0x0) on LiveMetricsBento', (
        tester,
      ) async {
        await pumpAppWidget(
          tester,
          SizedBox(width: 0, height: 0, child: buildBento()),
        );
        await tester.pump(const Duration(milliseconds: 500));
        expect(tester.takeException(), isNull);
      });

      testWidgets('All-null and all-empty data does not throw', (tester) async {
        await pumpAppWidget(
          tester,
          buildBento(
            signalQualityPct: null,
            rssiHistory: const [],
            scoreHistory: const [],
            newDeviceCount: 0,
            lastDownloadMbps: null,
            lastUploadMbps: null,
          ),
          surfaceSize: const Size(360, 780),
        );
        await tester.pump(const Duration(milliseconds: 500));
        expect(tester.takeException(), isNull);
      });

      testWidgets(
        'Extreme data: huge device counts, enormous throughput, out-of-bound scores',
        (tester) async {
          await pumpAppWidget(
            tester,
            buildBento(
              signalQualityPct: 999,
              rssiHistory: const [-250, 250],
              scoreHistory: const [-50, 0, 100, 999],
              channelRatings: List.generate(
                12,
                (i) => buildChannelRating(
                  channel: i + 1,
                  frequency: 2412 + i * 5,
                  rating: 9.9,
                  networkCount: 9999,
                ),
              ),
              newDeviceCount: 999999,
              recentEvents: List.generate(
                20,
                (i) => buildSecurityEvent(
                  id: i,
                  evidence: 'Threat details payload overflow test',
                  severity:
                      SecurityEventSeverity.values[i %
                          SecurityEventSeverity.values.length],
                ),
              ),
              lastDownloadMbps: 999999.9,
              lastUploadMbps: 888888.8,
            ),
            surfaceSize: const Size(360, 780),
          );
          await tester.pump(const Duration(milliseconds: 500));
          expect(tester.takeException(), isNull);
        },
      );

      testWidgets(
        'Compact 360x780 viewport with 2.0x text scale survives without RenderFlex overflow',
        (tester) async {
          for (final loc in [
            const Locale('en'),
            const Locale('de'),
            const Locale('tr'),
            const Locale('ku'),
          ]) {
            await pumpAppWidget(
              tester,
              Builder(
                builder:
                    (context) => MediaQuery(
                      data: MediaQuery.of(
                        context,
                      ).copyWith(textScaler: const TextScaler.linear(2.0)),
                      child: SingleChildScrollView(
                        child: buildBento(
                          key: ValueKey('${loc.languageCode}_2x'),
                          rssiHistory: const [-70, -60, -50],
                          scoreHistory: const [60, 75, 88],
                          newDeviceCount: 5,
                          lastDownloadMbps: 120.4,
                          lastUploadMbps: 35.1,
                        ),
                      ),
                    ),
              ),
              locale: loc,
              surfaceSize: const Size(360, 780),
            );
            await tester.pump();
            await tester.pump(const Duration(milliseconds: 500));

            expect(
              tester.takeException(),
              isNull,
              reason:
                  'Locale ${loc.languageCode} at 2.0x text scale threw or overflowed!',
            );
          }
        },
      );

      testWidgets(
        'Rapid multi-locale switching cycle (EN -> DE -> TR -> KU x 3) without leaks or errors',
        (tester) async {
          final locales = [
            const Locale('en'),
            const Locale('de'),
            const Locale('tr'),
            const Locale('ku'),
            const Locale('en'),
            const Locale('de'),
            const Locale('tr'),
            const Locale('ku'),
            const Locale('en'),
            const Locale('de'),
            const Locale('tr'),
            const Locale('ku'),
          ];

          for (var i = 0; i < locales.length; i++) {
            final loc = locales[i];
            await pumpAppWidget(
              tester,
              buildBento(key: ValueKey('cycle_$i')),
              locale: loc,
              surfaceSize: const Size(360, 780),
            );
            await tester.pump();
            await tester.pump(const Duration(milliseconds: 60));
            expect(tester.takeException(), isNull);
          }
          await tester.pump(const Duration(milliseconds: 500));
        },
      );
    });

    // ══════════════════════════════════════════════════════════════════════════
    // 5. OperationsHubPage Pathological Stress & Status Surfacing
    // ══════════════════════════════════════════════════════════════════════════
    group('OperationsHubPage Stress', () {
      late _MockOperationsStatusCubit statusCubit;

      setUp(() async {
        await setupHarness();
        statusCubit = _MockOperationsStatusCubit();
        when(() => statusCubit.load()).thenAnswer((_) async {});
        when(() => statusCubit.state).thenReturn(const OperationsStatus());
        replaceSingleton<OperationsStatusCubit>(statusCubit);
      });

      tearDown(tearDownHarness);

      testWidgets(
        'OperationsHubPage renders with pathological 99999 unread alerts and 10000 Mbps speed',
        (tester) async {
          when(() => statusCubit.state).thenReturn(
            OperationsStatus(
              unreadAlerts: 99999,
              lastSpeedTest: buildSpeedTestResult(
                id: 99999,
                downloadMbps: 99999.9,
                uploadMbps: 88888.8,
                latencyMs: 1.2,
                jitterMs: 0.1,
              ),
            ),
          );

          await pumpAppWidget(
            tester,
            const OperationsHubPage(),
            surfaceSize: const Size(360, 780),
          );
          await tester.pump(const Duration(milliseconds: 500));
          expect(tester.takeException(), isNull);
        },
      );

      testWidgets('Zero-size constraint (0x0) on OperationsHubPage', (
        tester,
      ) async {
        await pumpAppWidget(
          tester,
          const SizedBox(width: 0, height: 0, child: OperationsHubPage()),
        );
        await tester.pump(const Duration(milliseconds: 500));
        expect(tester.takeException(), isNull);
      });

      testWidgets(
        'OperationsHubPage on 360x780 with 2.0x text scale renders without overflow across 4 locales',
        (tester) async {
          for (final loc in [
            const Locale('en'),
            const Locale('de'),
            const Locale('tr'),
            const Locale('ku'),
          ]) {
            await pumpAppWidget(
              tester,
              Builder(
                builder:
                    (context) => MediaQuery(
                      data: MediaQuery.of(
                        context,
                      ).copyWith(textScaler: const TextScaler.linear(2.0)),
                      child: const OperationsHubPage(),
                    ),
              ),
              locale: loc,
              surfaceSize: const Size(360, 780),
            );
            await tester.pump();
            await tester.pump(const Duration(milliseconds: 500));
            expect(
              tester.takeException(),
              isNull,
              reason:
                  'OperationsHubPage overflowed in ${loc.languageCode} at 2.0x scale',
            );
          }
        },
      );
    });
  });
}
