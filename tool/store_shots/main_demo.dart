// The real app over a sample home, for store screenshots and review videos.
//
// Only what the phone would report is replaced: networks, signal, speed-test
// numbers and the devices on the LAN. Every verdict, sentence and drawing is
// the app's own. Never part of a release: built with
// `flutter build apk -t tool/store_shots/main_demo.dart`.
import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'dart:ui' show PlatformDispatcher;

import 'package:dartz/dartz.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:torcav/core/di/injection.dart';
import 'package:torcav/core/errors/failures.dart';
import 'package:torcav/core/network/network_context_type.dart';
import 'package:torcav/core/settings/app_settings_store.dart';
import 'package:torcav/features/heatmap/domain/entities/heatmap_point.dart';
import 'package:torcav/features/heatmap/domain/entities/heatmap_session.dart';
import 'package:torcav/features/heatmap/domain/repositories/heatmap_repository.dart';
import 'package:torcav/features/monitoring/domain/usecases/ping_node_usecase.dart';
import 'package:torcav/features/network_scan/domain/entities/host_scan_result.dart';
import 'package:torcav/features/network_scan/domain/entities/network_device.dart';
import 'package:torcav/features/network_scan/domain/entities/network_scan_profile.dart';
import 'package:torcav/features/network_scan/domain/repositories/network_scan_repository.dart';
import 'package:torcav/features/performance/domain/entities/measured_on.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_progress.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_result.dart';
import 'package:torcav/features/performance/domain/repositories/speed_test_history_repository.dart';
import 'package:torcav/features/performance/domain/repositories/speed_test_repository.dart';
import 'package:torcav/features/performance/domain/usecases/run_speed_test_usecase.dart';
import 'package:torcav/main.dart' as app;

const _plan = 100.0;

/// `adb shell setprop debug.torcav.slow 1`: the line delivers a third of the
/// plan.
final _slow =
    Process.runSync('getprop', [
      'debug.torcav.slow',
    ]).stdout.toString().trim() ==
    '1';
final _down = _slow ? 31.4 : 96.8;
final _up = _slow ? 8.2 : 19.6;

final _language = PlatformDispatcher.instance.locale.languageCode;
final _turkish = _language == 'tr';

String _named(String tr, String en, String de) => switch (_language) {
  'tr' => tr,
  'de' => de,
  _ => en,
};

/// Addresses from the documentation range (RFC 7042); they belong to nobody.
const _home = '00:00:5E:00:53:01';
final _ssid = _named('Evim', 'Home', 'Zuhause');
const _phoneIp = '192.168.1.24';
const _gatewayIp = '192.168.1.1';

const _wpa2 = '[WPA2-PSK-CCMP][RSN-PSK+SAE-CCMP][MFPC][ESS]';

final _aps = <Map<String, Object?>>[
  _ap(_ssid, _home, 5180, -47, width: 2, center: 5210, standard: 6),
  _ap(_ssid, '00:00:5E:00:53:02', 2412, -44, standard: 6),
  _ap('Kat 3', '00:00:5E:00:53:11', 2437, -66),
  _ap('Daire 7', '00:00:5E:00:53:12', 2437, -71),
  _ap('Deniz', '00:00:5E:00:53:13', 2462, -74),
  _ap('Kafe', '00:00:5E:00:53:14', 2437, -79),
  _ap('Daire 7', '00:00:5E:00:53:15', 5500, -78, width: 2, center: 5530),
  _ap('Atölye', '00:00:5E:00:53:16', 2472, -83),
];

Map<String, Object?> _ap(
  String ssid,
  String bssid,
  int frequency,
  int level, {
  int width = 0,
  int center = 0,
  int standard = 5,
}) => {
  'ssid': ssid,
  'bssid': bssid,
  'capabilities': _wpa2,
  'frequency': frequency,
  'level': level,
  'timestamp': 1,
  'standard': standard,
  'wifiStandard': standard,
  'centerFrequency0': center,
  'centerFreq0': center,
  'centerFrequency1': 0,
  'channelWidth': width,
  'isPasspoint': false,
  'operatorFriendlyName': '',
  'venueName': '',
  'is80211mcResponder': false,
};

final _random = Random(7);
double _wobble(double size) => (_random.nextDouble() - 0.5) * 2 * size;

/// Set while a walk is on: the signal then falls the longer it lasts.
DateTime? _walkingSince;

int _rssi() {
  final since = _walkingSince;
  if (since == null) return -47 + _wobble(1.4).round();
  final seconds = DateTime.now().difference(since).inMilliseconds / 1000;
  return (-46 - min(36.0, seconds * 1.5) + _wobble(2)).round();
}

