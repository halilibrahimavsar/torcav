import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/features/heatmap/domain/entities/heatmap_session.dart';
import 'package:torcav/features/heatmap/domain/entities/position_update.dart';
import 'package:torcav/features/heatmap/domain/entities/survey_gate.dart';
import 'package:torcav/features/heatmap/domain/repositories/barometer_source.dart';
import 'package:torcav/features/heatmap/domain/repositories/heatmap_repository.dart';
import 'package:torcav/features/heatmap/domain/services/heatmap_manager.dart';
import 'package:torcav/features/heatmap/domain/services/position_tracker.dart';
import 'package:torcav/features/heatmap/domain/services/signal_tracker.dart';

class _MockSignalTracker extends Mock implements SignalTracker {}

class _MockPositionTracker extends Mock implements PositionTracker {}

class _MockRepository extends Mock implements HeatmapRepository {}

class _MockBarometer extends Mock implements BarometerDataSource {}

class _FakeSession extends Fake implements HeatmapSession {}

/// A signal reading the manager will accept as current.
SignalState _freshSignal({
  String? bssid = 'AA:BB:CC:DD:EE:FF',
  String? ssid = 'Lab AP',
  int? rssi = -58,
  DateTime? at,
}) => SignalState(
  targetBssid: bssid,
  targetSsid: ssid,
  currentRssi: rssi,
  lastSignalAt: at ?? DateTime.now(),
  sampleCount: 4,
  stdDev: 1.5,
);

const _candidate = PointCandidate(x: 1, y: 2, heading: 90, isStep: true);

