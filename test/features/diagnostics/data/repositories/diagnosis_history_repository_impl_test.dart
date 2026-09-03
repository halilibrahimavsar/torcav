import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:torcav/core/storage/app_database.dart';
import 'package:torcav/features/diagnostics/data/repositories/diagnosis_history_repository_impl.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_evidence.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_record.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnostic_action.dart';
import 'package:torcav/features/diagnostics/domain/entities/root_cause_category.dart';

class _MockAppDatabase extends Mock implements AppDatabase {}

DiagnosisRecord record({
  DateTime? at,
  RootCauseCategory cause = RootCauseCategory.crowdedChannel,
  List<DiagnosisEvidence> evidence = const [],
}) => DiagnosisRecord(
  recordedAt: at ?? DateTime(2026, 9, 4, 12),
  primaryCause: cause,
  primarySeverity: 0.72,
  evidence: evidence,
  ssid: 'Lab AP',
  rssi: -58,
  channel: 11,
  neighbourCount: 7,
  downloadMbps: 42.8,
  uploadMbps: 12.4,
  latencyMs: 18,
  loadedLatencyMs: 95,
  dnsName: 'Cloudflare',
  dnsLatencyMs: 14,
);

void main() {
  late Database db;
  late _MockAppDatabase mockAppDb;
  late DiagnosisHistoryRepositoryImpl repo;

  setUpAll(sqfliteFfiInit);

  setUp(() async {
    db = await databaseFactoryFfi.openDatabase(
      inMemoryDatabasePath,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: (db, _) async {
          await db.execute('''
            CREATE TABLE diagnosis_results (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              recorded_at TEXT NOT NULL,
              primary_cause TEXT NOT NULL,
              primary_severity REAL NOT NULL,
              evidence_json TEXT NOT NULL,
              ssid TEXT,
              rssi INTEGER,
              channel INTEGER,
              neighbour_count INTEGER,
              download_mbps REAL,
              upload_mbps REAL,
              latency_ms REAL,
              loaded_latency_ms REAL,
              dns_name TEXT,
              dns_latency_ms INTEGER
            )
          ''');
        },
      ),
    );
    mockAppDb = _MockAppDatabase();
    when(() => mockAppDb.database).thenAnswer((_) async => db);
    repo = DiagnosisHistoryRepositoryImpl(mockAppDb);
  });

  tearDown(() async => db.close());

  test('a saved run comes back with every field intact', () async {
    await repo.save(record());

    final stored = await repo.latest();

    expect(stored, isNotNull);
    expect(stored!.primaryCause, RootCauseCategory.crowdedChannel);
    expect(stored.primarySeverity, closeTo(0.72, 1e-9));
    expect(stored.recordedAt, DateTime(2026, 9, 4, 12));
    expect(stored.ssid, 'Lab AP');
    expect(stored.rssi, -58);
    expect(stored.channel, 11);
    expect(stored.neighbourCount, 7);
    expect(stored.downloadMbps, 42.8);
    expect(stored.uploadMbps, 12.4);
    expect(stored.latencyMs, 18);
    expect(stored.loadedLatencyMs, 95);
    expect(stored.dnsName, 'Cloudflare');
    expect(stored.dnsLatencyMs, 14);
    expect(stored.inducedLatencyMs, 77);
  });

  test('evidence survives the round trip, actions included', () async {
    await repo.save(
      record(
        evidence: const [
          DiagnosisEvidence(
            category: RootCauseCategory.crowdedChannel,
            severity: 0.72,
            metricKey: 'sdMetricChannel',
            metricParams: {'channel': 11, 'score': '3.1'},
            thresholdKey: 'sdThresholdChannel',
            thresholdParams: {'healthy': '7.0', 'severe': '3.0'},
            actions: [
              DiagnosticAction(labelKey: 'speedDoctorActionChangeChannel'),
              DiagnosticAction(
                labelKey: 'speedDoctorActionEnableQos',
                deepLinkRoute: 'router-hardening',
              ),
            ],
          ),
        ],
      ),
    );

    final stored = await repo.latest();
    final evidence = stored!.evidence.single;

    expect(evidence.category, RootCauseCategory.crowdedChannel);
    expect(evidence.severity, closeTo(0.72, 1e-9));
    expect(evidence.metricKey, 'sdMetricChannel');
    expect(evidence.metricParams, {'channel': 11, 'score': '3.1'});
    expect(evidence.thresholdParams, {'healthy': '7.0', 'severe': '3.0'});
    expect(evidence.actions, hasLength(2));
    expect(evidence.actions.last.deepLinkRoute, 'router-hardening');
  });

  test('getRecent returns newest first', () async {
    await repo.save(record(at: DateTime(2026, 9, 10)));
    await repo.save(
      record(at: DateTime(2026, 9, 12), cause: RootCauseCategory.slowDns),
    );
    await repo.save(
      record(at: DateTime(2026, 9, 11), cause: RootCauseCategory.bufferbloat),
    );

    final rows = await repo.getRecent();

    expect(rows.map((r) => r.recordedAt), [
      DateTime(2026, 9, 12),
      DateTime(2026, 9, 11),
      DateTime(2026, 9, 10),
    ]);
    expect(rows.first.primaryCause, RootCauseCategory.slowDns);
  });

  test('latest is null before the user has ever run one', () async {
    expect(await repo.latest(), isNull);
  });

  test('an unreadable evidence blob costs the evidence, not the row', () async {
    await db.insert('diagnosis_results', {
      'recorded_at': DateTime(2026, 9, 4).toIso8601String(),
      'primary_cause': 'weakSignal',
      'primary_severity': 0.5,
      'evidence_json': 'not json at all',
    });

    final stored = await repo.latest();

    expect(stored!.primaryCause, RootCauseCategory.weakSignal);
    expect(stored.evidence, isEmpty);
  });

  test('a cause written by a newer build degrades to healthy', () async {
    await db.insert('diagnosis_results', {
      'recorded_at': DateTime(2026, 9, 4).toIso8601String(),
      'primary_cause': 'somethingInventedLater',
      'primary_severity': 0.5,
      'evidence_json': '[]',
    });

    expect((await repo.latest())!.primaryCause, RootCauseCategory.healthy);
  });

  test('deleteAll empties the history and notifies listeners', () async {
    await repo.save(record());
    final notified = expectLater(repo.changes, emits(anything));

    await repo.deleteAll();

    await notified;
    expect(await repo.getRecent(), isEmpty);
  });
}
