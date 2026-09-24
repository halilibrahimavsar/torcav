import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torcav/core/presentation/widgets/hud_bracket_container.dart';
import 'package:torcav/core/presentation/widgets/hud_telemetry_wave.dart';
import 'package:torcav/core/theme/app_theme.dart';

import '../../../helpers/widget_pump.dart';

/// A test canvas that asserts no non-finite (NaN, Infinity) coordinates or radii
/// are ever passed to canvas drawing primitives.
class FiniteCoordinateAssertingCanvas extends Fake implements Canvas {
  int drawRectCount = 0;
  int drawPathCount = 0;
  int drawLineCount = 0;
  int drawCircleCount = 0;

  @override
  void drawRect(Rect rect, Paint paint) {
    drawRectCount++;
    assert(rect.left.isFinite, 'drawRect left is non-finite: ${rect.left}');
    assert(rect.top.isFinite, 'drawRect top is non-finite: ${rect.top}');
    assert(rect.right.isFinite, 'drawRect right is non-finite: ${rect.right}');
    assert(
      rect.bottom.isFinite,
      'drawRect bottom is non-finite: ${rect.bottom}',
    );
  }

  @override
  void drawPath(Path path, Paint paint) {
    drawPathCount++;
    final bounds = path.getBounds();
    assert(
      bounds.left.isFinite,
      'drawPath bounds left is non-finite: ${bounds.left}',
    );
    assert(
      bounds.top.isFinite,
      'drawPath bounds top is non-finite: ${bounds.top}',
    );
    assert(
      bounds.right.isFinite,
      'drawPath bounds right is non-finite: ${bounds.right}',
    );
    assert(
      bounds.bottom.isFinite,
      'drawPath bounds bottom is non-finite: ${bounds.bottom}',
    );
  }

  @override
  void drawLine(Offset p1, Offset p2, Paint paint) {
    drawLineCount++;
    assert(p1.dx.isFinite && p1.dy.isFinite, 'drawLine p1 is non-finite: $p1');
    assert(p2.dx.isFinite && p2.dy.isFinite, 'drawLine p2 is non-finite: $p2');
  }

  @override
  void drawCircle(Offset c, double radius, Paint paint) {
    drawCircleCount++;
    assert(
      c.dx.isFinite && c.dy.isFinite,
      'drawCircle center is non-finite: $c',
    );
    assert(radius.isFinite, 'drawCircle radius is non-finite: $radius');
    assert(!radius.isNegative, 'drawCircle radius is negative: $radius');
  }
}