void main() {
  late _MockSignalTracker signal;
  late _MockPositionTracker position;
  late _MockRepository repository;
  late _MockBarometer barometer;
  late StreamController<SignalState> signalStates;
  late StreamController<PointCandidate> candidates;
  late HeatmapManager manager;

  setUpAll(() => registerFallbackValue(_FakeSession()));

  setUp(() {
    signal = _MockSignalTracker();
    position = _MockPositionTracker();
    repository = _MockRepository();
    barometer = _MockBarometer();
    signalStates = StreamController<SignalState>.broadcast();
    candidates = StreamController<PointCandidate>.broadcast();

    when(() => signal.stateStream).thenAnswer((_) => signalStates.stream);
    when(() => signal.start(any(), any())).thenAnswer((_) async {});
    when(() => signal.stop()).thenReturn(null);
    when(() => position.candidateStream).thenAnswer((_) => candidates.stream);
    when(
      () => position.rawPositionStream,
    ).thenAnswer((_) => const Stream<PositionUpdate>.empty());
    when(() => position.start(any(), any())).thenReturn(null);
    when(() => position.stop()).thenReturn(null);
    when(() => position.markPointRecorded(any(), any())).thenReturn(null);
    when(() => position.setPosition(any(), any())).thenReturn(null);
    when(() => position.realign()).thenReturn(null);
    when(
      () => position.shouldRecordPoint(any(), any(), any(), any()),
    ).thenReturn(true);
    when(() => barometer.stopTracking()).thenReturn(null);
    when(
      () => repository.saveSession(any()),
    ).thenAnswer((_) async => const Right(unit));

    manager = HeatmapManager(signal, position, repository, barometer);
  });

  tearDown(() {
    manager.dispose();
    signalStates.close();
    candidates.close();
  });

  Future<void> settle() => Future<void>.delayed(Duration.zero);

  Future<void> startWithFreshSignal() async {
    await manager.startSession('Ev', 'AA:BB:CC:DD:EE:FF', 'Lab AP');
    signalStates.add(_freshSignal());
    await settle();
  }

  group('session lifecycle', () {
    test('starting opens a session and both trackers', () async {
      await manager.startSession('Ev', 'AA:BB', 'Lab AP');

      expect(manager.currentSession, isNotNull);
      expect(manager.currentSession!.name, 'Ev');
      expect(manager.currentSession!.points, isEmpty);
      verify(() => signal.start('AA:BB', 'Lab AP')).called(1);
      verify(() => position.start(0.0, 0.0)).called(1);
    });

    test('stopping saves the session and clears it', () async {
      await manager.startSession('Ev', null, null);
      final stopped = await manager.stopSession();

      expect(stopped, isNotNull);
      expect(manager.currentSession, isNull);
      verify(() => repository.saveSession(stopped!)).called(1);
      verify(() => signal.stop()).called(1);
      verify(() => position.stop()).called(1);
    });

    test('discarding stops everything but saves nothing', () async {
      // The whole point of discard: a survey the user abandoned must not
      // reach storage.
      await manager.startSession('Ev', null, null);
      manager.discardSession();

      expect(manager.currentSession, isNull);
      verifyNever(() => repository.saveSession(any()));
      verify(() => signal.stop()).called(1);
    });

    test('stopping without a session saves nothing', () async {
      expect(await manager.stopSession(), isNull);
      verifyNever(() => repository.saveSession(any()));
    });
  });

  group('automatic sampling', () {
    test('walking while on another access point keeps saying why', () async {
      final gates = <SurveyGate>[];
      final sub = manager.gateStream.listen(gates.add);
      await startWithFreshSignal();
      // The tracker drops the reading when the phone roams away.
      signalStates.add(_freshSignal(rssi: null));
      await settle();
      candidates.add(_candidate);
      await settle();

      expect(gates.last, SurveyGate.noConnectedBssid);
      expect(manager.currentSession!.points, isEmpty);
      await sub.cancel();
    });

    test('a step candidate with a fresh signal becomes a point', () async {
      await startWithFreshSignal();

      candidates.add(_candidate);
      await settle();

      final points = manager.currentSession!.points;
      expect(points, hasLength(1));
      expect(points.single.floorX, 1);
      expect(points.single.floorY, 2);
      expect(points.single.rssi, -58);
      expect(points.single.ssid, 'Lab AP');
      verify(() => position.markPointRecorded(1, 2)).called(1);
    });

    test('a stale signal records nothing and says why', () async {
      await manager.startSession('Ev', null, null);
      signalStates.add(
        _freshSignal(at: DateTime.now().subtract(const Duration(seconds: 10))),
      );
      await settle();

      final gates = <SurveyGate>[];
      final sub = manager.gateStream.listen(gates.add);
      candidates.add(_candidate);
      await settle();

      expect(manager.currentSession!.points, isEmpty);
      expect(gates, contains(SurveyGate.staleSignal));
      await sub.cancel();
    });

    test('nothing is recorded before a session exists', () async {
      signalStates.add(_freshSignal());
      candidates.add(_candidate);
      await settle();

      expect(manager.currentSession, isNull);
      verifyNever(() => position.markPointRecorded(any(), any()));
    });

    test('turning auto sampling off stops the recording', () async {
      await startWithFreshSignal();
      manager.setAutoSamplingEnabled(false);

      candidates.add(_candidate);
      await settle();

      expect(manager.currentSession!.points, isEmpty);
    });

    test('a candidate too close to the last point is skipped', () async {
      // Standing still would otherwise pile hundreds of readings onto one
      // spot and skew the map there.
      when(
        () => position.shouldRecordPoint(any(), any(), any(), any()),
      ).thenReturn(false);
      await startWithFreshSignal();

      candidates.add(_candidate);
      await settle();

      expect(manager.currentSession!.points, isEmpty);
      verifyNever(() => position.markPointRecorded(any(), any()));
    });
  });

  group('manual recording', () {
    test('works even while auto sampling is off', () async {
      await manager.startSession('Ev', null, null);
      manager.setAutoSamplingEnabled(false);

      manager.recordPoint(
        floorX: 3,
        floorY: 4,
        heading: 180,
        rssi: -70,
        timestamp: DateTime(2026, 9, 5),
        ssid: 'Lab AP',
        bssid: 'AA:BB',
        floor: 1,
        sampleCount: 2,
        rssiStdDev: 0.5,
      );

      final point = manager.currentSession!.points.single;
      expect(point.floorX, 3);
      expect(point.rssi, -70);
      expect(point.floor, 1);
    });

    test('is ignored when no session is running', () {
      manager.recordPoint(
        floorX: 3,
        floorY: 4,
        heading: 0,
        rssi: -70,
        timestamp: DateTime(2026, 9, 5),
        ssid: '',
        bssid: '',
        floor: 0,
        sampleCount: 0,
        rssiStdDev: 0,
      );

      expect(manager.currentSession, isNull);
    });
  });

  group('survey gate', () {
    // The manager only listens to the signal tracker once a session is open,
    // so the gate says nothing before that.
    setUp(() => manager.startSession('Ev', null, null));

    Future<SurveyGate> gateFor(SignalState state) async {
      final gates = <SurveyGate>[];
      final sub = manager.gateStream.listen(gates.add);
      signalStates.add(state);
      await settle();
      await sub.cancel();
      return gates.last;
    }

    test('no connected AP blocks the survey', () async {
      expect(
        await gateFor(_freshSignal(bssid: null)),
        SurveyGate.noConnectedBssid,
      );
    });

    test('a connected AP with no reading yet also blocks', () async {
      expect(
        await gateFor(_freshSignal(rssi: null)),
        SurveyGate.noConnectedBssid,
      );
    });

    test('a signal too weak to trust is flagged', () async {
      expect(await gateFor(_freshSignal(rssi: -90)), SurveyGate.weakSignal);
    });

    test('a usable reading opens the gate', () async {
      expect(await gateFor(_freshSignal()), SurveyGate.none);
    });

    test('an old reading is stale even when everything else is fine', () async {
      expect(
        await gateFor(
          _freshSignal(at: DateTime.now().subtract(const Duration(minutes: 1))),
        ),
        SurveyGate.staleSignal,
      );
    });
  });

  group('position control', () {
    test('realigning heading forwards to the tracker', () async {
      manager.realignHeading();
      verify(() => position.realign()).called(1);
    });
  });
}