/// The answer of the sample home, or null to ask the real phone.
({Object? value})? _answer(String channel, MethodCall call) {
  switch ((channel, call.method)) {
    case ('dev.fluttercommunity.plus/network_info', 'wifiName'):
      return (value: '"$_ssid"');
    case ('dev.fluttercommunity.plus/network_info', 'wifiBSSID'):
      return (value: _home);
    case ('dev.fluttercommunity.plus/network_info', 'wifiIPAddress'):
      return (value: _phoneIp);
    case ('dev.fluttercommunity.plus/network_info', 'wifiGatewayAddress'):
      return (value: _gatewayIp);
    case ('torcav/local_link', 'ipv4'):
      return (value: _phoneIp);
    case ('wifi_scan', 'getScannedResults'):
    case ('torcav/wifi_extended', 'getExtendedResults'):
      return (value: _aps);
    case ('torcav/wifi_extended', 'getConnectedSignal'):
      return (
        value: {
          'ssid': _ssid,
          'bssid': _home,
          'rssi': _rssi(),
          'frequency': 5180,
          'linkSpeedMbps': 866,
          'timestampMs': DateTime.now().millisecondsSinceEpoch,
        },
      );
    case ('torcav/cellular', 'getStatus'):
      return (
        value: {
          'operator': 'Operatör',
          'generation': '4G',
          'dbm': -96,
          'level': 3,
          'mobileDataActive': false,
          'downKbps': 42000,
          'upKbps': 12000,
          'permissionMissing': false,
        },
      );
    case ('torcav/cellular', 'country'):
      return (value: _turkish ? 'tr' : 'de');
    case ('torcav/screen', 'keepOn'):
      _walkingSince = call.arguments == true ? DateTime.now() : null;
      return null;
  }
  return null;
}

class _SampleHomeMessenger implements BinaryMessenger {
  const _SampleHomeMessenger(this._phone);

  final BinaryMessenger _phone;
  static const _codec = StandardMethodCodec();

  @override
  Future<ByteData?>? send(String channel, ByteData? message) {
    if (message != null &&
        (channel.startsWith('torcav/') ||
            channel == 'wifi_scan' ||
            channel.endsWith('/network_info'))) {
      final answer = _answer(channel, _codec.decodeMethodCall(message));
      if (answer != null) {
        return Future.value(_codec.encodeSuccessEnvelope(answer.value));
      }
    }
    return _phone.send(channel, message);
  }

  @override
  void setMessageHandler(String channel, MessageHandler? handler) =>
      _phone.setMessageHandler(channel, handler);

  @override
  // The interface still declares it.
  // ignore: deprecated_member_use
  Future<void> handlePlatformMessage(
    String channel,
    ByteData? data,
    PlatformMessageResponseCallback? callback,
  ) =>
  // ignore: deprecated_member_use
  _phone.handlePlatformMessage(channel, data, callback);
}

class _DemoBinding extends WidgetsFlutterBinding {
  @override
  BinaryMessenger createBinaryMessenger() =>
      _SampleHomeMessenger(super.createBinaryMessenger());

  /// The first moment the app's services exist and no screen does.
  @override
  void scheduleAttachRootWidget(Widget rootWidget) {
    unawaited(
      _furnish().whenComplete(() => super.scheduleAttachRootWidget(rootWidget)),
    );
  }
}

Future<void> _furnish() async {
  getIt.allowReassignment = true;
  final speed = _SampleSpeedTest();
  getIt
    ..registerSingleton<SpeedTestRepository>(speed)
    ..registerSingleton<RunSpeedTestUseCase>(RunSpeedTestUseCase(speed))
    ..registerSingleton<NetworkScanRepository>(_SampleDevices())
    ..registerSingleton<PingNodeUseCase>(_SamplePing());

  final store = getIt<AppSettingsStore>();
  store.update(
    store.value.copyWith(
      planDownloadMbps: _plan,
      defaultNetworkContext: NetworkContextType.home,
      lanScanConsentGiven: true,
      watchOfferDismissed: true,
      probeOfferDismissed: true,
    ),
  );

  final history = getIt<SpeedTestHistoryRepository>();
  await history.deleteAll();
  final now = DateTime.now();
  for (var i = 12; i >= 1; i--) {
    await history.save(
      SpeedTestResult(
        recordedAt: now.subtract(Duration(hours: 11 * i - 9)),
        latencyMs: 13 + _wobble(2),
        jitterMs: 1.6 + _wobble(0.6),
        downloadMbps: _down + _wobble(_slow ? 6 : 3),
        uploadMbps: _up + _wobble(1),
        loadedLatencyMs: 38 + _wobble(6),
        measuredOn: MeasuredOn(
          link: MeasuredLink.wifi,
          ssid: _ssid,
          bssid: _home,
          rssi: -47,
          linkSpeedMbps: 866,
          context: NetworkContextType.home,
        ),
      ),
    );
  }

  final walks = getIt<HeatmapRepository>();
  final saved = await walks.getSessions();
  for (final s in saved.getOrElse(() => const [])) {
    await walks.deleteSession(s.id);
  }
  await walks.saveSession(_sampleWalk(now));
}

