import 'package:injectable/injectable.dart';

import '../../../../core/storage/hive_storage_service.dart';

/// Persists user-tweakable Ping Stabilizer settings (auto-DNS, jitter
/// threshold) so toggles survive process death and app restarts.
///
/// Backed by [HiveStorageService] (the project's standard non-sensitive
/// preference layer) — no schema migration is needed because Hive boxes
/// gracefully ignore unknown keys.
@lazySingleton
class PingStabilizerSettingsStore {
  static const _kAutoDns = 'ps.autoDns';
  static const _kJitterThreshold = 'ps.jitterThresholdMs';

  final HiveStorageService _hive;

  PingStabilizerSettingsStore(this._hive);

  bool get autoSwitchDns =>
      _hive.get<bool>(_kAutoDns, defaultValue: false) ?? false;
  Future<void> setAutoSwitchDns(bool v) => _hive.save(_kAutoDns, v);

  double get jitterThresholdMs =>
      _hive.get<double>(_kJitterThreshold, defaultValue: 30.0) ?? 30.0;
  Future<void> setJitterThresholdMs(double v) =>
      _hive.save(_kJitterThreshold, v);
}
