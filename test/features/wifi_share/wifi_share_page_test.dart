import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:torcav/features/wifi_share/presentation/pages/wifi_share_page.dart';
import 'package:torcav/features/wifi_share/presentation/widgets/qr_code_view.dart';

import '../../helpers/widget_pump.dart';

class _MockNetworkInfo extends Mock implements NetworkInfo {}

void main() {
  late _MockNetworkInfo info;

  setUp(() {
    info = _MockNetworkInfo();
    when(() => info.getWifiName()).thenAnswer((_) async => '"HomeNet"');
  });

  Future<void> pumpPage(WidgetTester tester) async {
    await pumpAppWidget(
      tester,
      WifiSharePage(networkInfo: info),
      surfaceSize: const Size(360, 780),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('prefills the connected SSID', (tester) async {
    await pumpPage(tester);
    expect(find.widgetWithText(TextField, 'HomeNet'), findsOneWidget);
  });

  testWidgets('shows the QR only once the password is valid', (tester) async {
    await pumpPage(tester);
    expect(find.byType(QrCodeView), findsNothing);
    expect(find.text('Wi-Fi passwords are at least 8 characters.'), findsOne);

    await tester.enterText(
      find.widgetWithText(TextField, 'Wi-Fi password'),
      'correct horse',
    );
    await tester.pump();

    expect(find.byType(QrCodeView), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Share code'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Share code'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('open networks need no password', (tester) async {
    await pumpPage(tester);
    await tester.tap(find.text('WPA / WPA2 / WPA3'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Open (no password)').last);
    await tester.pumpAndSettle();

    expect(find.widgetWithText(TextField, 'Wi-Fi password'), findsNothing);
    expect(find.byType(QrCodeView), findsOneWidget);
  });

  testWidgets('does not overflow on a compact screen in German', (
    tester,
  ) async {
    await pumpAppWidget(
      tester,
      WifiSharePage(networkInfo: info),
      locale: const Locale('de'),
      surfaceSize: const Size(360, 780),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
