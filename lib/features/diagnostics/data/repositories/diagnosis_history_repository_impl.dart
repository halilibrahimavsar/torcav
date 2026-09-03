import 'dart:async';
import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/storage/app_database.dart';
import '../../domain/entities/diagnosis_evidence.dart';
import '../../domain/entities/diagnosis_record.dart';
import '../../domain/entities/root_cause_category.dart';
import '../../domain/repositories/diagnosis_history_repository.dart';

@LazySingleton(as: DiagnosisHistoryRepository)
class DiagnosisHistoryRepositoryImpl implements DiagnosisHistoryRepository {
  DiagnosisHistoryRepositoryImpl(this._db);

  final AppDatabase _db;

  static const _table = 'diagnosis_results';

  final StreamController<void> _changes = StreamController<void>.broadcast();

  @override
  Stream<void> get changes => _changes.stream;

  @override
  Future<void> save(DiagnosisRecord record) async {
    final db = await _db.database;
    await db.insert(_table, {
      'recorded_at': record.recordedAt.toIso8601String(),
      'primary_cause': record.primaryCause.storageKey,
      'primary_severity': record.primarySeverity,
      'evidence_json': jsonEncode(
        record.evidence.map((e) => e.toJson()).toList(),
      ),
      'ssid': record.ssid,
      'rssi': record.rssi,
      'channel': record.channel,
      'neighbour_count': record.neighbourCount,
      'download_mbps': record.downloadMbps,
      'upload_mbps': record.uploadMbps,
      'latency_ms': record.latencyMs,
      'loaded_latency_ms': record.loadedLatencyMs,
      'dns_name': record.dnsName,
      'dns_latency_ms': record.dnsLatencyMs,
    });
    _changes.add(null);
  }

  @override
  Future<DiagnosisRecord?> latest() async {
    final rows = await getRecent(limit: 1);
    return rows.isEmpty ? null : rows.first;
  }

  @override
  Future<List<DiagnosisRecord>> getRecent({int limit = 20}) async {
    final db = await _db.database;
    final rows = await db.query(
      _table,
      orderBy: 'recorded_at DESC',
      limit: limit,
    );
    return rows.map(_fromRow).toList();
  }

  @override
  Future<void> deleteAll() async {
    final db = await _db.database;
    await db.delete(_table);
    _changes.add(null);
  }

  DiagnosisRecord _fromRow(Map<String, dynamic> row) => DiagnosisRecord(
    id: row['id'] as int?,
    recordedAt: DateTime.parse(row['recorded_at'] as String),
    primaryCause: rootCauseFromStorageKey(row['primary_cause'] as String?),
    primarySeverity: (row['primary_severity'] as num?)?.toDouble() ?? 0,
    evidence: _decodeEvidence(row['evidence_json'] as String?),
    ssid: row['ssid'] as String?,
    rssi: row['rssi'] as int?,
    channel: row['channel'] as int?,
    neighbourCount: row['neighbour_count'] as int?,
    downloadMbps: (row['download_mbps'] as num?)?.toDouble(),
    uploadMbps: (row['upload_mbps'] as num?)?.toDouble(),
    latencyMs: (row['latency_ms'] as num?)?.toDouble(),
    loadedLatencyMs: (row['loaded_latency_ms'] as num?)?.toDouble(),
    dnsName: row['dns_name'] as String?,
    dnsLatencyMs: row['dns_latency_ms'] as int?,
  );

  /// A row whose blob cannot be parsed still has a usable verdict in its own
  /// columns, so a decode failure costs the evidence list rather than the
  /// whole history.
  List<DiagnosisEvidence> _decodeEvidence(String? json) {
    if (json == null || json.isEmpty) return const [];
    try {
      final decoded = jsonDecode(json);
      if (decoded is! List) return const [];
      return decoded
          .whereType<Map<dynamic, dynamic>>()
          .map((e) => DiagnosisEvidence.fromJson(e.cast<String, dynamic>()))
          .toList();
    } catch (_) {
      return const [];
    }
  }
}
