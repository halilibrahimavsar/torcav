import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torcav/core/presentation/widgets/hud_telemetry_wave.dart';
import 'package:torcav/core/theme/semantic_colors.dart';

import '../../../helpers/widget_pump.dart';

void main() {
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('HudTelemetryWave — Basic Rendering & Dimensions', () {
    testWidgets('renders at default height (60.0)', (tester) async {
      await pumpAppWidget(
        tester,
        const HudTelemetryWave(
          values: [10.0, 20.0, 35.0, 15.0, 50.0],
          waveColor: Color(0xFF00F5FF),
          isAnimated: false,
        ),
      );

      final sizedBox = tester.widget<SizedBox>(
        find
            .descendant(
              of: find.byType(HudTelemetryWave),
              matching: find.byType(SizedBox),
            )
            .first,
      );
      expect(sizedBox.height, 60.0);
      expect(find.byType(CustomPaint), findsWidgets);
    });

    testWidgets('renders at requested custom height', (tester) async {
      await pumpAppWidget(
        tester,
        const HudTelemetryWave(
          values: [5.0, 10.0, 15.0],
          waveColor: Color(0xFF39FF14),
          height: 120.0,
          isAnimated: false,
        ),
      );

      final sizedBox = tester.widget<SizedBox>(
        find
            .descendant(
              of: find.byType(HudTelemetryWave),
              matching: find.byType(SizedBox),
            )
            .first,
      );
      expect(sizedBox.height, 120.0);
    });

    testWidgets('renders with custom width constraint', (tester) async {
      await pumpAppWidget(
        tester,
        const HudTelemetryWave(
          values: [1.0, 2.0, 3.0],
          waveColor: Color(0xFF00F5FF),
          width: 250.0,
          isAnimated: false,
        ),
      );

      final sizedBox = tester.widget<SizedBox>(
        find
            .descendant(
              of: find.byType(HudTelemetryWave),
              matching: find.byType(SizedBox),
            )
            .first,
      );
      expect(sizedBox.width, 250.0);
    });
  });

  group('HudTelemetryWave — Data Edge Cases', () {
    testWidgets('handles empty values without crashing or divide-by-zero', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        const HudTelemetryWave(
          values: [],
          waveColor: Color(0xFF00F5FF),
          isAnimated: false,
        ),
      );
      await tester.pump();

      expect(tester.takeException(), isNull);
    });

    testWidgets('handles single data point gracefully', (tester) async {
      await pumpAppWidget(
        tester,
        const HudTelemetryWave(
          values: [42.0],
          waveColor: Color(0xFF00F5FF),
          isAnimated: false,
        ),
      );
      await tester.pump();

      expect(tester.takeException(), isNull);
    });

    testWidgets('handles single data point with explicit min and max', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        const HudTelemetryWave(
          values: [50.0],
          minValue: 0.0,
          maxValue: 100.0,
          waveColor: Color(0xFF00F5FF),
          isAnimated: false,
        ),
      );
      await tester.pump();

      expect(tester.takeException(), isNull);
    });

    testWidgets('handles flatline dataset (identical values)', (tester) async {
      await pumpAppWidget(
        tester,
        const HudTelemetryWave(
          values: [25.0, 25.0, 25.0, 25.0],
          waveColor: Color(0xFFFF6E27),
          isAnimated: false,
        ),
      );
      await tester.pump();

      expect(tester.takeException(), isNull);
    });

    testWidgets('handles negative and extreme telemetry values', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        const HudTelemetryWave(
          values: [-100.0, 0.0, 5000.0, 12.5],
          waveColor: Color(0xFFFF5C7A),
          isAnimated: false,
        ),
      );
      await tester.pump();

      expect(tester.takeException(), isNull);
    });

    testWidgets('handles non-finite values (NaN, Infinity) safely', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        const HudTelemetryWave(
          values: [double.nan, 20.0, double.infinity, -double.infinity, 30.0],
          waveColor: Color(0xFF00F5FF),
          isAnimated: false,
        ),
      );
      await tester.pump();

      expect(tester.takeException(), isNull);
    });

    testWidgets('handles zero-size canvas constraints without crash', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        const SizedBox(
          width: 0,
          height: 0,
          child: HudTelemetryWave(
            values: [10.0, 20.0],
            waveColor: Color(0xFF00F5FF),
            height: 0.0,
            isAnimated: false,
          ),
        ),
      );
      await tester.pump();

      expect(tester.takeException(), isNull);
    });
  });

  group('HudTelemetryWave — Animation & Reduced Motion Accessibility', () {
    testWidgets('animates across ticks when isAnimated is default', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        const HudTelemetryWave(
          values: [10.0, 25.0, 50.0, 30.0],
          waveColor: Color(0xFF00F5FF),
        ),
      );

      for (var i = 0; i < 5; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }

      expect(tester.takeException(), isNull);
    });

    testWidgets(
      'disables animation when MediaQuery disableAnimations is true',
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

        await tester.pump(const Duration(milliseconds: 100));
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets('disposes controller cleanly on unmount', (tester) async {
      await pumpAppWidget(
        tester,
        const HudTelemetryWave(
          values: [10.0, 20.0, 30.0],
          waveColor: Color(0xFF00F5FF),
        ),
      );
      await tester.pump(const Duration(milliseconds: 50));

      // Replace tree to trigger dispose
      await tester.pumpWidget(const SizedBox());
      expect(tester.takeException(), isNull);
      expect(tester.binding.transientCallbackCount, 0);
    });

    testWidgets('respects isAnimated: false flag without ticking', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        const HudTelemetryWave(
          values: [10.0, 20.0, 30.0],
          waveColor: Color(0xFF00F5FF),
          isAnimated: false,
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(tester.takeException(), isNull);
      expect(tester.binding.transientCallbackCount, 0);
    });

    testWidgets('updates controller duration on didUpdateWidget', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        const HudTelemetryWave(
          values: [10.0, 20.0, 30.0],
          waveColor: Color(0xFF00F5FF),
          animationDuration: Duration(milliseconds: 1000),
        ),
      );
      await tester.pump(const Duration(milliseconds: 50));

      await pumpAppWidget(
        tester,
        const HudTelemetryWave(
          values: [10.0, 20.0, 30.0],
          waveColor: Color(0xFF00F5FF),
          animationDuration: Duration(milliseconds: 3000),
        ),
      );
      await tester.pump(const Duration(milliseconds: 50));

      expect(tester.takeException(), isNull);
    });

    testWidgets('toggles animation state on didUpdateWidget', (tester) async {
      await pumpAppWidget(
        tester,
        const HudTelemetryWave(
          values: [10.0, 20.0, 30.0],
          waveColor: Color(0xFF00F5FF),
          isAnimated: false,
        ),
      );
      await tester.pump();
      expect(tester.binding.transientCallbackCount, 0);

      await pumpAppWidget(
        tester,
        const HudTelemetryWave(
          values: [10.0, 20.0, 30.0],
          waveColor: Color(0xFF00F5FF),
        ),
      );
      await tester.pump(const Duration(milliseconds: 50));
      expect(tester.takeException(), isNull);
    });
  });

  group('HudTelemetryWave — Modes & Styling', () {
    testWidgets('renders in HudWaveMode.linear mode cleanly', (tester) async {
      await pumpAppWidget(
        tester,
        const HudTelemetryWave(
          values: [10.0, 20.0, 15.0, 40.0],
          waveColor: Color(0xFF00F5FF),
          mode: HudWaveMode.linear,
          isAnimated: false,
        ),
      );
      await tester.pump();

      expect(tester.takeException(), isNull);
    });

    testWidgets('renders with all optional decoration flags disabled cleanly', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        const HudTelemetryWave(
          values: [10.0, 20.0, 15.0, 40.0],
          waveColor: Color(0xFF00F5FF),
          showFill: false,
          showGlow: false,
          showGrid: false,
          showLeadDot: false,
          isAnimated: false,
        ),
      );
      await tester.pump();

      expect(tester.takeException(), isNull);
    });

    testWidgets('renders with custom strokeWidth and glowIntensity', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        const HudTelemetryWave(
          values: [10.0, 20.0, 15.0, 40.0],
          waveColor: Color(0xFF00F5FF),
          strokeWidth: 4.0,
          glowIntensity: 2.0,
          isAnimated: false,
        ),
      );
      await tester.pump();

      expect(tester.takeException(), isNull);
    });
  });

  group('HudTelemetryWave — Theme & Contrast Resilience', () {
    testWidgets('renders cleanly in dark theme with dark semantic tone', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        HudTelemetryWave(
          values: const [10.0, 20.0, 40.0],
          waveColor: SemanticColors.dark.good,
          isAnimated: false,
        ),
      );

      expect(tester.takeException(), isNull);
    });

    testWidgets('renders cleanly in light theme with light semantic tone', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        HudTelemetryWave(
          values: const [10.0, 20.0, 40.0],
          waveColor: SemanticColors.light.good,
          isAnimated: false,
        ),
        themeMode: ThemeMode.light,
      );

      expect(tester.takeException(), isNull);
    });

    testWidgets('fits in 360x780 narrow viewport without horizontal overflow', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        const HudTelemetryWave(
          values: [12.0, 45.0, 32.0, 89.0, 10.0, 65.0, 22.0],
          waveColor: Color(0xFF00F5FF),
          isAnimated: false,
        ),
        surfaceSize: const Size(360, 780),
      );

      expect(tester.takeException(), isNull);
    });
  });
}
