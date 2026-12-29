import 'dart:async';

import 'package:injectable/injectable.dart';

import '../../../../core/network/network_context_type.dart';
import '../../../../core/storage/app_database.dart';
import '../../domain/entities/measured_on.dart';
import '../../domain/entities/speed_test_result.dart';
import '../../domain/repositories/speed_test_history_repository.dart';

@LazySingleton(as: SpeedTestHistoryRepository)
class SpeedTestHistoryRepositoryImpl implements SpeedTestHistoryRepository {
  final AppDatabase _db;
  SpeedTestHistoryRepositoryImpl(this._db);

  static const _table = 'speed_test_results';

  final StreamController<void> _changes = StreamController<void>.broadcast();

  @override
  Stream<void> get changes => _changes.stream;

  @override
  Future<void> save(SpeedTestResult result) async {
    final db = await _db.database;
    await db.insert(_table, {
      'recorded_at': result.recordedAt.toIso8601String(),
      'latency_ms': result.latencyMs,
      'jitter_ms': result.jitterMs,
      'download_mbps': result.downloadMbps,
      'upload_mbps': result.uploadMbps,
      'packet_loss': result.packetLoss,
      'loaded_latency_ms': result.loadedLatencyMs,
      ..._contextRow(result.measuredOn),
    });
    _changes.add(null);
  }

  @override
  Future<List<SpeedTestResult>> getRecent({int limit = 20}) async {
    final db = await _db.database;
    final rows = await db.query(
      _table,
      orderBy: 'recorded_at DESC',
      limit: limit,
    );
    return rows.map(_fromRow).toList();
  }

  @override
  Future<void> deleteById(int id) async {
    final db = await _db.database;
    await db.delete(_table, where: 'id = ?', whereArgs: [id]);
    _changes.add(null);
  }

  @override
  Future<void> deleteAll() async {
    final db = await _db.database;
    await db.delete(_table);
    _changes.add(null);
  }

  SpeedTestResult _fromRow(Map<String, dynamic> row) => SpeedTestResult(
    id: row['id'] as int?,
    recordedAt: DateTime.parse(row['recorded_at'] as String),
    latencyMs: (row['latency_ms'] as num).toDouble(),
    jitterMs: (row['jitter_ms'] as num).toDouble(),
    downloadMbps: (row['download_mbps'] as num).toDouble(),
    uploadMbps: (row['upload_mbps'] as num).toDouble(),
    packetLoss: (row['packet_loss'] as num?)?.toDouble() ?? 0.0,
    loadedLatencyMs: (row['loaded_latency_ms'] as num?)?.toDouble() ?? 0.0,
    measuredOn: MeasuredOn(
      link: MeasuredLink.fromKey(row['link'] as String?),
      ssid: row['ssid'] as String?,
      bssid: row['bssid'] as String?,
      rssi: row['rssi'] as int?,
      linkSpeedMbps: row['link_speed_mbps'] as int?,
      context: _contextFromKey(row['network_context'] as String?),
      carrier: row['carrier'] as String?,
      generation: row['generation'] as String?,
    ),
  );

  static Map<String, Object?> _contextRow(MeasuredOn on) => {
    'link': on.link == MeasuredLink.unknown ? null : on.link.key,
    'ssid': on.ssid,
    'bssid': on.bssid,
    'rssi': on.rssi,
    'link_speed_mbps': on.linkSpeedMbps,
    'network_context': on.context?.name,
    'carrier': on.carrier,
    'generation': on.generation,
  };

  static NetworkContextType? _contextFromKey(String? key) {
    for (final value in NetworkContextType.values) {
      if (value.name == key) return value;
    }
    return null;
  }
}
