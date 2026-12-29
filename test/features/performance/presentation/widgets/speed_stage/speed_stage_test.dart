import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_progress.dart';
import 'package:torcav/features/performance/presentation/widgets/speed_stage/smooth_value.dart';
import 'package:torcav/features/performance/presentation/widgets/speed_stage/speed_dial.dart';
import 'package:torcav/features/performance/presentation/widgets/speed_stage/speed_ribbon.dart';
import 'package:torcav/features/performance/presentation/widgets/speed_stage/speed_scale.dart';
import 'package:torcav/features/performance/presentation/widgets/speed_stage/speed_test_stage.dart';
import 'package:torcav/features/performance/presentation/widgets/speed_stage/speed_trace.dart';

import '../../../../../helpers/widget_pump.dart';

SpeedTestProgress _dl(double mbps, double at) => SpeedTestProgress(
  phase: SpeedTestPhase.download,
  latencyMs: 21,
  downloadMbps: mbps,
  liveMbps: mbps,
  phaseProgress: at,
);

SpeedTestProgress _ul(double mbps, double at) => SpeedTestProgress(
  phase: SpeedTestPhase.upload,
  latencyMs: 21,
  downloadMbps: 94.2,
  uploadMbps: mbps,
  liveMbps: mbps,
  phaseProgress: at,
);

const _done = SpeedTestProgress(
  phase: SpeedTestPhase.done,
  latencyMs: 21,
  downloadMbps: 94.2,
  uploadMbps: 19.4,
  phaseProgress: 1,
);

/// Pumps [child] with the system's "remove animations" switched on.
Widget _still(Widget child) => Builder(
  builder:
      (context) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: true),
        child: child,
      ),
);

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  group('SpeedScale', () {
    test('marks are evenly spaced and values never leave the dial', () {
      const scale = SpeedScale.home;
      for (var i = 0; i < scale.marks.length; i++) {
        expect(
          scale.fractionOf(scale.marks[i]),
          closeTo(i / (scale.marks.length - 1), 1e-9),
        );
      }
      expect(scale.fractionOf(-3), 0);
      expect(scale.fractionOf(double.nan), 0);
      expect(scale.fractionOf(5000), 1);
    });

    test('only a faster line than 1 Gbps gets the bigger scale', () {
      expect(SpeedScale.covering(1000), same(SpeedScale.home));
      expect(SpeedScale.covering(1200), same(SpeedScale.multiGigabit));
      expect(SpeedScale.label(2500), '2.5G');
      expect(SpeedScale.label(100), '100');
    });
  });

  group('SmoothValue', () {
    test('reaches the target without overshooting, at any frame rate', () {
      for (final dt in [1 / 120, 1 / 60, 1 / 10]) {
        final v = SmoothValue(0)..target = 100;
        var last = 0.0;
        for (var t = 0.0; t < 2; t += dt) {
          v.step(dt);
          expect(v.value, greaterThanOrEqualTo(last - 1e-9));
          expect(v.value, lessThanOrEqualTo(100 + 1e-9));
          last = v.value;
        }
        expect(v.settled, isTrue, reason: 'dt=$dt');
      }
    });
  });

  group('SpeedTrace', () {
    test('keeps both legs, ignores repeats and restarts with a new run', () {
      var trace = const SpeedTrace();
      for (final p in [
        _dl(40, 0.2),
        _dl(90, 0.6),
        _dl(90, 0.6),
        _ul(20, 0.5),
      ]) {
        trace = trace.following(p);
      }
      expect(trace.download.length, 2);
      expect(trace.upload.length, 1);
      expect(trace.peak, 90);
      expect(trace.head, 0.75);
      expect(trace.following(_done), same(trace));
      expect(
        trace
            .following(const SpeedTestProgress(phase: SpeedTestPhase.latency))
            .isEmpty,
        isTrue,
      );
    });
  });

  testWidgets('idle: the dial is the start button, and stands still', (
    tester,
  ) async {
    var started = 0;
    await pumpAppWidget(
      tester,
      SpeedTestStage(
        progress: const SpeedTestProgress.idle(),
        onStart: () => started++,
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start'));
    expect(started, 1);
    expect(find.byType(SpeedRibbon), findsNothing);
    await tester.pumpAndSettle();
    expect(tester.binding.hasScheduledFrame, isFalse);
  });

  testWidgets('the number follows the line, then settles on the result', (
    tester,
  ) async {
    Future<void> show(SpeedTestProgress p) async {
      await pumpAppWidget(
        tester,
        SingleChildScrollView(child: SpeedTestStage(progress: p)),
      );
    }

    await show(const SpeedTestProgress(phase: SpeedTestPhase.latency));
    await show(_dl(60, 0.3));
    await tester.pump(const Duration(milliseconds: 100));
    final moving = tester
        .widgetList<Text>(find.byType(Text))
        .map((t) => double.tryParse(t.data ?? ''))
        .whereType<double>()
        .where((v) => v > 0 && v < 60);
    expect(moving, isNotEmpty, reason: 'on its way, not jumped');

    await show(_dl(90, 0.8));
    await show(_ul(20, 0.4));
    await tester.pump(const Duration(milliseconds: 100));
    // The download has landed in its own place under the dial.
    expect(find.text('94.2 Mbps'), findsOneWidget);
    expect(find.byType(SpeedRibbon), findsOneWidget);

    await show(_done);
    // Finishes on its own: nothing keeps drawing after the result.
    await tester.pumpAndSettle();
    expect(find.text('94.2'), findsOneWidget);
    expect(find.text('19.4 Mbps'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('with less motion every value is there at once', (tester) async {
    await pumpAppWidget(tester, _still(SpeedDial(progress: _dl(73.5, 0.4))));
    expect(find.text('73.5'), findsOneWidget);
    await tester.pump();
    expect(
      tester.binding.hasScheduledFrame,
      isFalse,
      reason: 'no ticker may run',
    );
  });

  testWidgets('a screen reader hears the state, not the drawing', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await pumpAppWidget(tester, const SpeedDial(progress: _done));
    expect(
      find.bySemanticsLabel(RegExp('94.2 Mbps download, 19.4 Mbps upload')),
      findsOneWidget,
    );
    handle.dispose();
  });

  testWidgets('fits a small phone in every language and theme', (tester) async {
    for (final locale in AppLocalizations.supportedLocales) {
      for (final mode in [ThemeMode.light, ThemeMode.dark]) {
        for (final p in [_dl(940.5, 0.5), _done]) {
          await pumpAppWidget(
            tester,
            SingleChildScrollView(child: SpeedTestStage(progress: p)),
            surfaceSize: const Size(320, 640),
            locale: locale,
            themeMode: mode,
          );
          await tester.pump(const Duration(milliseconds: 600));
          expect(tester.takeException(), isNull, reason: '$locale $mode');
        }
      }
    }
  });
}
