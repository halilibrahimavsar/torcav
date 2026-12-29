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

class _NoNicknames extends Fake implements DeviceNicknameStore {
  @override
  String? get(String mac) => null;
}

HostScanResult _host({
  String ip = '10.0.2.3',
  String hostName = '',
  String deviceType = 'Unknown',
  bool isGateway = false,
}) => HostScanResult(
  ip: ip,
  mac: '00:00:00:00:00:00',
  vendor: '',
  hostName: hostName,
  osGuess: '',
  latency: 3,
  services: const [],
  exposureFindings: const [],
  exposureScore: 4.2,
  deviceType: deviceType,
  isGateway: isGateway,
);

void main() {
  setUp(() {
    final overrides = _MockOverrides();
    when(() => overrides.get(any())).thenAnswer((_) async => null);
    getIt
      ..registerSingleton<DeviceLabelOverrideStore>(overrides)
      ..registerSingleton<DeviceNicknameStore>(_NoNicknames());
  });

  tearDown(() async => getIt.reset());

  Future<void> pump(WidgetTester tester, Widget card) =>
      pumpAppWidget(tester, SingleChildScrollView(child: card));

  testWidgets('the network map keeps the raw details', (tester) async {
    await pump(tester, HostDeviceCard(host: _host()));
    expect(find.textContaining('10.0.2.3 ('), findsOneWidget);
    expect(find.text('4.2'), findsOneWidget);
  });
}
