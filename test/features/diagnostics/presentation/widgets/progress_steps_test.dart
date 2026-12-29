import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnostic_findings.dart';
import 'package:torcav/features/diagnostics/domain/repositories/diagnostics_repository.dart';
import 'package:torcav/features/diagnostics/presentation/widgets/progress_steps.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_progress.dart';

import '../../../../helpers/widget_pump.dart';

Widget _steps({
  DiagnosticsStep step = DiagnosticsStep.speedTest,
  double progress = 0.5,
  DiagnosticFindings findings = const DiagnosticFindings(),
  SpeedTestProgress? speedSample,
  VoidCallback? onStop,
}) {
  return ProgressSteps(
    currentStep: step,
    progress: progress,
    findings: findings,
    speedSample: speedSample,
    onStop: onStop,
  );
}

void main() {
  testWidgets('shows each finished step\'s finding, not just a tick', (
    tester,
  ) async {
    await pumpAppWidget(
      tester,
      _steps(
        findings: const DiagnosticFindings(
          ssid: 'Lab AP',
          rssi: -58,
          channel: 11,
          neighbourCount: 7,
          channelDataAvailable: true,
        ),
      ),
    );

    expect(find.text('-58 dBm'), findsOneWidget);
    expect(find.text('CH11 · 7 neighbours'), findsOneWidget);
  });

  testWidgets('renders live download throughput while the transfer runs', (
    tester,
  ) async {
    await pumpAppWidget(
      tester,
      _steps(
        speedSample: const SpeedTestProgress(
          phase: SpeedTestPhase.download,
          downloadMbps: 42.8,
          loadedLatencyMs: 68,
        ),
      ),
    );

    expect(find.text('↓ 42.8 Mbps'), findsOneWidget);
    expect(find.text('68 ms under load'), findsOneWidget);
  });

  testWidgets('shows the upload leg once the phase switches', (tester) async {
    await pumpAppWidget(
      tester,
      _steps(
        speedSample: const SpeedTestProgress(
          phase: SpeedTestPhase.upload,
          downloadMbps: 42.8,
          uploadMbps: 12.4,
        ),
      ),
    );

    expect(find.text('↑ 12.4 Mbps'), findsOneWidget);
  });

  testWidgets(
    'marks the channel step skipped when no scan data was available',
    (tester) async {
      await pumpAppWidget(
        tester,
        _steps(
          step: DiagnosticsStep.dns,
          findings: const DiagnosticFindings(rssi: -58),
        ),
      );

      expect(find.text('skipped — no scan data'), findsOneWidget);
    },
  );

  testWidgets('the stop button reports back to the caller', (tester) async {
    var stopped = false;
    await pumpAppWidget(tester, _steps(onStop: () => stopped = true));

    await tester.tap(find.text('Stop'));
    await tester.pump();

    expect(stopped, isTrue);
  });

  testWidgets('no stop button is drawn when the run cannot be stopped', (
    tester,
  ) async {
    await pumpAppWidget(tester, _steps());

    expect(find.byIcon(Icons.stop_rounded), findsNothing);
  });

  testWidgets('shows an estimate of the time left', (tester) async {
    await pumpAppWidget(tester, _steps(progress: 0.1));

    expect(find.textContaining('left'), findsOneWidget);
  });

  testWidgets('a scan that could not be refreshed shows its age', (
    tester,
  ) async {
    await pumpAppWidget(
      tester,
      _steps(
        findings: const DiagnosticFindings(
          channel: 11,
          neighbourCount: 7,
          channelDataAvailable: true,
          scanAgeSeconds: 1800,
        ),
      ),
    );

    expect(find.text('CH11 · 7 neighbours · 30 min ago'), findsOneWidget);
  });

  testWidgets('a scan taken moments ago carries no age caveat', (tester) async {
    await pumpAppWidget(
      tester,
      _steps(
        findings: const DiagnosticFindings(
          channel: 11,
          neighbourCount: 7,
          channelDataAvailable: true,
          scanAgeSeconds: 0,
        ),
      ),
    );

    expect(find.text('CH11 · 7 neighbours'), findsOneWidget);
  });

  testWidgets('stop comes before the list, so it needs no scroll', (
    tester,
  ) async {
    var stopped = 0;
    await pumpAppWidget(tester, _steps(onStop: () => stopped++));

    final stop = find.byIcon(Icons.stop_rounded);
    expect(
      tester.getCenter(stop).dy,
      lessThan(tester.getCenter(find.byType(RotationTransition).first).dy),
    );
    await tester.tap(stop);
    expect(stopped, 1);
  });

  testWidgets('with reduced motion nothing spins', (tester) async {
    await pumpAppWidget(
      tester,
      Builder(
        builder:
            (context) => MediaQuery(
              data: MediaQuery.of(context).copyWith(disableAnimations: true),
              child: _steps(),
            ),
      ),
    );
    final turns =
        tester
            .widget<RotationTransition>(find.byType(RotationTransition).first)
            .turns;
    final before = turns.value;
    await tester.pump(const Duration(milliseconds: 500));
    expect(turns.value, before);
  });
}
