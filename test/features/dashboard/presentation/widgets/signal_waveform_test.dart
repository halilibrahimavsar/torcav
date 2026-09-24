import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torcav/core/presentation/widgets/hud_telemetry_wave.dart';
import 'package:torcav/core/theme/semantic_colors.dart';
import 'package:torcav/features/dashboard/presentation/widgets/live_metrics_bento.dart';

import '../../../../helpers/widget_pump.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Widget buildSubject({
    required List<int> rssiHistory,
    required int? qualityPct,
  }) {
    return SizedBox(
      width: 200,
      height: 100,
      child: SignalWaveform(rssiHistory: rssiHistory, qualityPct: qualityPct),
    );
  }

  testWidgets(
    'renders HudTelemetryWave with normalized RSSI values (0..100) and displays qualityPct',
    (tester) async {
      await pumpAppWidget(
        tester,
        buildSubject(rssiHistory: const [-70, -60, -50], qualityPct: 80),
      );
      await tester.pump(const Duration(milliseconds: 16));

      expect(find.byType(HudTelemetryWave), findsOneWidget);
      expect(find.text('80%'), findsOneWidget);

      final wave = tester.widget<HudTelemetryWave>(
        find.byType(HudTelemetryWave),
      );
      expect(wave.values.length, 3);
      // Normalized: ((-70 + 100) / 70 * 100) = 30 / 70 * 100 = 42.857...
      expect(wave.values[0], closeTo(42.857, 0.01));
      // ((-60 + 100) / 70 * 100) = 40 / 70 * 100 = 57.142...
      expect(wave.values[1], closeTo(57.142, 0.01));
      // ((-50 + 100) / 70 * 100) = 50 / 70 * 100 = 71.428...
      expect(wave.values[2], closeTo(71.428, 0.01));
      expect(wave.minValue, 0.0);
      expect(wave.maxValue, 100.0);
      expect(wave.showLeadDot, isTrue);
    },
  );

  testWidgets('handles empty rssiHistory with fallback wave values', (
    tester,
  ) async {
    await pumpAppWidget(
      tester,
      buildSubject(rssiHistory: const [], qualityPct: 70),
    );
    await tester.pump(const Duration(milliseconds: 16));

    expect(tester.takeException(), isNull);
    expect(find.byType(HudTelemetryWave), findsOneWidget);
    expect(find.text('70%'), findsOneWidget);

    final wave = tester.widget<HudTelemetryWave>(find.byType(HudTelemetryWave));
    expect(wave.values, isEmpty);
    expect(wave.showLeadDot, isFalse);
  });

  testWidgets('displays dash "—" when qualityPct is null', (tester) async {
    await pumpAppWidget(
      tester,
      buildSubject(rssiHistory: const [-65], qualityPct: null),
    );
    await tester.pump(const Duration(milliseconds: 16));

    expect(find.text('—'), findsOneWidget);
  });

  testWidgets(
    'maps semantic tone color correctly for good, warning, and critical tiers',
    (tester) async {
      // Good tier (>= 60)
      await pumpAppWidget(
        tester,
        buildSubject(rssiHistory: const [-55], qualityPct: 75),
      );
      await tester.pump(const Duration(milliseconds: 16));
      var context = tester.element(find.byType(SignalWaveform));
      var wave = tester.widget<HudTelemetryWave>(find.byType(HudTelemetryWave));
      expect(wave.waveColor, context.semantic.good);

      // Warning tier (40..59)
      await pumpAppWidget(
        tester,
        buildSubject(rssiHistory: const [-75], qualityPct: 50),
      );
      await tester.pump(const Duration(milliseconds: 16));
      context = tester.element(find.byType(SignalWaveform));
      wave = tester.widget<HudTelemetryWave>(find.byType(HudTelemetryWave));
      expect(wave.waveColor, context.semantic.warning);

      // Critical tier (< 40)
      await pumpAppWidget(
        tester,
        buildSubject(rssiHistory: const [-90], qualityPct: 25),
      );
      await tester.pump(const Duration(milliseconds: 16));
      context = tester.element(find.byType(SignalWaveform));
      wave = tester.widget<HudTelemetryWave>(find.byType(HudTelemetryWave));
      expect(wave.waveColor, context.semantic.critical);
    },
  );

  testWidgets('clamps extreme RSSI values to 0.0..100.0 range', (tester) async {
    await pumpAppWidget(
      tester,
      buildSubject(rssiHistory: const [-120, -10], qualityPct: 90),
    );
    await tester.pump(const Duration(milliseconds: 16));

    final wave = tester.widget<HudTelemetryWave>(find.byType(HudTelemetryWave));
    expect(wave.values[0], 0.0);
    expect(wave.values[1], 100.0);
  });

  testWidgets('cleans up animation tickers on unmount', (tester) async {
    await pumpAppWidget(
      tester,
      buildSubject(rssiHistory: const [-65, -55], qualityPct: 80),
    );
    await tester.pump(const Duration(milliseconds: 16));
    await tester.pump(const Duration(milliseconds: 16));

    // Unmount the entire widget tree
    await tester.pumpWidget(const SizedBox());
    await tester.pump();

    expect(tester.binding.transientCallbackCount, 0);
  });
}