/// Living room and hall near the router, a bedroom at the far end.
HeatmapSession _sampleWalk(DateTime now) {
  const path = [
    (0.0, 0.0),
    (4.1, 0.3),
    (4.4, 3.3),
    (2.0, 3.6),
    (2.1, 7.0),
    (-1.2, 7.3),
    (-1.5, 10.3),
    (1.6, 10.6),
    (2.2, 7.9),
    (5.7, 7.6),
    (6.1, 11.0),
    (3.9, 11.6),
  ];
  final points = <HeatmapPoint>[];
  for (var i = 0; i + 1 < path.length; i++) {
    final (x0, y0) = path[i];
    final (x1, y1) = path[i + 1];
    final steps = (sqrt(pow(x1 - x0, 2) + pow(y1 - y0, 2)) / 0.75).round();
    for (var s = 0; s < steps; s++) {
      final x = x0 + (x1 - x0) * s / steps + _wobble(0.12);
      final y = y0 + (y1 - y0) * s / steps + _wobble(0.12);
      final metres = sqrt(pow(x - 2, 2) + pow(y - 0.5, 2));
      points.add(
        HeatmapPoint(
          floorX: x,
          floorY: y,
          rssi: (-41 - metres * 3.7 + _wobble(1.5)).round(),
          timestamp: now.subtract(
            Duration(minutes: 9, seconds: -points.length),
          ),
          ssid: _ssid,
          bssid: _home,
        ),
      );
    }
  }
  return HeatmapSession(
    id: 'sample-walk',
    name: _ssid,
    points: points,
    createdAt: now.subtract(const Duration(minutes: 9)),
  );
}

class _SampleSpeedTest implements SpeedTestRepository {
  @override
  Stream<SpeedTestProgress> runSpeedTest() async* {
    const tick = Duration(milliseconds: 100);
    var latency = 14.0;
    for (var i = 1; i <= 14; i++) {
      await Future<void>.delayed(tick);
      latency = 13.4 + _wobble(1.4);
      yield SpeedTestProgress(
        phase: SpeedTestPhase.latency,
        latencyMs: latency,
        jitterMs: 1.4,
        phaseProgress: i / 14,
      );
    }
    double ramp(int i) => 1 - exp(-i / 9);
    for (var i = 1; i <= 70; i++) {
      await Future<void>.delayed(tick);
      yield SpeedTestProgress(
        phase: SpeedTestPhase.download,
        latencyMs: 13.4,
        jitterMs: 1.4,
        downloadMbps: _down * ramp(i),
        phaseProgress: i / 70,
        liveMbps: _down * ramp(i) + _wobble(_down * 0.035),
      );
    }
    for (var i = 1; i <= 50; i++) {
      await Future<void>.delayed(tick);
      yield SpeedTestProgress(
        phase: SpeedTestPhase.upload,
        latencyMs: 13.4,
        jitterMs: 1.4,
        downloadMbps: _down,
        uploadMbps: _up * ramp(i),
        loadedLatencyMs: 37,
        phaseProgress: i / 50,
        liveMbps: _up * ramp(i) + _wobble(_up * 0.05),
      );
    }
    yield SpeedTestProgress(
      phase: SpeedTestPhase.done,
      latencyMs: 13.4,
      jitterMs: 1.4,
      downloadMbps: _down,
      uploadMbps: _up,
      loadedLatencyMs: 37,
      phaseProgress: 1,
    );
  }
}

class _SamplePing implements PingNodeUseCase {
  @override
  Future<Either<Failure, int>> call(String ip) async {
    await Future<void>.delayed(const Duration(milliseconds: 40));
    return const Right(3);
  }
}

class _SampleDevices implements NetworkScanRepository {
  static HostScanResult _host(
    int last,
    String name,
    String type, {
    bool gateway = false,
  }) => HostScanResult(
    ip: '192.168.1.$last',
    mac: '00:00:5E:00:53:${last.toRadixString(16).padLeft(2, '0')}',
    vendor: '',
    hostName: name,
    osGuess: '',
    latency: 4,
    services: const [],
    exposureFindings: const [],
    exposureScore: 0,
    deviceType: type,
    isGateway: gateway,
  );

  static final _hosts = [
    _host(1, '', 'Router/Gateway', gateway: true),
    _host(24, '', 'Mobile Device'),
    _host(
      31,
      _named('Salon TV', 'Living room TV', 'Fernseher Wohnzimmer'),
      'Smart TV',
    ),
    _host(
      35,
      _named('Çalışma odası', 'Study laptop', 'Laptop Arbeitszimmer'),
      'Laptop',
    ),
    _host(42, _named('Çocuk tableti', 'Kids tablet', 'Kindertablet'), 'Tablet'),
    _host(50, _named('Yazıcı', 'Printer', 'Drucker'), 'Printer'),
    _host(77, 'ESP_4F21', 'Unknown'),
  ];

  @override
  Stream<Either<Failure, HostScanResult>> scanWithProfile(
    String target, {
    NetworkScanProfile profile = NetworkScanProfile.fast,
    PortScanMethod method = PortScanMethod.auto,
  }) async* {
    for (final host in _hosts) {
      await Future<void>.delayed(const Duration(milliseconds: 350));
      yield Right(host);
    }
  }

  @override
  Stream<Either<Failure, List<NetworkDevice>>> scanNetwork(String subnet) =>
      const Stream.empty();
}

void main() {
  _DemoBinding();
  app.main();
}
