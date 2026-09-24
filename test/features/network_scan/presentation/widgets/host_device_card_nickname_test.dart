import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/di/injection.dart';
import 'package:torcav/features/ai/data/stores/device_label_override_store.dart';
import 'package:torcav/features/network_scan/data/stores/device_nickname_store.dart';
import 'package:torcav/features/network_scan/domain/entities/host_scan_result.dart';
import 'package:torcav/features/network_scan/presentation/widgets/host_device_card.dart';

import '../../../../helpers/widget_pump.dart';

class _MockOverrides extends Mock implements DeviceLabelOverrideStore {}

class _MemoryNicknames extends Fake implements DeviceNicknameStore {
  final names = <String, String>{};

  @override
  String? get(String mac) => names[mac];

  @override
  Future<void> set(String mac, String? name) async {
    final t = (name ?? '').trim();
    t.isEmpty ? names.remove(mac) : names[mac] = t;
  }
}

const _host = HostScanResult(
  ip: '192.168.1.23',
  mac: 'AA:BB:CC:DD:EE:FF',
  vendor: 'Apple',
  hostName: 'ipad',
  osGuess: '',
  latency: 3,
  services: [],
  exposureFindings: [],
  exposureScore: 0,
  deviceType: 'Unknown',
);

void main() {
  late _MemoryNicknames nicknames;

  setUp(() {
    final overrides = _MockOverrides();
    when(() => overrides.get(any())).thenAnswer((_) async => null);
    nicknames = _MemoryNicknames();
    getIt
      ..registerSingleton<DeviceLabelOverrideStore>(overrides)
      ..registerSingleton<DeviceNicknameStore>(nicknames);
  });

  tearDown(() async => getIt.reset());

  testWidgets('naming a device replaces its host name in the title', (
    tester,
  ) async {
    await pumpAppWidget(
      tester,
      const SingleChildScrollView(child: HostDeviceCard(host: _host)),
    );
    expect(find.text('IPAD'), findsOneWidget);

    await tester.tap(find.text('IPAD'));
    await tester.pump();
    await tester.tap(find.text('Name this device'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), "Ayşe's iPad");
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(nicknames.names['AA:BB:CC:DD:EE:FF'], "Ayşe's iPad");
    expect(find.text("Ayşe's iPad"), findsOneWidget);
    expect(find.text('IPAD'), findsNothing);
  });
}
