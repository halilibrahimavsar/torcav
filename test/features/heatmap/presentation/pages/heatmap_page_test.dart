import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/di/injection.dart';
import 'package:torcav/features/heatmap/domain/entities/heatmap_point.dart';
import 'package:torcav/features/heatmap/domain/entities/heatmap_session.dart';
import 'package:torcav/features/heatmap/domain/entities/survey_gate.dart';
import 'package:torcav/features/heatmap/domain/services/heatmap_placement_service.dart';
import 'package:torcav/features/heatmap/presentation/bloc/heatmap_bloc.dart';
import 'package:torcav/features/heatmap/presentation/bloc/scan_phase.dart';
import 'package:torcav/features/heatmap/presentation/pages/heatmap_page.dart';
import 'package:torcav/features/heatmap/presentation/widgets/heatmap_canvas.dart';
import 'package:torcav/features/heatmap/presentation/widgets/walk_view.dart';

import '../../../../helpers/widget_pump.dart';

class _MockBloc extends MockCubit<HeatmapState> implements HeatmapBloc {}

void main() {
  late _MockBloc bloc;

  setUp(() {
    bloc = _MockBloc();
    getIt.registerSingleton<HeatmapPlacementService>(
      const HeatmapPlacementService(),
    );
  });
  tearDown(getIt.reset);

  HeatmapSession walk({int rssi = -52, int points = 12}) => HeatmapSession(
    id: 'w1',
    name: 'Walk Dec 29',
    createdAt: DateTime(2026, 12, 29),
    points: [
      for (var i = 0; i < points; i++)
        HeatmapPoint(
          floorX: i.toDouble(),
          floorY: (i % 3).toDouble(),
          rssi: rssi,
          timestamp: DateTime(2026, 12, 29, 20, i),
          ssid: 'HomeNet',
        ),
    ],
  );

  HeatmapState walking({SurveyGate gate = SurveyGate.none, int points = 12}) =>
      HeatmapState(
        currentSession: walk(points: points),
        isRecording: true,
        phase: ScanPhase.scanning,
        currentRssi: -52,
        currentPosition: const Offset(1, 1),
        targetSsid: 'HomeNet',
        targetBssid: 'AA:BB:CC:DD:EE:FF',
        surveyGate: gate,
        lastSignalAt: DateTime.now(),
      );

  Future<void> pump(
    WidgetTester tester,
    HeatmapState state,
    Widget child, {
    double textScale = 1,
  }) async {
    whenListen(bloc, const Stream<HeatmapState>.empty(), initialState: state);
    await pumpAppWidget(
      tester,
      Builder(
        builder:
            (context) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(textScale)),
              child: BlocProvider<HeatmapBloc>.value(value: bloc, child: child),
            ),
      ),
      surfaceSize: const Size(360, 720),
    );
    await tester.pump(const Duration(milliseconds: 300));
  }

  testWidgets('before a walk there is one button and no history', (
    tester,
  ) async {
    await pump(tester, const HeatmapState(), const HeatmapView());

    expect(find.byKey(const ValueKey('heatmap-start')), findsOneWidget);
    expect(find.byType(FilledButton), findsOneWidget);
    expect(find.byIcon(Icons.history_rounded), findsNothing);
  });

  testWidgets('a walk through a well covered home says so and can be closed', (
    tester,
  ) async {
    await pump(
      tester,
      HeatmapState(phase: ScanPhase.reviewing, selectedSession: walk()),
      const HeatmapView(),
    );

    expect(find.text('It reaches everywhere you walked'), findsOneWidget);
    expect(find.text('Walk Dec 29'), findsOneWidget);
    expect(find.text('0 of 12 measured spots were weak'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('walk-done')));
    verify(() => bloc.finishSession()).called(1);
  });

  testWidgets('touching the map says how the signal was there', (tester) async {
    await pump(
      tester,
      HeatmapState(phase: ScanPhase.reviewing, selectedSession: walk()),
      const HeatmapView(),
    );

    // The walk crosses the middle of its own map.
    await tester.tapAt(tester.getCenter(find.byType(HeatmapCanvas)));
    await tester.pumpAndSettle();

    expect(find.text('Signal here: Good'), findsOneWidget);
    expect(find.text('-52 dBm'), findsOneWidget);
  });

  testWidgets('one measured spot is not a verdict on a home', (tester) async {
    await pump(
      tester,
      HeatmapState(
        phase: ScanPhase.reviewing,
        selectedSession: walk(points: 1),
      ),
      const HeatmapView(),
    );

    expect(find.text('It reaches everywhere you walked'), findsNothing);
    expect(find.text('Too short to tell'), findsOneWidget);
  });

  testWidgets('weak spots lead to one thing to do, also in large text', (
    tester,
  ) async {
    await pump(
      tester,
      HeatmapState(
        phase: ScanPhase.reviewing,
        selectedSession: walk(rssi: -84),
      ),
      const HeatmapView(),
      textScale: 1.6,
    );

    expect(find.text('It reaches everywhere you walked'), findsNothing);
    expect(find.byType(FilledButton), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the instruction and the button never overlap', (tester) async {
    await pump(
      tester,
      walking(),
      Scaffold(body: WalkView(onFinish: () {})),
      textScale: 1.6,
    );

    final title = tester.getRect(find.text('Go into the other rooms too'));
    final finish = tester.getRect(find.byKey(const ValueKey('walk-finish')));
    expect(title.bottom, lessThan(finish.top));
    expect(tester.takeException(), isNull);
  });

  testWidgets('an almost dead spot is a finding, not an error', (tester) async {
    await pump(
      tester,
      walking(gate: SurveyGate.weakSignal),
      Scaffold(body: WalkView(onFinish: () {})),
    );

    expect(find.text('There is almost no signal here'), findsOneWidget);
    expect(find.text('I have noted it. Keep walking.'), findsOneWidget);
  });

  testWidgets('a walk with nothing recorded cannot be finished', (
    tester,
  ) async {
    await pump(
      tester,
      walking(points: 0),
      Scaffold(body: WalkView(onFinish: () {})),
    );
    final button = tester.widget<FilledButton>(
      find.byKey(const ValueKey('walk-finish')),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('Finish hands the walk over', (tester) async {
    var finished = 0;
    await pump(
      tester,
      walking(),
      Scaffold(body: WalkView(onFinish: () => finished++)),
    );
    await tester.tap(find.byKey(const ValueKey('walk-finish')));
    expect(finished, 1);
  });

  testWidgets('the screen stays on for the walk and only for it', (
    tester,
  ) async {
    final calls = <Object?>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('torcav/screen'),
      (call) async {
        calls.add(call.arguments);
        return null;
      },
    );
    await pump(
      tester,
      walking(points: 0),
      Scaffold(body: WalkView(onFinish: () {})),
    );
    expect(calls, [true]);
    expect(find.text('The map is drawn here as you walk.'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    expect(calls, [true, false]);
  });
}
