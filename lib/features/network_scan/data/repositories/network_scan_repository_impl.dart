import 'dart:async';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/local_link.dart';
import '../../../ai/data/services/onnx_device_classifier_service.dart';
import '../../domain/entities/host_scan_result.dart';
import '../../domain/entities/network_device.dart';
import '../../domain/entities/network_scan_policy.dart';
import '../../domain/entities/network_scan_profile.dart';
import '../../domain/repositories/network_scan_repository.dart';
import '../datasources/arp_data_source.dart';
import '../datasources/mdns_data_source.dart';
import '../datasources/netbios_data_source.dart';
import '../datasources/upnp_data_source.dart';
import 'package:torcav/core/settings/app_settings_store.dart';

@LazySingleton(as: NetworkScanRepository)
class NetworkScanRepositoryImpl implements NetworkScanRepository {
  final ArpDataSource _arpDataSource;
  final MdnsDataSource _mdnsDataSource;
  final UpnpDataSource _upnpDataSource;
  final NetbiosDataSource _netbiosDataSource;
  final OnnxDeviceClassifierService _deviceClassifier;
  final AppSettingsStore _appSettingsStore;
  final LocalLink _localLink;

  NetworkScanRepositoryImpl(
    this._arpDataSource,
    this._mdnsDataSource,
    this._upnpDataSource,
    this._netbiosDataSource,
    this._deviceClassifier,
    this._appSettingsStore,
    this._localLink,
  );

  /// Why [target] may not be scanned, or null when it may. Every scan in the
  /// app passes through here: only a private range, and only while the phone
  /// is on Wi-Fi or cable — on mobile data the "local" range is the
  /// operator's network, with other subscribers in it.
  Future<ScanFailure?> _refusal(String target) async {
    if (!NetworkScanPolicy.standard.isTargetSafe(target)) {
      return const ScanFailure(
        'Target is not a private /24 or smaller.',
        messageKey: 'failureScanTargetNotLocal',
      );
    }
    if ((await _localLink.read()).isOffLan) {
      return const ScanFailure(
        'No Wi-Fi or cable network.',
        messageKey: 'failureScanNeedsLocalNetwork',
      );
    }
    return null;
  }

  @override
  Stream<Either<Failure, List<NetworkDevice>>> scanNetwork(
    String subnet,
  ) async* {
    final refusal = await _refusal(subnet);
    if (refusal != null) {
      yield Left(refusal);
      return;
    }

    final List<NetworkDevice> devices = [];

    await for (final host in _arpDataSource.discoverHostsStream(
      targetSubnet: subnet,
    )) {
      devices.add(
        NetworkDevice(
          ip: host.ip,
          mac: host.mac,
          vendor: host.vendor,
          hostName: host.hostName,
          latency: host.latency,
        ),
      );
      yield Right(List.from(devices));
    }
  }

  @override
  Stream<Either<Failure, HostScanResult>> scanWithProfile(
    String target, {
    NetworkScanProfile profile = NetworkScanProfile.fast,
    PortScanMethod method = PortScanMethod.auto,
  }) async* {
    final refusal = await _refusal(target);
    if (refusal != null) {
      yield Left(refusal);
      return;
    }

    try {
      // Start discovery in parallel with ARP scan to build caches
      final mdnsFuture = _mdnsDataSource.discoverServices();
      final upnpFuture = _upnpDataSource.discoverSsdp();

      // We'll wait a very short moment for mDNS/UPnP to start gathering data
      // but we won't block the ARP stream. Caches will populate as we go.
      Map<String, List<String>> mdnsMap = {};
      Map<String, String> upnpMap = {};

      // Trigger parallel resolution to populate maps
      unawaited(
        mdnsFuture.then((res) => res.fold((_) => null, (m) => mdnsMap = m)),
      );
      unawaited(
        upnpFuture.then((res) => res.fold((_) => null, (u) => upnpMap = u)),
      );

      await for (final host in _arpDataSource.discoverHostsStream(
        targetSubnet: target,
        profile: profile,
      )) {
        // Yield immediately to show the device in UI ASAP
        yield Right(host);

        String hostName = host.hostName;
        String deviceType = host.deviceType;
        String? netbiosName;

        // Use mDNS name if hostName is empty
        if (hostName.isEmpty) {
          final names = mdnsMap[host.ip];
          if (names != null && names.isNotEmpty) {
            hostName = names.first;
          }
        }

        // Fallback to NetBIOS if still empty and safety mode allows
        if (hostName.isEmpty && !_appSettingsStore.value.strictSafetyMode) {
          final nbName = await _netbiosDataSource.queryName(host.ip);
          if (nbName != null && nbName.isNotEmpty) {
            hostName = nbName;
            netbiosName = nbName;
          }
        }

        // Fallback to Reverse DNS if still empty and safety mode allows
        if (hostName.isEmpty && !_appSettingsStore.value.strictSafetyMode) {
          hostName = await _reverseDnsLookup(host.ip);
        }

        // AI-based device classification
        bool isAiClassified = false;
        final enrichedHost = host.copyWith(
          hostName: hostName,
          netbiosName: netbiosName,
        );

        if (_appSettingsStore.value.isAiEnabled) {
          final aiResult = await _deviceClassifier.classify(enrichedHost);
          if (aiResult != null && aiResult.confidence > 0.6) {
            deviceType = aiResult.deviceType;
            isAiClassified = true;
          }
        }

        if (!isAiClassified && upnpMap.containsKey(host.ip)) {
          final upnpInfo = upnpMap[host.ip]!.toLowerCase();
          if (upnpInfo.contains('smart tv') ||
              upnpInfo.contains('tizen') ||
              upnpInfo.contains('webos')) {
            deviceType = 'Smart TV';
          } else if (upnpInfo.contains('speaker') ||
              upnpInfo.contains('sonos')) {
            deviceType = 'Audio Device';
          } else if (upnpInfo.contains('printer')) {
            deviceType = 'Printer';
          } else if (upnpInfo.contains('nas') || upnpInfo.contains('storage')) {
            deviceType = 'NAS/Storage';
          }
        }

        // Yield again with enriched data
        yield Right(
          host.copyWith(
            hostName: hostName,
            deviceType: deviceType,
            isGateway: host.isGateway || deviceType == 'Router/Gateway',
            isAiClassified: isAiClassified,
          ),
        );
      }
    } catch (e) {
      yield Left(ScanFailure(e.toString()));
    }
  }

  Future<String> _reverseDnsLookup(String ip) async {
    try {
      final address = InternetAddress(ip);
      // Timeout: yanıtsız DNS sunucusunda tarama stream'inin askıda kalmaması için.
      final result = await address.reverse().timeout(
        const Duration(seconds: 3),
      );
      return result.host != ip ? result.host : '';
    } catch (_) {
      // ArgumentError (invalid IP), TimeoutException, SocketException tümünü yakalar.
      return '';
    }
  }
}
