import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/storage/hive_storage_service.dart';
import 'package:torcav/features/monitoring/data/datasources/background_watch_log.dart';
import 'package:torcav/features/monitoring/domain/entities/background_finding.dart';

class _MockHive extends Mock implements HiveStorageService {}

void main() {
  late _MockHive hive;
  late BackgroundWatchLog log;
  String? stored;

  setUp(() {
    hive = _MockHive();
    stored = null;
    when(
      () => hive.get<String>(BackgroundWatchLog.storageKey),
    ).thenAnswer((_) => stored);
    when(() => hive.save(BackgroundWatchLog.storageKey, any())).thenAnswer((
      inv,
    ) async {
      stored = inv.positionalArguments[1] as String;
    });
    log = BackgroundWatchLog(hive);
  });

  BackgroundFinding at(int hour, [BackgroundFindingKind? kind]) =>
      BackgroundFinding(
        kind: kind ?? BackgroundFindingKind.weakSignal,
        at: DateTime(2026, 11, 9, hour),
        rssi: -80,
      );

  test('round-trips findings through the encrypted box', () async {
    final restored = BackgroundFinding(
      kind: BackgroundFindingKind.internetRestored,
      at: DateTime(2026, 11, 9, 5),
      since: DateTime(2026, 11, 9, 4),
    );
    expect(await log.addAll([at(3), restored]), 2);
    expect(log.all(), [at(3), restored]);
  });

  test('the same finding imported twice is kept once', () async {
    await log.addAll([at(3)]);
    expect(await log.addAll([at(3), at(4)]), 1);
    expect(log.all(), hasLength(2));
  });

  test('only the newest entries are kept', () async {
    final many = [
      for (var i = 0; i < BackgroundWatchLog.maxEntries + 5; i++)
        BackgroundFinding(
          kind: BackgroundFindingKind.weakSignal,
          at: DateTime(2026).add(Duration(minutes: i)),
        ),
    ];
    await log.addAll(many);
    final kept = log.all();
    expect(kept, hasLength(BackgroundWatchLog.maxEntries));
    expect(kept.first, many[5]);
  });

  test('since() filters by time', () async {
    await log.addAll([at(1), at(5), at(9)]);
    expect(log.since(DateTime(2026, 11, 9, 5)), [at(5), at(9)]);
  });

  test('a corrupted entry reads as an empty log, not a crash', () {
    stored = '{not json';
    expect(log.all(), isEmpty);
  });
}
