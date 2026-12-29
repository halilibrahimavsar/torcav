import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/network/local_link.dart';
import 'package:torcav/core/settings/app_settings_store.dart';
import 'package:torcav/features/ai/data/services/onnx_device_classifier_service.dart';
import 'package:torcav/features/network_scan/data/datasources/arp_data_source.dart';
import 'package:torcav/features/network_scan/data/datasources/mdns_data_source.dart';
import 'package:torcav/features/network_scan/data/datasources/netbios_data_source.dart';
import 'package:torcav/features/network_scan/data/datasources/upnp_data_source.dart';
import 'package:torcav/features/network_scan/data/repositories/network_scan_repository_impl.dart';

class _Arp extends Mock implements ArpDataSource {}

class _Mdns extends Mock implements MdnsDataSource {}

class _Upnp extends Mock implements UpnpDataSource {}

class _Netbios extends Mock implements NetbiosDataSource {}

class _Ai extends Mock implements OnnxDeviceClassifierService {}

class _Settings extends Mock implements AppSettingsStore {}

class _Link extends Mock implements LocalLink {}

/// Every LAN scan in the app goes through this repository.
void main() {
  late _Arp arp;
  late _Mdns mdns;
  late _Link link;
  late NetworkScanRepositoryImpl repository;

  setUp(() {
    arp = _Arp();
    mdns = _Mdns();
    link = _Link();
    repository = NetworkScanRepositoryImpl(
      arp,
      mdns,
      _Upnp(),
      _Netbios(),
      _Ai(),
      _Settings(),
      link,
    );
  });

  Future<String?> keyOf(String target) async {
    final results = await repository.scanWithProfile(target).toList();
    return results.single.fold((f) => f.messageKey, (_) => null);
  }

  test('on mobile data nothing is probed', () async {
    when(link.read).thenAnswer((_) async => const LocalAddress.none());

    // The operator's carrier-grade address is private too.
    expect(await keyOf('10.54.3.0/24'), 'failureScanNeedsLocalNetwork');
    final sweep = await repository.scanNetwork('10.54.3.0').toList();
    expect(sweep.single.isLeft(), isTrue);
    verifyZeroInteractions(arp);
    verifyZeroInteractions(mdns);
  });

  test('a public range is refused even on Wi-Fi', () async {
    when(
      link.read,
    ).thenAnswer((_) async => const LocalAddress.at('192.168.1.5'));

    expect(await keyOf('8.8.8.0/24'), 'failureScanTargetNotLocal');
    verifyZeroInteractions(arp);
  });
}
