import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/errors/failures.dart';
import 'package:torcav/features/heatmap/domain/entities/heatmap_point.dart';
import 'package:torcav/features/heatmap/domain/entities/heatmap_session.dart';
import 'package:torcav/features/heatmap/domain/repositories/heatmap_repository.dart';
import 'package:torcav/features/heatmap/domain/usecases/record_heatmap_point_usecase.dart';

class _MockRepository extends Mock implements HeatmapRepository {}

class _FakeSession extends Fake implements HeatmapSession {}

HeatmapPoint _point({double x = 1, int rssi = -60}) => HeatmapPoint(
  floorX: x,
  floorY: 2,
  heading: 90,
  rssi: rssi,
  timestamp: DateTime(2026, 9, 5),
  ssid: 'Lab AP',
  bssid: 'AA:BB:CC:DD:EE:FF',
);

HeatmapSession _session({String id = 's1', List<HeatmapPoint>? points}) =>
    HeatmapSession(
      id: id,
      name: 'Ev',
      points: points ?? const [],
      createdAt: DateTime(2026, 9, 3),
    );

void main() {
  late _MockRepository repository;
  late RecordHeatmapPointUsecase usecase;

  setUpAll(() => registerFallbackValue(_FakeSession()));

  setUp(() {
    repository = _MockRepository();
    usecase = RecordHeatmapPointUsecase(repository);
    when(
      () => repository.saveSession(any()),
    ).thenAnswer((_) async => const Right(unit));
  });

  Future<Either<Failure, HeatmapSession>> record({
    String sessionId = 's1',
    HeatmapPoint? point,
  }) => usecase(
    sessionId: sessionId,
    sessionName: 'Ev',
    point: point ?? _point(),
  );

  test('appends to the session it was given', () async {
    when(() => repository.getSessions()).thenAnswer(
      (_) async => Right([
        _session(points: [_point(x: 9, rssi: -50)]),
      ]),
    );

    final result = await record();

    final saved =
        verify(() => repository.saveSession(captureAny())).captured.single
            as HeatmapSession;
    expect(saved.points, hasLength(2));
    expect(saved.points.first.floorX, 9, reason: 'existing point kept');
    expect(saved.points.last.floorX, 1, reason: 'new point appended');
    expect(result.isRight(), isTrue);
  });

  test('starts a session when the id is not among the stored ones', () async {
    when(
      () => repository.getSessions(),
    ).thenAnswer((_) async => Right([_session(id: 'other')]));

    await record(sessionId: 'brand-new');

    final saved =
        verify(() => repository.saveSession(captureAny())).captured.single
            as HeatmapSession;
    expect(saved.id, 'brand-new');
    expect(saved.name, 'Ev');
    expect(saved.points, hasLength(1));
  });

  test('starts a session when there are none at all', () async {
    when(
      () => repository.getSessions(),
    ).thenAnswer((_) async => const Right(<HeatmapSession>[]));

    await record();

    final saved =
        verify(() => repository.saveSession(captureAny())).captured.single
            as HeatmapSession;
    expect(saved.id, 's1');
    expect(saved.points, hasLength(1));
  });

  test('leaves the stored session object untouched', () async {
    // A survey in progress is read back repeatedly; mutating the list in
    // place would make every earlier read grow behind the caller's back.
    final stored = _session(points: [_point(x: 9)]);
    when(
      () => repository.getSessions(),
    ).thenAnswer((_) async => Right([stored]));

    await record();

    expect(stored.points, hasLength(1));
  });

  test('a failed read never reaches storage', () async {
    when(
      () => repository.getSessions(),
    ).thenAnswer((_) async => const Left(CacheFailure('db gone')));

    final result = await record();

    expect(result.isLeft(), isTrue);
    verifyNever(() => repository.saveSession(any()));
  });

  test('a failed write is reported, not swallowed', () async {
    when(
      () => repository.getSessions(),
    ).thenAnswer((_) async => Right([_session()]));
    when(
      () => repository.saveSession(any()),
    ).thenAnswer((_) async => const Left(CacheFailure('disk full')));

    final result = await record();

    expect(result.isLeft(), isTrue);
    result.fold(
      (f) => expect(f.message, contains('disk full')),
      (_) => fail('a failed write must not read as success'),
    );
  });

  test('returns the session as it now stands, not as it was read', () async {
    when(
      () => repository.getSessions(),
    ).thenAnswer((_) async => Right([_session()]));

    final result = await record(point: _point(rssi: -77));

    result.fold(
      (_) => fail('expected success'),
      (session) => expect(session.points.single.rssi, -77),
    );
  });
}
