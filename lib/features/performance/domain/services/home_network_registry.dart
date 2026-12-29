import 'dart:convert';

import 'package:injectable/injectable.dart';

import '../../../../core/network/network_context_type.dart';
import '../../../../core/storage/hive_storage_service.dart';
import '../entities/measured_on.dart';
import 'scheduled_speed_probe.dart';

/// Which Wi-Fi a background speed sample was taken on.
///
/// In the background Android hides the network name, so the worker records
/// only a fingerprint of the network's addressing. Every foreground test
/// notes which name that fingerprint belongs to; the sample is then credited
/// to that network — or to none, when the app has never seen it.
@lazySingleton
class HomeNetworkRegistry {
  HomeNetworkRegistry(this._storage, this._probe);

  final HiveStorageService _storage;
  final ScheduledSpeedProbe _probe;
  static const _prefix = 'net_sig_';

  /// Notes the network [on] was measured on. Never throws.
  Future<void> remember(MeasuredOn on) async {
    if (on.link != MeasuredLink.wifi) return;
    try {
      final signature = await _probe.networkSignature();
      if (signature == null) return;
      final seen = _read(signature);
      final foreign =
          on.context == NetworkContextType.public ||
          on.context == NetworkContextType.guest;
      await _storage.save(
        '$_prefix$signature',
        jsonEncode({
          'ssid': on.ssid,
          'bssid': on.bssid,
          'context': on.context?.name,
          // Once shared with a café or a guest network, the fingerprint no
          // longer says "home".
          'foreign': foreign || seen?['foreign'] == true,
        }),
      );
    } catch (_) {
      // Without the note the sample is simply not credited to a network.
    }
  }

  /// Forgets every network noted so far.
  Future<void> clear() async {
    for (final key in _storage.keysWithPrefix(_prefix)) {
      await _storage.delete(key);
    }
  }

  /// The network behind [signature]; [MeasuredOn.unknown] when the app has
  /// not seen it, or cannot tell it from a public one.
  MeasuredOn lookup(String? signature) {
    if (signature == null) return MeasuredOn.unknown;
    final seen = _read(signature);
    if (seen == null || seen['foreign'] == true) return MeasuredOn.unknown;
    return MeasuredOn(
      link: MeasuredLink.wifi,
      ssid: seen['ssid'] as String?,
      bssid: seen['bssid'] as String?,
      context:
          NetworkContextType.values
              .where((c) => c.name == seen['context'])
              .firstOrNull,
    );
  }

  Map<String, dynamic>? _read(String signature) {
    try {
      final raw = _storage.get<String>('$_prefix$signature');
      if (raw == null) return null;
      return jsonDecode(raw) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }
}
