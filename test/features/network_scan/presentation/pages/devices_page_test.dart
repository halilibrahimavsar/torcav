import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/di/injection.dart';
import 'package:torcav/core/errors/failures.dart';
import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/core/notifications/app_notifier.dart';
import 'package:torcav/core/settings/app_settings_store.dart';
import 'package:torcav/features/ai/data/stores/device_label_override_store.dart';
import 'package:torcav/features/network_scan/data/stores/device_nickname_store.dart';
import 'package:torcav/features/network_scan/domain/entities/host_scan_result.dart';
import 'package:torcav/features/network_scan/domain/entities/network_scan_profile.dart';
import 'package:torcav/features/network_scan/domain/repositories/network_scan_repository.dart';
import 'package:torcav/features/network_scan/presentation/pages/devices_page.dart';

import '../../../../helpers/test_harness.dart';
import '../../../../helpers/widget_pump.dart';

class _MockRepository extends Mock implements NetworkScanRepository {}

class _MemoryTypes extends Fake implements DeviceLabelOverrideStore {
  final saved = <String, String>{};
  @override
  Future<String?> get(String mac) async => saved[mac];
  @override
  Future<void> set(String mac, String label) async => saved[mac] = label;
  @override
  Future<void> remove(String mac) async => saved.remove(mac);
}

class _MemoryNames extends Fake implements DeviceNicknameStore {
  final saved = <String, String>{};
  @override
  String? get(String mac) => saved[mac];
  @override
  Future<void> set(String mac, String? name) async => saved[mac] = name ?? '';
}

const _localLink = MethodChannel('torcav/local_link');

HostScanResult _host(
  String ip, {
  String name = '',
  String type = 'Unknown',
  bool gateway = false,
}) => HostScanResult(
  ip: ip,
  mac: '',
  vendor: '',
  hostName: name,
  osGuess: '',
  latency: 3,
  services: const [],
  exposureFindings: const [],
  exposureScore: 0,
  deviceType: type,
  isGateway: gateway,
);

void main() {
  late _MockRepository repository;
  late _MemoryTypes types;
  late List<HostScanResult> online;
  late AppLocalizations l10n;
  var scans = 0;

  setUpAll(() {
    registerFallbackValue(NetworkScanProfile.fast);
    registerFallbackValue(PortScanMethod.auto);
  });

  setUp(() async {
    await setupHarness();
    l10n = await AppLocalizations.delegate.load(const Locale('en'));
    scans = 0;
    online = [
      _host('192.168.1.1', gateway: true),
      _host('192.168.1.10'),
      _host('192.168.1.30', name: 'ESP_4F21'),
      _host('192.168.1.40'),
      _host('192.168.1.50', name: 'Living-TV', type: 'Smart TV'),
    ];
    repository = _MockRepository();
    when(
      () => repository.scanWithProfile(
        any(),
        profile: any(named: 'profile'),
        method: any(named: 'method'),
      ),
    ).thenAnswer((_) {
      scans++;
      // See lan_discovery_page_test: not Stream.fromIterable, whose finished
      // subscription hangs under the test's fake clock.
      final out = StreamController<Either<Failure, HostScanResult>>(
        onCancel: () async {},
      );
      for (final h in online) {
        out.add(Right(h));
      }
      unawaited(out.close());
      return out.stream;
    });
    replaceSingleton<NetworkScanRepository>(repository);
    types = _MemoryTypes();
    replaceSingleton<DeviceLabelOverrideStore>(types);
    replaceSingleton<DeviceNicknameStore>(_MemoryNames());
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_localLink, (_) async => '192.168.1.10');
  });

  tearDown(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_localLink, null);
    await tearDownHarness();
  });

  void agree() {
    final settings = getIt<AppSettingsStore>();
    settings.update(settings.value.copyWith(lanScanConsentGiven: true));
  }

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 300));
    }
  }

  Future<void> pump(WidgetTester tester) async {
    await pumpAppWidget(
      tester,
      ScaffoldMessenger(
        key: AppNotifier.messengerKey,
        child: const DevicesPage(),
      ),
      surfaceSize: const Size(360, 1600),
    );
    await settle(tester);
  }

  /// Lets timers the scan and the messages left behind run out.
  Future<void> finish(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  }

  testWidgets('nothing is scanned before the user agrees', (tester) async {
    await pump(tester);
    expect(find.text(l10n.devicesIntroTitle), findsOneWidget);
    expect(scans, 0);
    await finish(tester);
  });

  testWidgets('counts everyone and sets the unexplained ones apart', (
    tester,
  ) async {
    agree();
    await pump(tester);

    expect(scans, 1);
    expect(find.text(l10n.devicesOnNetworkCount(5)), findsOneWidget);
    expect(find.text(l10n.devicesUnknownCount(2)), findsOneWidget);
    // Known by themselves: the router, this phone, a TV that says so.
    expect(find.text(l10n.deviceRouter), findsOneWidget);
    expect(find.text(l10n.deviceThisPhone), findsOneWidget);
    expect(find.text('Living-TV'), findsOneWidget);
    // One can be named, one has nothing to pin a name to.
    expect(find.text(l10n.deviceAskCta), findsOneWidget);
    expect(find.text(l10n.deviceFindShort), findsOneWidget);
    await finish(tester);
  });

  testWidgets('one answer moves a device to the known ones', (tester) async {
    agree();
    await pump(tester);
    await tester.tap(find.text(l10n.deviceAskCta));
    await settle(tester);
    expect(find.text(l10n.deviceAskTitle('ESP_4F21')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('device-kind-smartHome')));
    await settle(tester);

    expect(types.saved.values, ['IoT Sensor']);
    expect(find.text(l10n.devicesUnknownCount(1)), findsOneWidget);
    expect(find.text(l10n.deviceAskCta), findsNothing);
    await finish(tester);
  });

  testWidgets('switching a suspect off finds out which one it is', (
    tester,
  ) async {
    agree();
    await pump(tester);
    await tester.tap(find.text(l10n.deviceFindShort));
    await settle(tester);
    online = online.where((h) => h.ip != '192.168.1.40').toList();
    await tester.tap(find.byKey(const ValueKey('device-find-rescan')));
    await settle(tester);

    expect(scans, 2);
    expect(find.text(l10n.deviceFindGone('192.168.1.40')), findsOneWidget);
    await finish(tester);
  });
}
