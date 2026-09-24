import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torcav/core/presentation/widgets/hud_telemetry_wave.dart';

import '../../../helpers/widget_pump.dart';

void main() {
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('HudTelemetryWave — Ticker Lifecycle & Leak Stress Tests', () {
    testWidgets(
      'mounts, pumps multiple 60fps frames, unmounts cleanly with zero active tickers',
      (tester) async {
        await pumpAppWidget(
          tester,
          const HudTelemetryWave(
            values: [10.0, 25.0, 40.0, 15.0, 60.0],
            waveColor: Color(0xFF00F5FF),
          ),
        );

        // Simulate 10 successive 60fps frames (16.6ms each)
        for (var i = 0; i < 10; i++) {
          await tester.pump(const Duration(milliseconds: 16));
        }
        expect(tester.takeException(), isNull);

        // Unmount widget tree by replacing home with an empty container
        await tester.pumpWidget(const SizedBox());
        await tester.pump();

        // Assert all transient frame callbacks and active tickers are purged
        expect(tester.binding.transientCallbackCount, 0);
        expect(tester.binding.hasScheduledFrame, isFalse);

        // Advance simulated time to ensure no orphan timer fires
        await tester.pump(const Duration(seconds: 5));
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'mid-animation unmount at 50% cycle cleans up controller and ticker',
      (tester) async {
        const duration = Duration(milliseconds: 2000);
        await pumpAppWidget(
          tester,
          const HudTelemetryWave(
            values: [5.0, 15.0, 25.0],
            waveColor: Color(0xFF39FF14),
            animationDuration: duration,
          ),
        );

        // Pump to exact half duration
        await tester.pump(const Duration(milliseconds: 1000));
        expect(tester.takeException(), isNull);

        // Immediate unmount mid-cycle
        await tester.pumpWidget(const SizedBox());
        await tester.pump();

        expect(tester.binding.transientCallbackCount, 0);
        expect(tester.binding.hasScheduledFrame, isFalse);
      },
    );

    testWidgets(
      'rapid mount-and-unmount churn stress test leaves zero ticker leaks',
      (tester) async {
        for (var cycle = 0; cycle < 15; cycle++) {
          await pumpAppWidget(
            tester,
            HudTelemetryWave(
              values: [cycle.toDouble(), (cycle * 2).toDouble(), 50.0],
              waveColor: const Color(0xFF00F5FF),
            ),
          );
          // Pump 1 or 2 frames
          await tester.pump(const Duration(milliseconds: 16));
          if (cycle.isEven) {
            await tester.pump(const Duration(milliseconds: 32));
          }

          // Unmount
          await tester.pumpWidget(const SizedBox());
          await tester.pump();

          expect(
            tester.binding.transientCallbackCount,
            0,
            reason: 'Active ticker leaked at cycle $cycle',
          );
        }

        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'multiple concurrent HudTelemetryWave widgets dispose cleanly in partial and full unmount',
      (tester) async {
        Widget buildMultiWave({required bool showSecond}) {
          return Column(
            children: [
              const HudTelemetryWave(
                values: [10.0, 20.0],
                waveColor: Color(0xFF00F5FF),
              ),
              if (showSecond)
                const HudTelemetryWave(
                  values: [30.0, 40.0],
                  waveColor: Color(0xFFFF6E27),
                ),
              const HudTelemetryWave(
                values: [50.0, 60.0],
                waveColor: Color(0xFF39FF14),
              ),
            ],
          );
        }

        await pumpAppWidget(tester, buildMultiWave(showSecond: true));
        for (var i = 0; i < 5; i++) {
          await tester.pump(const Duration(milliseconds: 16));
        }

        // Partial unmount (remove the middle wave)
        await pumpAppWidget(tester, buildMultiWave(showSecond: false));
        for (var i = 0; i < 5; i++) {
          await tester.pump(const Duration(milliseconds: 16));
        }

        // Full unmount
        await tester.pumpWidget(const SizedBox());
        await tester.pump();

        expect(tester.binding.transientCallbackCount, 0);
        expect(tester.binding.hasScheduledFrame, isFalse);
        expect(tester.takeException(), isNull);
      },
    );
  });

  group('HudTelemetryWave — Reduced Motion Accessibility & Ticker Suppression', () {
    testWidgets(
      'disableAnimations suppresses AnimatedBuilder and avoids scheduling tickers',
      (tester) async {
        await tester.pumpWidget(
          const MediaQuery(
            data: MediaQueryData(disableAnimations: true),
            child: MaterialApp(
              home: Scaffold(
                body: HudTelemetryWave(
                  values: [10.0, 20.0, 30.0],
                  waveColor: Color(0xFF00F5FF),
                ),
              ),
            ),
          ),
        );

        // Under disableAnimations, AnimatedBuilder should NOT be in the tree
        final animatedBuilders = find.descendant(
          of: find.byType(HudTelemetryWave),
          matching: find.byType(AnimatedBuilder),
        );
        expect(animatedBuilders, findsNothing);

        // No tickers should be active
        expect(tester.binding.transientCallbackCount, 0);

        // Pumping with duration should not trigger continuous frames
        await tester.pump(const Duration(milliseconds: 200));
        expect(tester.binding.transientCallbackCount, 0);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'dynamically transitions from active animation to paused when disableAnimations toggles',
      (tester) async {
        Widget buildHost({required bool disableAnimations}) {
          return MediaQuery(
            data: MediaQueryData(disableAnimations: disableAnimations),
            child: const MaterialApp(
              home: Scaffold(
                body: HudTelemetryWave(
                  values: [10.0, 20.0, 30.0],
                  waveColor: Color(0xFF00F5FF),
                ),
              ),
            ),
          );
        }

        // 1. Initially animations are enabled
        await tester.pumpWidget(buildHost(disableAnimations: false));
        await tester.pump(const Duration(milliseconds: 50));

        final animatedBuilders = find.descendant(
          of: find.byType(HudTelemetryWave),
          matching: find.byType(AnimatedBuilder),
        );
        expect(animatedBuilders, findsOneWidget);

        // 2. Accessibility reduced motion toggled ON
        await tester.pumpWidget(buildHost(disableAnimations: true));
        await tester.pump();

        expect(
          find.descendant(
            of: find.byType(HudTelemetryWave),
            matching: find.byType(AnimatedBuilder),
          ),
          findsNothing,
        );
        expect(tester.binding.transientCallbackCount, 0);

        // 3. Accessibility reduced motion toggled back OFF
        await tester.pumpWidget(buildHost(disableAnimations: false));
        await tester.pump();

        expect(
          find.descendant(
            of: find.byType(HudTelemetryWave),
            matching: find.byType(AnimatedBuilder),
          ),
          findsOneWidget,
        );

        // Clean unmount
        await tester.pumpWidget(const SizedBox());
        await tester.pump();
        expect(tester.binding.transientCallbackCount, 0);
      },
    );

    testWidgets(
      'explicit isAnimated: false produces identical static non-ticking behavior',
      (tester) async {
        await pumpAppWidget(
          tester,
          const HudTelemetryWave(
            values: [10.0, 20.0, 30.0],
            waveColor: Color(0xFF00F5FF),
            isAnimated: false,
          ),
        );

        expect(
          find.descendant(
            of: find.byType(HudTelemetryWave),
            matching: find.byType(AnimatedBuilder),
          ),
          findsNothing,
        );
        expect(tester.binding.transientCallbackCount, 0);

        await tester.pump(const Duration(milliseconds: 500));
        expect(tester.binding.transientCallbackCount, 0);
      },
    );
  });

  group(
    'HudTelemetryWave — shouldRepaint Caching & Repaint Boundary Isolation',
    () {
      testWidgets(
        'CustomPaint is wrapped with RepaintBoundary for rendering isolation',
        (tester) async {
          await pumpAppWidget(
            tester,
            const HudTelemetryWave(
              values: [10.0, 20.0, 30.0],
              waveColor: Color(0xFF00F5FF),
              isAnimated: false,
            ),
          );

          final repaintBoundary = find.descendant(
            of: find.byType(HudTelemetryWave),
            matching: find.byType(RepaintBoundary),
          );
          expect(repaintBoundary, findsOneWidget);

          final customPaint = find.descendant(
            of: repaintBoundary,
            matching: find.byType(CustomPaint),
          );
          expect(customPaint, findsOneWidget);
        },
      );

      testWidgets(
        'shouldRepaint returns false when re-pumped with identical inputs',
        (tester) async {
          await pumpAppWidget(
            tester,
            const HudTelemetryWave(
              values: [10.0, 20.0, 30.0],
              waveColor: Color(0xFF00F5FF),
              isAnimated: false,
            ),
          );

          final firstCustomPaint = tester.widget<CustomPaint>(
            find
                .descendant(
                  of: find.byType(HudTelemetryWave),
                  matching: find.byType(CustomPaint),
                )
                .first,
          );
          final painter1 = firstCustomPaint.painter!;

          // Re-pump with identical values and configuration
          await pumpAppWidget(
            tester,
            const HudTelemetryWave(
              values: [10.0, 20.0, 30.0],
              waveColor: Color(0xFF00F5FF),
              isAnimated: false,
            ),
          );

          final secondCustomPaint = tester.widget<CustomPaint>(
            find
                .descendant(
                  of: find.byType(HudTelemetryWave),
                  matching: find.byType(CustomPaint),
                )
                .first,
          );
          final painter2 = secondCustomPaint.painter!;

          expect(
            painter2.shouldRepaint(painter1),
            isFalse,
            reason: 'Painter should not repaint when inputs have not changed',
          );
        },
      );

      testWidgets(
        'shouldRepaint returns false when values list is new instance with same elements',
        (tester) async {
          await pumpAppWidget(
            tester,
            HudTelemetryWave(
              values: List<double>.unmodifiable([15.0, 25.0, 35.0]),
              waveColor: const Color(0xFF00F5FF),
              isAnimated: false,
            ),
          );

          final firstPainter =
              tester
                  .widget<CustomPaint>(
                    find
                        .descendant(
                          of: find.byType(HudTelemetryWave),
                          matching: find.byType(CustomPaint),
                        )
                        .first,
                  )
                  .painter!;

          // Re-pump with a newly allocated list instance containing identical elements
          await pumpAppWidget(
            tester,
            HudTelemetryWave(
              values: List<double>.from([15.0, 25.0, 35.0]),
              waveColor: const Color(0xFF00F5FF),
              isAnimated: false,
            ),
          );

          final secondPainter =
              tester
                  .widget<CustomPaint>(
                    find
                        .descendant(
                          of: find.byType(HudTelemetryWave),
                          matching: find.byType(CustomPaint),
                        )
                        .first,
                  )
                  .painter!;

          expect(
            secondPainter.shouldRepaint(firstPainter),
            isFalse,
            reason:
                'Value equality on values list must prevent redundant repaint',
          );
        },
      );

      testWidgets('shouldRepaint returns true when any visual input changes', (
        tester,
      ) async {
        Future<CustomPainter> pumpAndGetPainter(HudTelemetryWave widget) async {
          await pumpAppWidget(tester, widget);
          return tester
              .widget<CustomPaint>(
                find
                    .descendant(
                      of: find.byType(HudTelemetryWave),
                      matching: find.byType(CustomPaint),
                    )
                    .first,
              )
              .painter!;
        }

        const baselineWidget = HudTelemetryWave(
          values: [10.0, 20.0, 30.0],
          waveColor: Color(0xFF00F5FF),
          minValue: 0.0,
          maxValue: 100.0,
          isAnimated: false,
        );

        final baselinePainter = await pumpAndGetPainter(baselineWidget);

        // 1. values element changed
        final diffValues = await pumpAndGetPainter(
          const HudTelemetryWave(
            values: [10.0, 25.0, 30.0],
            waveColor: Color(0xFF00F5FF),
            minValue: 0.0,
            maxValue: 100.0,
            isAnimated: false,
          ),
        );
        expect(diffValues.shouldRepaint(baselinePainter), isTrue);

        // 2. values length changed
        final diffLength = await pumpAndGetPainter(
          const HudTelemetryWave(
            values: [10.0, 20.0],
            waveColor: Color(0xFF00F5FF),
            minValue: 0.0,
            maxValue: 100.0,
            isAnimated: false,
          ),
        );
        expect(diffLength.shouldRepaint(baselinePainter), isTrue);

        // 3. waveColor changed
        final diffColor = await pumpAndGetPainter(
          const HudTelemetryWave(
            values: [10.0, 20.0, 30.0],
            waveColor: Color(0xFFFF5C7A),
            minValue: 0.0,
            maxValue: 100.0,
            isAnimated: false,
          ),
        );
        expect(diffColor.shouldRepaint(baselinePainter), isTrue);

        // 4. strokeWidth changed
        final diffStroke = await pumpAndGetPainter(
          const HudTelemetryWave(
            values: [10.0, 20.0, 30.0],
            waveColor: Color(0xFF00F5FF),
            strokeWidth: 4.0,
            minValue: 0.0,
            maxValue: 100.0,
            isAnimated: false,
          ),
        );
        expect(diffStroke.shouldRepaint(baselinePainter), isTrue);

        // 5. glowIntensity changed
        final diffGlow = await pumpAndGetPainter(
          const HudTelemetryWave(
            values: [10.0, 20.0, 30.0],
            waveColor: Color(0xFF00F5FF),
            glowIntensity: 0.5,
            minValue: 0.0,
            maxValue: 100.0,
            isAnimated: false,
          ),
        );
        expect(diffGlow.shouldRepaint(baselinePainter), isTrue);

        // 6. showFill changed
        final diffFill = await pumpAndGetPainter(
          const HudTelemetryWave(
            values: [10.0, 20.0, 30.0],
            waveColor: Color(0xFF00F5FF),
            showFill: false,
            minValue: 0.0,
            maxValue: 100.0,
            isAnimated: false,
          ),
        );
        expect(diffFill.shouldRepaint(baselinePainter), isTrue);

        // 7. showGlow changed
        final diffShowGlow = await pumpAndGetPainter(
          const HudTelemetryWave(
            values: [10.0, 20.0, 30.0],
            waveColor: Color(0xFF00F5FF),
            showGlow: false,
            minValue: 0.0,
            maxValue: 100.0,
            isAnimated: false,
          ),
        );
        expect(diffShowGlow.shouldRepaint(baselinePainter), isTrue);

        // 8. showGrid changed
        final diffGrid = await pumpAndGetPainter(
          const HudTelemetryWave(
            values: [10.0, 20.0, 30.0],
            waveColor: Color(0xFF00F5FF),
            showGrid: false,
            minValue: 0.0,
            maxValue: 100.0,
            isAnimated: false,
          ),
        );
        expect(diffGrid.shouldRepaint(baselinePainter), isTrue);

        // 9. showLeadDot changed
        final diffLead = await pumpAndGetPainter(
          const HudTelemetryWave(
            values: [10.0, 20.0, 30.0],
            waveColor: Color(0xFF00F5FF),
            showLeadDot: false,
            minValue: 0.0,
            maxValue: 100.0,
            isAnimated: false,
          ),
        );
        expect(diffLead.shouldRepaint(baselinePainter), isTrue);

        // 10. mode changed
        final diffMode = await pumpAndGetPainter(
          const HudTelemetryWave(
            values: [10.0, 20.0, 30.0],
            waveColor: Color(0xFF00F5FF),
            mode: HudWaveMode.linear,
            minValue: 0.0,
            maxValue: 100.0,
            isAnimated: false,
          ),
        );
        expect(diffMode.shouldRepaint(baselinePainter), isTrue);

        // 11. minValue changed
        final diffMin = await pumpAndGetPainter(
          const HudTelemetryWave(
            values: [10.0, 20.0, 30.0],
            waveColor: Color(0xFF00F5FF),
            minValue: 5.0,
            maxValue: 100.0,
            isAnimated: false,
          ),
        );
        expect(diffMin.shouldRepaint(baselinePainter), isTrue);

        // 12. maxValue changed
        final diffMax = await pumpAndGetPainter(
          const HudTelemetryWave(
            values: [10.0, 20.0, 30.0],
            waveColor: Color(0xFF00F5FF),
            minValue: 0.0,
            maxValue: 200.0,
            isAnimated: false,
          ),
        );
        expect(diffMax.shouldRepaint(baselinePainter), isTrue);
      });
    },
  );
}
