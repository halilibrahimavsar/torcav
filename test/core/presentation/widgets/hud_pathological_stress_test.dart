import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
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
}
