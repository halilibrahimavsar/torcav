import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:wifi_scan/wifi_scan.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/platform/wifi_extended_channel.dart';
import '../../domain/entities/scan_request.dart';
import '../../domain/entities/scan_snapshot.dart';
import '../../domain/entities/wifi_network.dart';
import 'scan_snapshot_builder.dart';
import 'wifi_data_source.dart';
import 'package:torcav/core/settings/app_settings_store.dart';

@lazySingleton
class AndroidWifiDataSource implements WifiDataSource {
  final ScanSnapshotBuilder _snapshotBuilder;
  final AppSettingsStore _settingsStore;
  final WiFiScan _wifiScan;

  AndroidWifiDataSource(
    this._snapshotBuilder,
    this._settingsStore,
    this._wifiScan,
  );

  /// How long a requested scan may take before we stop waiting and read the
  /// cache instead. A dual-band scan takes 2–4 s; 6 GHz and DFS channels can
  /// stretch that, so leave headroom.
  static const freshScanTimeout = Duration(seconds: 8);

  /// Requests a scan and waits until Android has delivered its results.
  ///
  /// `startScan()` only queues a scan: reading right after it returns the
  /// *previous* scan, which is how the app used to show stale networks while
  /// calling them fresh. This waits for results newer than what was cached
  /// before the request. Returns false when the OS refused or throttled the
  /// scan, or nothing new arrived within [timeout] — the caller then reads
  /// the cache and labels it as such.
  @visibleForTesting
  static Future<bool> requestFreshScan(
    WiFiScan wifiScan, {
    Duration timeout = freshScanTimeout,
  }) async {
    try {
      if (await wifiScan.canStartScan() != CanStartScan.yes) return false;
    } catch (_) {
      return false;
    }

    // The plugin replays the cached list to every new listener, so "an
    // event arrived" proves nothing; "an access point was seen after the
    // newest cached sighting" does.
    int? cachedNewest;
    try {
      cachedNewest = _newestSighting(await wifiScan.getScannedResults());
    } catch (_) {
      cachedNewest = null;
    }

    final fresh = Completer<bool>();
    StreamSubscription<List<WiFiAccessPoint>>? sub;
    try {
      sub = wifiScan.onScannedResultsAvailable.listen(
        (results) {
          final newest = _newestSighting(results);
          final isNew =
              newest != null && (cachedNewest == null || newest > cachedNewest);
          if (isNew && !fresh.isCompleted) fresh.complete(true);
        },
        onError: (Object _) {
          if (!fresh.isCompleted) fresh.complete(false);
        },
      );
      if (!await wifiScan.startScan()) return false;
      return await fresh.future.timeout(timeout, onTimeout: () => false);
    } catch (_) {
      return false;
    } finally {
      await sub?.cancel();
    }
  }

  /// Newest "last seen" time (µs since boot) in a result list.
  static int? _newestSighting(List<WiFiAccessPoint> results) {
    int? newest;
    for (final ap in results) {
      final ts = ap.timestamp;
      if (ts != null && (newest == null || ts > newest)) newest = ts;
    }
    return newest;
  }

  @override
  Future<List<WifiNetwork>> scanNetworks({ScanRequest? request}) async {
    final snapshot = await scanSnapshot(request ?? const ScanRequest());
    return snapshot.toLegacyNetworks();
  }

