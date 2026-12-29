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
  static const _kDisclosureAccepted = 'ps.disclosureAccepted';

  final HiveStorageService _hive;

  PingStabilizerSettingsStore(this._hive);

  /// On unless the user turned it off: someone who does not know what a
  /// resolver is should get the fastest one without finding a switch.
  bool get autoSwitchDns =>
      _hive.get<bool>(_kAutoDns, defaultValue: true) ?? true;
  Future<void> setAutoSwitchDns(bool v) => _hive.save(_kAutoDns, v);

  double get jitterThresholdMs =>
      _hive.get<double>(_kJitterThreshold, defaultValue: 30.0) ?? 30.0;
  Future<void> setJitterThresholdMs(double v) =>
      _hive.save(_kJitterThreshold, v);

  /// The VPN disclosure was read and accepted once; it is not shown on
  /// every start.
  bool get disclosureAccepted =>
      _hive.get<bool>(_kDisclosureAccepted, defaultValue: false) ?? false;
  Future<void> setDisclosureAccepted() =>
      _hive.save(_kDisclosureAccepted, true);
}
