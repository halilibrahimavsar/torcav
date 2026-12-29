import 'package:injectable/injectable.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:torcav/core/storage/hive_storage_service.dart';

import '../entities/host_scan_result.dart';

/// Which devices of a finished scan were not on this network before.
///
/// Each network has its own baseline, and the first scan of one only learns
/// it. Android hides other devices' MAC addresses, so a device is told apart
/// by its MAC where there is one, then by its name, then only by its address
/// — a nameless newcomer that takes a known address goes unnoticed.
@lazySingleton
class NewDeviceDetector {
  static const _key = 'known_devices';

  /// The list of MACs kept before baselines were per network.
  static const _legacyKey = 'known_mac_addresses';

  final HiveStorageService _storage;
  final NetworkInfo _networkInfo;

  NewDeviceDetector(this._storage, this._networkInfo);

  /// Forgets every network seen so far (part of "delete all my data").
  Future<void> clear() async {
    await _storage.delete(_key);
    await _storage.delete(_legacyKey);
  }

  /// The devices in [hosts] that the last scans of this network did not have,
  /// and remembers them all.
  Future<List<HostScanResult>> review(
    List<HostScanResult> hosts, {
    required String subnet,
  }) async {
    if (hosts.isEmpty) return const [];
    final network = '${await _ssid()}|${_prefixOf(subnet)}';
    final all = Map<String, dynamic>.from(
      _storage.get<Map<dynamic, dynamic>>(_key) ?? const {},
    );
    final stored = all[network] as List<dynamic>?;
    final known = {...?stored?.cast<String>()};

    final fresh =
        stored == null
            ? <HostScanResult>[]
            : hosts.where((h) => !_isKnown(h, known)).toList();

    all[network] = {...known, for (final h in hosts) ..._marks(h)}.toList();
    await _storage.save(_key, all);
    return fresh;
  }

  static bool _isKnown(HostScanResult host, Set<String> known) {
    if (_hasMac(host)) return known.contains('mac:${host.mac.toUpperCase()}');
    if (host.hostName.isNotEmpty) {
      // "anon": seen at this address while its name did not resolve.
      return known.contains('name:${host.hostName}') ||
          known.contains('anon:${host.ip}');
    }
    return known.contains('ip:${host.ip}');
  }

  static Iterable<String> _marks(HostScanResult host) => [
    if (_hasMac(host)) 'mac:${host.mac.toUpperCase()}',
    if (host.hostName.isEmpty) 'anon:${host.ip}' else 'name:${host.hostName}',
    'ip:${host.ip}',
  ];

  static bool _hasMac(HostScanResult host) =>
      host.mac.isNotEmpty && host.mac != '00:00:00:00:00:00';

  static String _prefixOf(String subnet) {
    final ip = subnet.split('/').first;
    final dot = ip.lastIndexOf('.');
    return dot > 0 ? ip.substring(0, dot) : ip;
  }

  Future<String> _ssid() async {
    try {
      return (await _networkInfo.getWifiName() ?? '').replaceAll('"', '');
    } catch (_) {
      return '';
    }
  }
}
