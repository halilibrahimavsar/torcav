import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/di/injection.dart';
import 'package:torcav/core/errors/failures.dart';
import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/core/settings/app_settings_store.dart';
import 'package:torcav/features/network_scan/domain/entities/host_scan_result.dart';
import 'package:torcav/features/network_scan/domain/entities/network_scan_profile.dart';
import 'package:torcav/features/network_scan/domain/repositories/network_scan_repository.dart';
import 'package:torcav/features/network_scan/presentation/pages/lan_discovery_page.dart';

import '../../../../helpers/test_harness.dart';

class MockNetworkScanRepository extends Mock implements NetworkScanRepository {}

/// The phone's address as the platform reports it; null off Wi-Fi.
const _localLink = MethodChannel('torcav/local_link');

void main() {
  late MockNetworkScanRepository repository;
  late List<String> scanned;
  String? address;

  setUpAll(() {
    registerFallbackValue(NetworkScanProfile.fast);
    registerFallbackValue(PortScanMethod.auto);
  });

  setUp(() async {
    await setupHarness();
    repository = MockNetworkScanRepository();
    scanned = [];
    when(
      () => repository.scanWithProfile(
        any(),
        profile: any(named: 'profile'),
        method: any(named: 'method'),
      ),
    ).thenAnswer((invocation) {
      scanned.add(invocation.positionalArguments.first as String);
      // Not Stream.empty(): cancelling its finished subscription hands back a
      // root-zone future that never completes under the test's fake clock.
      final done = StreamController<Either<Failure, HostScanResult>>(
        onCancel: () async {},
      );
      unawaited(done.close());
      return done.stream;
    });
    replaceSingleton<NetworkScanRepository>(repository);

    final settings = getIt<AppSettingsStore>();
    settings.update(settings.value.copyWith(lanScanConsentGiven: true));

    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_localLink, (_) async => address);
  });

  tearDown(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_localLink, null);
    await tearDownHarness();
  });

  testWidgets('each scan targets the network the phone is on now', (
    tester,
  ) async {
    address = '192.168.50.7';
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: LanDiscoveryPage()),
      ),
    );
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 300));
    }
    expect(scanned, ['192.168.50.0/24']);

    // The phone moves to another Wi-Fi while the tab stays alive.
    address = '10.0.2.16';
    await tester.tap(find.byKey(const ValueKey('lan-scan')));
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 300));
    }

    expect(scanned.last, '10.0.2.0/24');
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });
}
