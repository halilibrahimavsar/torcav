import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/network/connected_signal.dart';
import 'package:torcav/core/network/connectivity_watcher.dart';
import 'package:torcav/core/network/network_context_type.dart';
import 'package:torcav/core/settings/app_settings.dart';
import 'package:torcav/core/settings/app_settings_store.dart';
import 'package:torcav/features/cellular/data/services/connection_snapshot_service.dart';
import 'package:torcav/features/cellular/domain/entities/cellular_status.dart';
import 'package:torcav/features/heatmap/domain/services/connected_signal_service.dart';
import 'package:torcav/features/performance/domain/entities/measured_on.dart';
import 'package:torcav/features/performance/domain/services/home_network_registry.dart';
import 'package:torcav/features/performance/domain/services/measurement_context_service.dart';
import 'package:torcav/features/security/data/stores/network_context_override_store.dart';
import 'package:torcav/features/security/domain/services/network_context_resolver.dart';
import 'package:torcav/features/wifi_scan/domain/services/scan_session_store.dart';

class _Watcher extends Mock implements ConnectivityWatcher {}

class _Signal extends Mock implements ConnectedSignalService {}

class _Snapshots extends Mock implements ConnectionSnapshotService {}

class _Scans extends Mock implements ScanSessionStore {}

class _Resolver extends Mock implements NetworkContextResolver {}

class _Overrides extends Mock implements NetworkContextOverrideStore {}

class _Settings extends Mock implements AppSettingsStore {}

class _Networks extends Mock implements HomeNetworkRegistry {}

void main() {
  late _Watcher watcher;
  late _Signal signal;
  late _Snapshots snapshots;
  late _Overrides overrides;
  late MeasurementContextService service;

  setUpAll(() => registerFallbackValue(MeasuredOn.unknown));

  setUp(() {
    watcher = _Watcher();
    signal = _Signal();
    snapshots = _Snapshots();
    overrides = _Overrides();
    final scans = _Scans();
    final settings = _Settings();
    when(() => scans.latest).thenReturn(null);
    when(() => settings.value).thenReturn(const AppSettings());
    when(() => overrides.get(any())).thenAnswer((_) async => null);
    final networks = _Networks();
    when(() => networks.remember(any())).thenAnswer((_) async {});
    service = MeasurementContextService(
      watcher,
      signal,
      snapshots,
      scans,
      _Resolver(),
      overrides,
      settings,
      networks,
    );
  });

  ConnectedSignal wifi() => ConnectedSignal(
    ssid: '"Home"',
    bssid: 'aa:bb:cc:dd:ee:ff',
    rssi: -55,
    frequency: 5180,
    linkSpeedMbps: 866,
    timestamp: DateTime(2026, 11, 24),
  );

  test('over mobile data, records the operator and generation', () async {
    when(() => watcher.current()).thenAnswer(
      (_) async =>
          const LinkState(transport: LinkTransport.cellular, validated: true),
    );
    when(() => snapshots.cellular()).thenAnswer(
      (_) async => const CellularStatus(
        operatorName: 'Turkcell',
        generation: '4G',
        mobileDataActive: true,
      ),
    );
    final on = await service.current();
    expect(on.link, MeasuredLink.mobile);
    expect(on.carrier, 'Turkcell');
    expect(on.generation, '4G');
    expect(on.countsForPlan(), isFalse);
  });

  test('on Wi-Fi, records the network, radio link and context', () async {
    when(() => watcher.current()).thenAnswer(
      (_) async =>
          const LinkState(transport: LinkTransport.wifi, validated: true),
    );
    when(() => signal.getConnectedSignal()).thenAnswer((_) async => wifi());
    when(
      () => overrides.get('aa:bb:cc:dd:ee:ff'),
    ).thenAnswer((_) async => NetworkContextType.home);
    final on = await service.current();
    expect(on.link, MeasuredLink.wifi);
    expect(on.ssid, 'Home', reason: 'quotes stripped');
    expect(on.rssi, -55);
    expect(on.linkSpeedMbps, 866);
    expect(on.context, NetworkContextType.home);
    expect(on.countsForPlan(), isTrue);
  });

  test('when the link callback is silent, no Wi-Fi + mobile data on means '
      'mobile', () async {
    // The shared connectivity stream may not answer a late listener; the
    // result must still not be mistaken for the home line.
    when(() => watcher.current()).thenAnswer((_) async => null);
    when(() => signal.getLinkSignal()).thenAnswer((_) async => null);
    when(() => signal.getConnectedSignal()).thenAnswer((_) async => null);
    when(
      () => snapshots.cellular(),
    ).thenAnswer((_) async => const CellularStatus(mobileDataActive: true));
    expect((await service.current()).link, MeasuredLink.mobile);
  });

  test('never throws: a failing source degrades to unknown', () async {
    when(() => watcher.current()).thenThrow(Exception('boom'));
    when(() => signal.getLinkSignal()).thenThrow(Exception('boom'));
    when(() => snapshots.cellular()).thenThrow(Exception('boom'));
    when(() => signal.getConnectedSignal()).thenThrow(Exception('boom'));
    expect(await service.current(), MeasuredOn.unknown);
  });
}
