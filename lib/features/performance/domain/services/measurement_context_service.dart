import 'dart:async';

import 'package:injectable/injectable.dart';

import '../../../../core/network/connected_signal.dart';
import '../../../../core/network/connectivity_watcher.dart';
import '../../../../core/network/network_context_type.dart';
import '../../../../core/settings/app_settings_store.dart';
import '../../../cellular/data/services/connection_snapshot_service.dart';
import '../../../heatmap/domain/services/connected_signal_service.dart';
import '../../../../features/security/data/stores/network_context_override_store.dart';
import '../../../security/domain/services/network_context_resolver.dart';
import '../../../wifi_scan/domain/services/scan_session_store.dart';
import '../entities/measured_on.dart';
import 'home_network_registry.dart';

/// Reads where a speed test is about to run: the phone's default network
/// (the one the test's traffic takes), and its details.
///
/// Read once, when the test starts. Every source is optional — off Android,
/// without location access, or with a channel failing, the answer degrades
/// to what is known, down to [MeasuredOn.unknown]; it never throws.
@lazySingleton
class MeasurementContextService {
  MeasurementContextService(
    this._connectivity,
    this._signal,
    this._snapshots,
    this._scans,
    this._contexts,
    this._overrides,
    this._settings,
    this._networks,
  );

  final ConnectivityWatcher _connectivity;
  final ConnectedSignalService _signal;
  final ConnectionSnapshotService _snapshots;
  final ScanSessionStore _scans;
  final NetworkContextResolver _contexts;
  final NetworkContextOverrideStore _overrides;
  final AppSettingsStore _settings;
  final HomeNetworkRegistry _networks;

  Future<MeasuredOn> current() async {
    final on = await _current();
    await _networks.remember(on);
    return on;
  }

  Future<MeasuredOn> _current() async {
    try {
      final transport = await _transport();
      switch (transport) {
        case LinkTransport.cellular:
          return await _mobile();
        case LinkTransport.ethernet:
          return const MeasuredOn(link: MeasuredLink.ethernet);
        case LinkTransport.wifi:
          return await _wifi() ?? const MeasuredOn(link: MeasuredLink.wifi);
        case LinkTransport.other:
        case LinkTransport.none:
          return MeasuredOn.unknown;
        case null:
          // No connectivity callback (tests, non-Android): a Wi-Fi radio link
          // is still evidence enough.
          return await _wifi() ?? MeasuredOn.unknown;
      }
    } catch (_) {
      return MeasuredOn.unknown;
    }
  }

  Future<LinkTransport?> _transport() async {
    try {
      final state = await _connectivity.current();
      if (state != null && state.transport != LinkTransport.other) {
        return state.transport;
      }
    } catch (_) {}
    // No answer from the connectivity callback: with no Wi-Fi link and
    // mobile data on, the traffic can only be going over mobile data.
    try {
      final wifi = await _signal.getLinkSignal();
      if (wifi != null) return LinkTransport.wifi;
      final cell = await _snapshots.cellular();
      if (cell.mobileDataActive) return LinkTransport.cellular;
    } catch (_) {}
    return null;
  }

  Future<MeasuredOn> _mobile() async {
    final cell = await _snapshots.cellular();
    return MeasuredOn(
      link: MeasuredLink.mobile,
      carrier: _clean(cell.operatorName),
      generation: _clean(cell.generation),
    );
  }

  Future<MeasuredOn?> _wifi() async {
    ConnectedSignal? signal;
    try {
      signal =
          await _signal.getConnectedSignal() ?? await _signal.getLinkSignal();
    } catch (_) {
      signal = null;
    }
    if (signal == null) return null;
    final ssid = _cleanSsid(signal.ssid);
    final bssid = _cleanBssid(signal.bssid);
    return MeasuredOn(
      link: MeasuredLink.wifi,
      ssid: ssid,
      bssid: bssid,
      rssi: signal.rssi == 0 ? null : signal.rssi,
      linkSpeedMbps: signal.linkSpeedMbps > 0 ? signal.linkSpeedMbps : null,
      context: await _contextOf(bssid: bssid, ssid: ssid),
    );
  }

  /// Home / public / guest for the network being measured, the same way the
  /// Status screen decides it.
  Future<NetworkContextType> _contextOf({String? bssid, String? ssid}) async {
    if (bssid != null) {
      final override = await _overrides.get(bssid);
      if (override != null) return override;
    }
    final scanned = _scans.latest?.networks
        .map((n) => n.toWifiNetwork())
        .where(
          (n) =>
              (bssid != null && n.bssid.toLowerCase() == bssid.toLowerCase()) ||
              (ssid != null && n.ssid == ssid),
        );
    if (scanned != null && scanned.isNotEmpty) {
      return _contexts.resolve(scanned.first);
    }
    return _settings.value.defaultNetworkContext;
  }

  static String? _clean(String? value) {
    final v = value?.trim();
    return v == null || v.isEmpty ? null : v;
  }

  static String? _cleanSsid(String? raw) {
    var v = _clean(raw);
    if (v == null) return null;
    if (v.length >= 2 && v.startsWith('"') && v.endsWith('"')) {
      v = v.substring(1, v.length - 1);
    }
    if (v.isEmpty || v == '<unknown ssid>') return null;
    return v;
  }

  static String? _cleanBssid(String? raw) {
    final v = _clean(raw);
    if (v == null || v == '02:00:00:00:00:00' || v == '00:00:00:00:00:00') {
      return null;
    }
    return v;
  }
}
