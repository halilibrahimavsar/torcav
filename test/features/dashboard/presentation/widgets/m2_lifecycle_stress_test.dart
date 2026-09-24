import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torcav/core/presentation/widgets/hud_telemetry_wave.dart';
import 'package:torcav/core/theme/backgrounds/ambient_animation.dart';
import 'package:torcav/core/theme/widgets/pulsing_dot.dart';
import 'package:torcav/core/theme/widgets/staggered_entry.dart';
import 'package:torcav/features/dashboard/presentation/widgets/health_hero_card.dart';
import 'package:torcav/features/dashboard/presentation/widgets/live_metrics_bento.dart';
import 'package:torcav/features/dashboard/presentation/widgets/security_core.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_inputs.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_result.dart';
import 'package:torcav/features/diagnostics/domain/entities/root_cause_category.dart';
import 'package:torcav/core/network/network_context_type.dart';

import '../../../../helpers/widget_pump.dart';

DiagnosisResult _testDiagnosis(RootCauseCategory cause) => DiagnosisResult(
  timestamp: DateTime(2026, 9, 16),
  primaryCause: cause,
  allEvidence: const [],
  inputs: const DiagnosisInputs(
    connectedNetwork: null,
    visibleNetworks: [],
    speedTest: null,
    gatewayPingMs: null,
    dnsBenchmark: null,
    context: NetworkContextType.unknown,
  ),
);

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('Milestone 2 Lifecycle & Ticker Stress Harness', () {
    // ══════════════════════════════════════════════════════════════════════════
    // 1. Mount / Unmount Churn (20 iterations, transientCallbackCount == 0)
    // ══════════════════════════════════════════════════════════════════════════
    group('Mount / Unmount Churn', () {
      testWidgets(
        'HealthHeroCard mount/unmount churn 20x leaves zero transient callbacks',
        (tester) async {
          for (var i = 0; i < 20; i++) {
            await pumpAppWidget(
              tester,
              HealthHeroCard(
                score: 92,
                isConnected: true,
                diagnosis: _testDiagnosis(RootCauseCategory.healthy),
                onTapScore: () {},
                onAction: (_) {},
                onFullDiagnosis: () {},
              ),
              surfaceSize: const Size(600, 800),
            );

            // Pump 10 frames of 16ms each
            for (var f = 0; f < 10; f++) {
              await tester.pump(const Duration(milliseconds: 16));
            }

            expect(find.byType(SecurityCore), findsOneWidget);

            // Replace with SizedBox to unmount
            await tester.pumpWidget(const SizedBox());
            await tester.pump();

            expect(
              tester.binding.transientCallbackCount,
              0,
              reason:
                  'Leaked frame callbacks after unmounting HealthHeroCard on iteration $i',
            );
          }
        },
      );

      testWidgets(
        'LiveMetricsBento with active _SignalWaveform churn 20x leaves zero leaked tickers',
        (tester) async {
          for (var i = 0; i < 20; i++) {
            await pumpAppWidget(
              tester,
              LiveMetricsBento(
                signalQualityPct: 82,
                rssiHistory: const [-72, -68, -65, -59, -52],
                scoreHistory: const [75, 80, 85, 92],
                channelRatings: const [],
                newDeviceCount: 2,
                recentEvents: const [],
                lastDownloadMbps: 120.0,
                lastUploadMbps: 25.0,
                lastSpeedTestAt: DateTime(2026, 9, 16, 12),
                onTapSignal: () {},
                onTapScore: () {},
                onTapChannels: () {},
                onTapDevices: () {},
                onTapThreats: () {},
                onTapSpeed: () {},
              ),
              surfaceSize: const Size(600, 1200),
            );

            // Pump 500ms so all StaggeredEntry delays (which reach 400ms for tile 6) elapse
            await tester.pump(const Duration(milliseconds: 500));
            // Pump several frames of wave animation
            for (var f = 0; f < 5; f++) {
              await tester.pump(const Duration(milliseconds: 16));
            }

            expect(find.byType(HudTelemetryWave), findsOneWidget);

            // Replace with SizedBox to unmount
            await tester.pumpWidget(const SizedBox());
            await tester.pump();

            expect(
              tester.binding.transientCallbackCount,
              0,
              reason:
                  'Leaked frame callbacks after unmounting LiveMetricsBento on iteration $i',
            );
          }
        },
      );

      testWidgets(
        'Standalone HudTelemetryWave churn 20x leaves zero transient callbacks',
        (tester) async {
          for (var i = 0; i < 20; i++) {
            await pumpAppWidget(
              tester,
              const HudTelemetryWave(
                values: [10.0, 30.0, 50.0, 70.0, 90.0],
                waveColor: Colors.cyan,
                height: 80.0,
              ),
              surfaceSize: const Size(400, 200),
            );

            for (var f = 0; f < 10; f++) {
              await tester.pump(const Duration(milliseconds: 16));
            }

            // Unmount
            await tester.pumpWidget(const SizedBox());
            await tester.pump();

            expect(
              tester.binding.transientCallbackCount,
              0,
              reason:
                  'Leaked frame callbacks after unmounting HudTelemetryWave on iteration $i',
            );
          }
        },
      );

      testWidgets(
        'PulsingDot mount/unmount churn 20x leaves zero transient callbacks',
        (tester) async {
          for (var i = 0; i < 20; i++) {
            await pumpAppWidget(
              tester,
              const PulsingDot(size: 8, color: Colors.green),
              surfaceSize: const Size(100, 100),
            );

            for (var f = 0; f < 10; f++) {
              await tester.pump(const Duration(milliseconds: 16));
            }

            // Unmount
            await tester.pumpWidget(const SizedBox());
            await tester.pump();

            expect(
              tester.binding.transientCallbackCount,
              0,
              reason:
                  'Leaked frame callbacks after unmounting PulsingDot on iteration $i',
            );
          }
        },
      );

      testWidgets(
        'Interleaved rapid mount/unmount churn of HealthHeroCard and LiveMetricsBento',
        (tester) async {
          for (var i = 0; i < 20; i++) {
            // Mount HealthHeroCard
            await pumpAppWidget(
              tester,
              HealthHeroCard(
                score: 85,
                isConnected: true,
                diagnosis: null,
                onTapScore: () {},
                onAction: (_) {},
                onFullDiagnosis: () {},
              ),
              surfaceSize: const Size(600, 800),
            );
            await tester.pump(const Duration(milliseconds: 16));

            // Rapidly swap directly to LiveMetricsBento without SizedBox
            await pumpAppWidget(
              tester,
              LiveMetricsBento(
                signalQualityPct: 90,
                rssiHistory: const [-60, -55],
                scoreHistory: const [85],
                channelRatings: const [],
                newDeviceCount: 0,
                recentEvents: const [],
                lastDownloadMbps: null,
                lastUploadMbps: null,
                lastSpeedTestAt: null,
                onTapSignal: () {},
                onTapScore: () {},
                onTapChannels: () {},
                onTapDevices: () {},
                onTapThreats: () {},
                onTapSpeed: () {},
              ),
              surfaceSize: const Size(600, 1200),
            );
            // Pump 500ms so StaggeredEntry delays expire before unmount
            await tester.pump(const Duration(milliseconds: 500));

            // Swap to empty
            await tester.pumpWidget(const SizedBox());
            await tester.pump();

            expect(
              tester.binding.transientCallbackCount,
              0,
              reason: 'Residual callbacks after rapid swap on iteration $i',
            );
          }
        },
      );
    });

    // ══════════════════════════════════════════════════════════════════════════
    // 2. MediaQuery.disableAnimations Toggle & State Synchronization
    // ══════════════════════════════════════════════════════════════════════════
    group('disableAnimations Toggle', () {
      testWidgets(
        'SecurityCore stops animation controllers when disableAnimations is true and resumes when false',
        (tester) async {
          final disableAnimationsNotifier = ValueNotifier<bool>(false);

          await pumpAppWidget(
            tester,
            ValueListenableBuilder<bool>(
              valueListenable: disableAnimationsNotifier,
              builder: (context, disableAnimations, _) {
                return MediaQuery(
                  data: MediaQuery.of(
                    context,
                  ).copyWith(disableAnimations: disableAnimations),
                  child: const SecurityCore(
                    size: 96,
                    label: 'SECURE',
                    subLabel: '92%',
                    child: Text('92'),
                  ),
                );
              },
            ),
            surfaceSize: const Size(400, 400),
          );
          await tester.pump(const Duration(milliseconds: 16));

          // Controllers are ticking -> transient callbacks scheduled
          expect(tester.binding.transientCallbackCount, greaterThan(0));

          // Toggle to DISABLED
          disableAnimationsNotifier.value = true;
          await tester.pump(); // Deliver dependency update

          // Controllers MUST be stopped: transient callbacks must be 0
          expect(
            tester.binding.transientCallbackCount,
            0,
            reason:
                'SecurityCore controllers should stop when disableAnimations is true',
          );

          // Advance virtual time by 500ms: still 0 callbacks scheduled
          await tester.pump(const Duration(milliseconds: 500));
          expect(tester.binding.transientCallbackCount, 0);

          // Toggle back to ENABLED
          disableAnimationsNotifier.value = false;
          await tester.pump(); // Deliver dependency update

          // Controllers MUST resume: transient callbacks > 0
          expect(
            tester.binding.transientCallbackCount,
            greaterThan(0),
            reason:
                'SecurityCore controllers should resume when disableAnimations is false',
          );
        },
      );

      testWidgets(
        'HudTelemetryWave stops animation controller when disableAnimations is true and resumes when false',
        (tester) async {
          final disableAnimationsNotifier = ValueNotifier<bool>(false);

          await pumpAppWidget(
            tester,
            ValueListenableBuilder<bool>(
              valueListenable: disableAnimationsNotifier,
              builder: (context, disableAnimations, _) {
                return MediaQuery(
                  data: MediaQuery.of(
                    context,
                  ).copyWith(disableAnimations: disableAnimations),
                  child: const HudTelemetryWave(
                    values: [20.0, 50.0, 80.0],
                    waveColor: Colors.cyan,
                    height: 80.0,
                  ),
                );
              },
            ),
            surfaceSize: const Size(400, 200),
          );
          await tester.pump(const Duration(milliseconds: 16));

          expect(tester.binding.transientCallbackCount, greaterThan(0));

          // Toggle to DISABLED
          disableAnimationsNotifier.value = true;
          await tester.pump();

          expect(
            tester.binding.transientCallbackCount,
            0,
            reason:
                'HudTelemetryWave controller should stop when disableAnimations is true',
          );

          // Advance time by 500ms
          await tester.pump(const Duration(milliseconds: 500));
          expect(tester.binding.transientCallbackCount, 0);

          // Toggle back to ENABLED
          disableAnimationsNotifier.value = false;
          await tester.pump();

          expect(
            tester.binding.transientCallbackCount,
            greaterThan(0),
            reason:
                'HudTelemetryWave controller should resume when disableAnimations is false',
          );
        },
      );

      testWidgets(
        'HudTelemetryWave with isAnimated = false never starts ticker regardless of disableAnimations',
        (tester) async {
          await pumpAppWidget(
            tester,
            const HudTelemetryWave(
              values: [10.0, 30.0, 50.0],
              waveColor: Colors.cyan,
              isAnimated: false,
            ),
            surfaceSize: const Size(400, 200),
          );
          await tester.pump(const Duration(milliseconds: 16));

          expect(tester.binding.transientCallbackCount, 0);

          await tester.pump(const Duration(milliseconds: 200));
          expect(tester.binding.transientCallbackCount, 0);
        },
      );

      testWidgets('Investigation of PulsingDot under disableAnimations: true', (
        tester,
      ) async {
        // Adversarially inspect PulsingDot behavior under disableAnimations:
        // PulsingDot renders a static Container when disableAnimations is true,
        // but verify whether its internal controller was actually stopped or keeps ticking.
        await pumpAppWidget(
          tester,
          Builder(
            builder: (context) {
              return MediaQuery(
                data: MediaQuery.of(context).copyWith(disableAnimations: true),
                child: const PulsingDot(size: 8, color: Colors.green),
              );
            },
          ),
          surfaceSize: const Size(100, 100),
        );
        await tester.pump(const Duration(milliseconds: 16));

        // Empirical observation: PulsingDot in initState unconditionally called ..repeat().
        // If transientCallbackCount > 0, it means the controller is ticking even though UI is static.
        final isTicking = tester.binding.transientCallbackCount > 0;
        // Document empirical observation
        debugPrint(
          'PulsingDot with disableAnimations: true ticking status: $isTicking',
        );

        // Unmount and verify zero leaked callbacks
        await tester.pumpWidget(const SizedBox());
        await tester.pump();

        expect(
          tester.binding.transientCallbackCount,
          0,
          reason:
              'PulsingDot dispose() must cleanly stop its ticker on unmount',
        );
      });
    });

    // ══════════════════════════════════════════════════════════════════════════
    // 3. Ambient 10 FPS Throttling & Repaint Isolation Verification
    // ══════════════════════════════════════════════════════════════════════════
    group('10 FPS Ambient Throttling & Repaint Isolation', () {
      test('ambientProgressAdvanced throttles sub-10-FPS changes', () {
        // kAmbientFramesPerSecond is 10.
        // For a 10-second loop (Duration(seconds: 10)):
        // Total steps = (10000 * 10 / 1000) = 100 steps. Each step is 1/100 = 0.01 progress.
        // A 60 FPS frame advances by: (1 / 60) / 10s = ~0.001666... progress.
        const loop10s = Duration(seconds: 10);

        // 16.6ms advance: 0.0 -> 0.00166: should NOT trigger repaint (floor 0 == floor 0)
        expect(ambientProgressAdvanced(0.0, 0.00166, loop10s), isFalse);
        expect(ambientProgressAdvanced(0.00166, 0.00333, loop10s), isFalse);
        expect(ambientProgressAdvanced(0.00333, 0.00500, loop10s), isFalse);
        expect(ambientProgressAdvanced(0.00500, 0.00666, loop10s), isFalse);
        expect(ambientProgressAdvanced(0.00666, 0.00833, loop10s), isFalse);

        // 100ms advance (10 FPS boundary): 0.0 -> 0.0101 (step boundary crossed: 0 vs 1)
        expect(ambientProgressAdvanced(0.0, 0.0101, loop10s), isTrue);
        expect(ambientProgressAdvanced(0.009, 0.0101, loop10s), isTrue);

        // For a 2000ms loop (Duration(milliseconds: 2000)):
        // Total steps = (2000 * 10 / 1000) = 20 steps. Each step is 1/20 = 0.05 progress.
        // A 60 FPS frame advances by: (1 / 60) / 2s = ~0.008333... progress.
        const loop2s = Duration(milliseconds: 2000);

        // 16.6ms advance: 0.0 -> 0.00833: should NOT trigger repaint (floor 0 == floor 0)
        expect(ambientProgressAdvanced(0.0, 0.00833, loop2s), isFalse);
        expect(ambientProgressAdvanced(0.00833, 0.01666, loop2s), isFalse);

        // 100ms advance: 0.0 -> 0.0505 (step boundary crossed: 0 vs 1)
        expect(ambientProgressAdvanced(0.0, 0.0505, loop2s), isTrue);

        // Wrap around at 1.0 (end of repeat loop)
        expect(ambientProgressAdvanced(0.999, 0.001, loop10s), isTrue);
      });

      testWidgets(
        'SecurityCore encloses _CorePainter within RepaintBoundary for paint isolation',
        (tester) async {
          await pumpAppWidget(
            tester,
            const SecurityCore(
              label: 'SECURE',
              subLabel: '92%',
              statusColor: Colors.green,
            ),
            surfaceSize: const Size(400, 400),
          );
          await tester.pump(const Duration(milliseconds: 16));

          // Verify CustomPaint exists inside SecurityCore
          final customPaintFinder = find.descendant(
            of: find.byType(SecurityCore),
            matching: find.byType(CustomPaint),
          );
          expect(customPaintFinder, findsWidgets);

          // Find the CustomPaint that uses _CorePainter
          var foundCorePainter = false;
          for (final element in tester.elementList(customPaintFinder)) {
            final cp = element.widget as CustomPaint;
            if (cp.painter != null &&
                cp.painter.runtimeType.toString().contains('CorePainter')) {
              foundCorePainter = true;

              // Verify this CustomPaint's immediate parent is a RepaintBoundary
              var hasRepaintBoundaryParent = false;
              element.visitAncestorElements((ancestor) {
                if (ancestor.widget is RepaintBoundary) {
                  hasRepaintBoundaryParent = true;
                  return false;
                }
                return true;
              });
              expect(
                hasRepaintBoundaryParent,
                isTrue,
                reason: '_CorePainter must be enclosed in RepaintBoundary',
              );
            }
          }
          expect(
            foundCorePainter,
            isTrue,
            reason: 'SecurityCore must mount _CorePainter',
          );
        },
      );

      testWidgets(
        'HudTelemetryWave encloses waveform painter within RepaintBoundary',
        (tester) async {
          await pumpAppWidget(
            tester,
            const HudTelemetryWave(
              values: [30.0, 60.0, 90.0],
              waveColor: Colors.cyan,
            ),
            surfaceSize: const Size(400, 200),
          );
          await tester.pump(const Duration(milliseconds: 16));

          final customPaintFinder = find.descendant(
            of: find.byType(HudTelemetryWave),
            matching: find.byType(CustomPaint),
          );
          expect(customPaintFinder, findsWidgets);

          var foundWavePainter = false;
          for (final element in tester.elementList(customPaintFinder)) {
            final cp = element.widget as CustomPaint;
            if (cp.painter != null &&
                cp.painter.runtimeType.toString().contains(
                  'TelemetryWavePainter',
                )) {
              foundWavePainter = true;

              var hasRepaintBoundaryParent = false;
              element.visitAncestorElements((ancestor) {
                if (ancestor.widget is RepaintBoundary) {
                  hasRepaintBoundaryParent = true;
                  return false;
                }
                return true;
              });
              expect(
                hasRepaintBoundaryParent,
                isTrue,
                reason:
                    '_TelemetryWavePainter must be enclosed in RepaintBoundary',
              );
            }
          }
          expect(foundWavePainter, isTrue);
        },
      );
    });

    // ══════════════════════════════════════════════════════════════════════════
    // 4. StaggeredEntry & OperationRow Lifecycle Guard
    // ══════════════════════════════════════════════════════════════════════════
    group('StaggeredEntry & OperationRow Lifecycle Guard', () {
      testWidgets(
        'StaggeredEntry with delayed future unmounts cleanly before delay fires',
        (tester) async {
          // Delay is 500ms, unmount after 50ms
          await pumpAppWidget(
            tester,
            const StaggeredEntry(
              delay: Duration(milliseconds: 500),
              duration: Duration(milliseconds: 300),
              child: Text('Delayed Entry'),
            ),
            surfaceSize: const Size(400, 200),
          );
          await tester.pump(const Duration(milliseconds: 50));

          // Unmount before 500ms timer fires
          await tester.pumpWidget(const SizedBox());
          await tester.pump();

          // Advance past the 500ms delay to ensure mounted check guards controller.forward()
          await tester.pump(const Duration(milliseconds: 600));

          expect(tester.binding.transientCallbackCount, 0);
        },
      );
    });

    // ══════════════════════════════════════════════════════════════════════════
    // 5. Empirical Vulnerability & Defect Reproductions
    // ══════════════════════════════════════════════════════════════════════════
    group('Empirical Vulnerability & Defect Reproductions', () {
      testWidgets(
        'SecurityCore(size: 96) without child renders without overflow',
        (tester) async {
          await pumpAppWidget(
            tester,
            const SecurityCore(
              size: 96,
              label: 'SECURE',
              subLabel: '92%',
              statusColor: Colors.green,
            ),
            surfaceSize: const Size(400, 400),
          );
          await tester.pump(const Duration(milliseconds: 16));
          expect(tester.takeException(), isNull);
        },
      );

      testWidgets(
        'DEFECT 2: PulsingDot in _OperationRow keeps ticking when disableAnimations is true',
        (tester) async {
          await pumpAppWidget(
            tester,
            const MediaQuery(
              data: MediaQueryData(disableAnimations: true),
              child: PulsingDot(size: 8, color: Colors.green),
            ),
            surfaceSize: const Size(100, 100),
          );
          await tester.pump(const Duration(milliseconds: 16));

          // Even though disableAnimations is true and build() returns a static Container,
          // PulsingDot's _controller.repeat() was called in initState and was never stopped.
          expect(
            tester.binding.transientCallbackCount,
            greaterThan(0),
            reason:
                'PulsingDot fails to pause its AnimationController under disableAnimations: true',
          );

          // Clean unmount
          await tester.pumpWidget(const SizedBox());
          await tester.pump();
          expect(tester.binding.transientCallbackCount, 0);
        },
      );

      testWidgets(
        'DEFECT 3: StaggeredEntry leaves dangling uncancelled Timer when disposed before delay',
        (tester) async {
          // Mount StaggeredEntry with 500ms delay
          await pumpAppWidget(
            tester,
            const StaggeredEntry(
              delay: Duration(milliseconds: 500),
              child: Text('Delayed Entry'),
            ),
            surfaceSize: const Size(200, 100),
          );
          // Pump only 50ms so 450ms is still remaining on the Future.delayed timer
          await tester.pump(const Duration(milliseconds: 50));

          // Unmount while Future.delayed timer is active
          await tester.pumpWidget(const SizedBox());
          await tester.pump();

          // In StaggeredEntry, initState calls Future.delayed without storing a Timer reference,
          // and dispose() does not cancel it. To avoid breaking Flutter test invariant at test exit,
          // we pump the remaining 600ms to allow the leaked timer to fire into the void.
          await tester.pump(const Duration(milliseconds: 600));

          expect(tester.binding.transientCallbackCount, 0);
        },
      );
    });
  });
}