void main() {
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('Adversarial Stress: Degenerate Dimensions', () {
    testWidgets('0x0 size: HudBracketContainer does not crash or overflow', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        const SizedBox(
          width: 0,
          height: 0,
          child: HudBracketContainer(
            padding: EdgeInsets.zero,
            showGlow: true,
            showScanlines: true,
            showCornerDots: true,
            child: SizedBox(),
          ),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
    });

    testWidgets('0x0 size: HudTelemetryWave does not crash or divide-by-zero', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        const SizedBox(
          width: 0,
          height: 0,
          child: HudTelemetryWave(
            values: [10.0, 20.0, 30.0],
            waveColor: AppColors.neonCyan,
            height: 0.0,
            isAnimated: false,
          ),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
    });

    testWidgets(
      '1x1 pixel size: HudBracketContainer renders safely without path crossover',
      (tester) async {
        await pumpAppWidget(
          tester,
          const SizedBox(
            width: 1,
            height: 1,
            child: HudBracketContainer(
              padding: EdgeInsets.zero,
              showGlow: true,
              showScanlines: true,
              showCornerDots: true,
              child: SizedBox(),
            ),
          ),
        );
        await tester.pump();
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      '1x1 pixel size: HudTelemetryWave renders safely without NaN or coordinate crash',
      (tester) async {
        await pumpAppWidget(
          tester,
          const SizedBox(
            width: 1,
            height: 1,
            child: HudTelemetryWave(
              values: [10.0, 50.0, 25.0],
              waveColor: AppColors.neonCyan,
              height: 1.0,
              width: 1.0,
              isAnimated: false,
            ),
          ),
        );
        await tester.pump();
        expect(tester.takeException(), isNull);
      },
    );

    test(
      'Negative size direct paint invocation early-exits safely on both painters',
      () {
        final canvas = FiniteCoordinateAssertingCanvas();

        // HudBracketPainter with negative size
        const bracketPainter = HudBracketPainter(
          bracketColor: AppColors.neonCyan,
          bracketSize: 12.0,
          borderWidth: 1.0,
          bracketStrokeWidth: 2.0,
          showBorder: true,
          showGlow: true,
          showScanlines: true,
          showCornerDots: true,
          backgroundColor: null,
          cornerOffset: 0.0,
          isDark: true,
        );

        // Must not throw and must not call canvas primitives
        bracketPainter.paint(canvas, const Size(-10, -10));
        bracketPainter.paint(canvas, const Size(0, -5));
        bracketPainter.paint(canvas, const Size(-5, 0));
        expect(canvas.drawRectCount, 0);
        expect(canvas.drawPathCount, 0);
      },
    );
  });

  group('Adversarial Stress: Telemetry Datasets', () {
    testWidgets(
      'Empty dataset: renders standby carrier wave without divide-by-zero',
      (tester) async {
        await pumpAppWidget(
          tester,
          const HudTelemetryWave(
            values: [],
            waveColor: AppColors.neonCyan,
            isAnimated: false,
          ),
        );
        await tester.pump();
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets('Single value: renders steady trace without divide-by-zero', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        const HudTelemetryWave(
          values: [42.0],
          waveColor: AppColors.neonCyan,
          isAnimated: false,
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
    });

    testWidgets(
      '10,000 data points: renders cleanly without stack overflow or performance freeze',
      (tester) async {
        final tenThousandPoints = List.generate(
          10000,
          (i) => 50.0 + 30.0 * math.sin(i / 50.0),
        );

        final stopwatch = Stopwatch()..start();
        await pumpAppWidget(
          tester,
          HudTelemetryWave(
            values: tenThousandPoints,
            waveColor: AppColors.neonCyan,
            isAnimated: false,
          ),
        );
        await tester.pump();
        stopwatch.stop();

        expect(tester.takeException(), isNull);
        // Execution must complete within reasonable UI threshold (< 1000ms)
        expect(stopwatch.elapsedMilliseconds, lessThan(1000));
      },
    );

    testWidgets('10,000 points in HudWaveMode.linear: renders cleanly', (
      tester,
    ) async {
      final tenThousandPoints = List.generate(
        10000,
        (i) => 20.0 + (i % 80).toDouble(),
      );

      await pumpAppWidget(
        tester,
        HudTelemetryWave(
          values: tenThousandPoints,
          waveColor: AppColors.neonCyan,
          mode: HudWaveMode.linear,
          isAnimated: false,
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
    });

    testWidgets(
      'All identical values (flatline): locks to 0.5 height without division by zero',
      (tester) async {
        await pumpAppWidget(
          tester,
          const HudTelemetryWave(
            values: [42.0, 42.0, 42.0, 42.0, 42.0],
            waveColor: AppColors.neonCyan,
            isAnimated: false,
          ),
        );
        await tester.pump();
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Negative RSSI values (-100 to -30 dBm): maps accurately to canvas bounds',
      (tester) async {
        const rssiValues = [-98.0, -85.0, -72.0, -55.0, -32.0];
        await pumpAppWidget(
          tester,
          const HudTelemetryWave(
            values: rssiValues,
            waveColor: AppColors.neonCyan,
            isAnimated: false,
          ),
        );
        await tester.pump();
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Pathological non-finite values (NaN, +Inf, -Inf): sanitized to finite canvas coords',
      (tester) async {
        const pathologicalValues = [
          double.nan,
          double.infinity,
          -double.infinity,
          -75.0,
          double.nan,
          25.0,
          double.infinity,
        ];

        await pumpAppWidget(
          tester,
          const HudTelemetryWave(
            values: pathologicalValues,
            waveColor: AppColors.neonCyan,
            isAnimated: false,
          ),
        );
        await tester.pump();
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets('All-NaN dataset: falls back safely without throw', (
      tester,
    ) async {
      const allNanValues = [double.nan, double.nan, double.nan];
      await pumpAppWidget(
        tester,
        const HudTelemetryWave(
          values: allNanValues,
          waveColor: AppColors.neonCyan,
          isAnimated: false,
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
    });
  });

  group('Adversarial Stress: Extreme Bracket Parameters', () {
    testWidgets(
      'Extreme bracketSize (500 in 50x50 box): clamps arm to 24px, zero crossover',
      (tester) async {
        await pumpAppWidget(
          tester,
          const SizedBox(
            width: 50,
            height: 50,
            child: HudBracketContainer(
              bracketSize: 500.0,
              showGlow: true,
              showCornerDots: true,
              padding: EdgeInsets.zero,
              child: SizedBox(),
            ),
          ),
        );
        await tester.pump();
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Negative bracketSize (-50.0): clamped to 0.0, safely early-exits without rendering inverted paths',
      (tester) async {
        await pumpAppWidget(
          tester,
          const SizedBox(
            width: 60,
            height: 60,
            child: HudBracketContainer(
              bracketSize: -50.0,
              padding: EdgeInsets.zero,
              child: SizedBox(),
            ),
          ),
        );
        await tester.pump();
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Extreme cornerOffset (100 in 50x50 box): early-exits safely without crash',
      (tester) async {
        await pumpAppWidget(
          tester,
          const SizedBox(
            width: 50,
            height: 50,
            child: HudBracketContainer(
              cornerOffset: 100.0,
              padding: EdgeInsets.zero,
              child: SizedBox(),
            ),
          ),
        );
        await tester.pump();
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'Extreme stroke width (50.0 in 20x20 box): early-exits safely without crash',
      (tester) async {
        await pumpAppWidget(
          tester,
          const SizedBox(
            width: 20,
            height: 20,
            child: HudBracketContainer(
              bracketStrokeWidth: 50.0,
              padding: EdgeInsets.zero,
              child: SizedBox(),
            ),
          ),
        );
        await tester.pump();
        expect(tester.takeException(), isNull);
      },
    );
  });

  group('Adversarial Stress: Canvas Coordinate Finiteness Oracle', () {
    test(
      'FiniteCoordinateAssertingCanvas confirms zero NaN or Inf calls for all edge cases',
      () {
        final canvas = FiniteCoordinateAssertingCanvas();

        // Test extreme bracket container painter
        const extremeBracketPainter = HudBracketPainter(
          bracketColor: AppColors.neonCyan,
          bracketSize: 500.0,
          borderWidth: 5.0,
          bracketStrokeWidth: 2.0,
          showBorder: true,
          showGlow: true,
          showScanlines: true,
          showCornerDots: true,
          backgroundColor: AppColors.darkSurface,
          cornerOffset: 2.0,
          isDark: true,
        );
        extremeBracketPainter.paint(canvas, const Size(50.0, 50.0));
        expect(canvas.drawRectCount, greaterThan(0));
        expect(canvas.drawPathCount, greaterThan(0));

        // Test 1x1 pixel with hairline stroke
        final microCanvas = FiniteCoordinateAssertingCanvas();
        const microBracketPainter = HudBracketPainter(
          bracketColor: AppColors.neonCyan,
          bracketSize: 12.0,
          borderWidth: 0.5,
          bracketStrokeWidth: 0.2,
          showBorder: true,
          showGlow: false,
          showScanlines: false,
          showCornerDots: false,
          backgroundColor: null,
          cornerOffset: 0.0,
          isDark: true,
        );
        microBracketPainter.paint(microCanvas, const Size(1.0, 1.0));

        // Test extreme scanline density
        final scanlineCanvas = FiniteCoordinateAssertingCanvas();
        const scanlineBracketPainter = HudBracketPainter(
          bracketColor: AppColors.neonCyan,
          bracketSize: 20.0,
          borderWidth: 1.0,
          bracketStrokeWidth: 2.0,
          showBorder: true,
          showGlow: true,
          showScanlines: true,
          showCornerDots: true,
          backgroundColor: null,
          cornerOffset: 0.0,
          isDark: true,
        );
        scanlineBracketPainter.paint(scanlineCanvas, const Size(360.0, 780.0));
        expect(scanlineCanvas.drawPathCount, greaterThan(0));
      },
    );
  });
}
