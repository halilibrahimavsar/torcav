import 'package:injectable/injectable.dart';
import 'package:torcav/core/storage/hive_storage_service.dart';

/// User-given names for LAN devices ("Ayşe's iPad"), keyed by MAC.
///
/// Kept separate from [DeviceLabelOverrideStore], which corrects the device
/// *type*; a nickname is free text and never feeds the classifier. Phones
/// with per-network randomized MACs keep a stable MAC on a given network,
/// so a name survives rescans of the same Wi-Fi.
@lazySingleton
class DeviceNicknameStore {
  DeviceNicknameStore(this._storage);

  final HiveStorageService _storage;

  static const _prefix = 'lan_nick_';
  static const maxLength = 32;

  /// Placeholder MAC reported when the OS hides the real one; naming it
  /// would label every hidden device at once.
  static const _unknownMac = '00:00:00:00:00:00';

  static bool canName(String mac) => mac.isNotEmpty && mac != _unknownMac;

  String _key(String mac) => '$_prefix${mac.toUpperCase()}';

  String? get(String mac) {
    if (!canName(mac)) return null;
    return _storage.get<String>(_key(mac));
  }

  Future<void> clearAll() async {
    final keys =
        _storage.box.keys
            .where((k) => k is String && k.startsWith(_prefix))
            .toList();
    await _storage.box.deleteAll(keys);
  }

  /// Saves [name] trimmed and capped; empty or null clears the nickname.
  Future<void> set(String mac, String? name) async {
    if (!canName(mac)) return;
    final trimmed = (name ?? '').trim();
    if (trimmed.isEmpty) {
      await _storage.delete(_key(mac));
      return;
    }
    final capped =
        trimmed.length > maxLength ? trimmed.substring(0, maxLength) : trimmed;
    await _storage.save(_key(mac), capped);
  }
}