  @override
  Future<ScanSnapshot> scanSnapshot(ScanRequest request) async {
    if (!Platform.isAndroid) {
      throw const ScanFailure('Android scanner is only supported on Android');
    }

    final hasPermission = await Permission.location.status.isGranted;
    if (!hasPermission) {
      throw const PermissionFailure(
        'Location permission required for Wi-Fi scanning',
        messageKey: 'failureLocationPermission',
      );
    }

    // ENFORCEMENT: If strictSafetyMode is ON, we disable hidden SSID scanning
    // regardless of the request parameter to prevent active probing.
    final effectiveIncludeHidden =
        _settingsStore.value.strictSafetyMode ? false : request.includeHidden;

    final passCount = max(1, request.passes);
    final passResults = <List<WifiNetwork>>[];
    var anyPassTriggeredFreshScan = false;

    for (var pass = 0; pass < passCount; pass++) {
      // Try to trigger a fresh scan and wait for it; if the OS throttles or
      // refuses it, fall back to the cached results (and say so). Android
      // 9+ limits foreground scans to ~4 per 2 minutes.
      final triggeredFreshScan = await requestFreshScan(_wifiScan);
      if (triggeredFreshScan) {
        anyPassTriggeredFreshScan = true;
      } else if (pass > 0) {
        // No point in more passes if we can't trigger new scans.
        break;
      }

      // Read whatever results the OS has (fresh or cached).
      final canGetResults = await _wifiScan.canGetScannedResults();
      if (canGetResults != CanGetScannedResults.yes) {
        throw const ScanFailure(
          'Cannot retrieve Wi-Fi scan results. '
          'Please ensure Location is enabled in system settings.',
          messageKey: 'failureScanUnavailable',
        );
      }

      final results = await _wifiScan.getScannedResults();

      if (results.isEmpty && pass == 0) {
        throw const ScanFailure(
          'No Wi-Fi networks found. '
          'Ensure Wi-Fi and Location services are enabled.',
          messageKey: 'failureNoNetworksFound',
        );
      }

      // Fetch extended fields (channel width, WiFi standard, WPS, PMF)
      // from the native method channel. Failures here are non-fatal.
      final extended = await WifiExtendedChannel.getExtendedResults();

      // Older Android versions leave the management-frame tags out of the
      // capability string altogether; then their absence says nothing.
      final reportsPmf = extended.values.any(
        (e) => WifiExtendedChannel.hasPmf(e['capabilities'] as String?),
      );

      final networks =
          results
              .map((result) {
                final bssid = result.bssid.toUpperCase();
                final ext = extended[bssid];
                final capabilities = ext?['capabilities'] as String?;

                return WifiNetwork(
                  ssid: result.ssid,
                  bssid: bssid,
                  signalStrength: result.level,
                  channel: _frequencyToChannel(result.frequency),
                  frequency: result.frequency,
                  security: _mapCapabilitiesToSecurity(
                    capabilities ?? result.capabilities,
                  ),
                  isHidden: result.ssid.isEmpty,
                  channelWidthMhz: WifiExtendedChannel.channelWidthToMhz(
                    ext?['channelWidth'] as int?,
                  ),
                  centerFrequencyMhz: _positiveOrNull(
                    ext?['centerFreq0'] as int?,
                  ),
                  wifiStandard: wifiStandardFromInt(
                    ext?['wifiStandard'] as int?,
                  ),
                  hasWps:
                      ext != null
                          ? WifiExtendedChannel.hasWps(capabilities)
                          : null,
                  hasPmf:
                      ext != null
                          ? pmfFromCapabilities(
                            capabilities,
                            reportsPmf: reportsPmf,
                          )
                          : null,
                  rawCapabilities: capabilities,
                  apMldMac: ext?['apMldMac'] as String?,
                );
              })
              .where(
                (network) => effectiveIncludeHidden || network.ssid.isNotEmpty,
              )
              .toList();

      passResults.add(networks);
    }

    return await _snapshotBuilder.build(
      timestamp: DateTime.now(),
      backendUsed: 'android_wifi_scan',
      interfaceName: request.interfaceName ?? 'wlan0',
      passes: passResults,
      isFromCache: !anyPassTriggeredFreshScan,
    );
  }

  /// Android reports centerFreq0 as 0 when the channel is plain 20 MHz.
  static int? _positiveOrNull(int? value) =>
      (value != null && value > 0) ? value : null;

  int _frequencyToChannel(int frequency) {
    if (frequency == 2484) {
      return 14;
    }
    if (frequency < 2484) {
      return (frequency - 2407) ~/ 5;
    }
    if (frequency >= 4910 && frequency <= 4980) {
      return (frequency - 4000) ~/ 5;
    }
    if (frequency < 5925) {
      return (frequency - 5000) ~/ 5;
    }
    if (frequency == 5935) {
      return 2; // 6 GHz channel 2 sits outside the 5950 + ch*5 grid.
    }
    if (frequency >= 5955) {
      return (frequency - 5950) ~/ 5;
    }
    return 0;
  }

  /// Whether management frames are protected; null when the platform does
  /// not say. SAE cannot be used without PMF.
  @visibleForTesting
  static bool? pmfFromCapabilities(
    String? capabilities, {
    required bool reportsPmf,
  }) {
    if (capabilities == null) return null;
    if (capabilities.toUpperCase().contains('SAE') ||
        WifiExtendedChannel.hasPmf(capabilities)) {
      return true;
    }
    return reportsPmf ? false : null;
  }

  SecurityType _mapCapabilitiesToSecurity(String capabilities) =>
      securityFromCapabilities(capabilities);

  @visibleForTesting
  static SecurityType securityFromCapabilities(String capabilities) {
    final caps = capabilities.toUpperCase();
    if (caps.trim().isEmpty) {
      // No capability data at all — claiming "open" here would raise a false
      // critical "Open Network" finding downstream.
      return SecurityType.unknown;
    }
    // 192-bit enterprise (Suite B) is WPA3 although it is announced as RSN.
    if (caps.contains('WPA3') ||
        caps.contains('SAE') ||
        caps.contains('SUITE_B') ||
        caps.contains('SUITE-B')) {
      return SecurityType.wpa3;
    }
    if (caps.contains('WPA2') || caps.contains('RSN')) {
      return SecurityType.wpa2;
    }
    if (caps.contains('WPA')) {
      return SecurityType.wpa;
    }
    if (caps.contains('WEP')) {
      return SecurityType.wep;
    }
    // WAPI is encrypted, just not a family this app can rate.
    if (caps.contains('WAPI')) {
      return SecurityType.unknown;
    }
    return SecurityType.open;
  }
}
