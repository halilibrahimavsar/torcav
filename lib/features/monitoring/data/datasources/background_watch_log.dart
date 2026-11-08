import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/storage/hive_storage_service.dart';
import '../../domain/entities/background_finding.dart';

/// The imported background-check findings, kept in the encrypted Hive box
/// so the Status screen can say what happened while the app was closed.
///
/// Small and bounded: the newest [maxEntries] findings, oldest dropped.
@lazySingleton
class BackgroundWatchLog {
  BackgroundWatchLog(this._storage);

  static const storageKey = 'background_watch_log';
  static const maxEntries = 200;

  final HiveStorageService _storage;

  List<BackgroundFinding> all() {
    final raw = _storage.get<String>(storageKey);
    if (raw == null || raw.isEmpty) return const [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];
      final findings = <BackgroundFinding>[];
      for (final entry in decoded) {
        if (entry is! Map) continue;
        final finding = BackgroundFinding.fromJson(entry);
        if (finding != null) findings.add(finding);
      }
      return findings;
    } on FormatException {
      return const [];
    }
  }

  /// Findings seen at or after [since], oldest first.
  List<BackgroundFinding> since(DateTime since) =>
      all().where((f) => !f.at.isBefore(since)).toList();

  /// Appends [findings], skipping ones already logged. Returns how many
  /// were new.
  Future<int> addAll(List<BackgroundFinding> findings) async {
    final existing = all();
    final known = existing.toSet();
    final fresh = findings.where((f) => !known.contains(f)).toList();
    if (fresh.isEmpty) return 0;
    final merged = [...existing, ...fresh]
      ..sort((a, b) => a.at.compareTo(b.at));
    final kept =
        merged.length > maxEntries
            ? merged.sublist(merged.length - maxEntries)
            : merged;
    await _storage.save(
      storageKey,
      jsonEncode([for (final f in kept) f.toJson()]),
    );
    return fresh.length;
  }

  Future<void> clear() => _storage.delete(storageKey);
}
