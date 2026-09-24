import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/core/router/launch_routes.dart';
import 'package:torcav/core/router/routes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('torcav/launch');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  String? pending;

  setUp(() {
    pending = null;
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'takePendingRoute') return pending;
      return null;
    });
  });

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  Future<void> sendOpen(String route) => messenger.handlePlatformMessage(
    channel.name,
    channel.codec.encodeMethodCall(MethodCall('open', route)),
    (_) {},
  );

  test('the launch route is delivered once the shell attaches', () async {
    pending = LaunchRoutes.diagnose;
    final opened = <String>[];
    await LaunchRoutes().attach(opened.add);
    expect(opened, [LaunchRoutes.diagnose]);
  });

  test('a shortcut arriving before the shell is queued', () async {
    final routes = LaunchRoutes()..start();
    await sendOpen(AppRoutes.wifiShare);

    final opened = <String>[];
    await routes.attach(opened.add);
    expect(opened, [AppRoutes.wifiShare]);
  });

  test('routes outside the allowlist are ignored', () async {
    pending = '/settings/privacy';
    final routes = LaunchRoutes()..start();
    final opened = <String>[];
    await routes.attach(opened.add);
    await sendOpen('/security/hardening');
    expect(opened, isEmpty);
  });

  test('after attach, shortcuts navigate immediately', () async {
    final routes = LaunchRoutes()..start();
    final opened = <String>[];
    await routes.attach(opened.add);
    await sendOpen(LaunchRoutes.devices);
    expect(opened, [LaunchRoutes.devices]);
  });
}
