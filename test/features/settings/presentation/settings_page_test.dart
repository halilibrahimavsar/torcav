import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/di/injection.dart';
import 'package:torcav/core/l10n/locale_cubit.dart';
import 'package:torcav/core/services/notification_service.dart';
import 'package:torcav/core/settings/app_settings_store.dart';
import 'package:torcav/features/monitoring/domain/entities/background_finding.dart';
import 'package:torcav/features/monitoring/domain/services/background_monitor.dart';
import 'package:torcav/features/settings/presentation/pages/settings_page.dart';

import '../../../helpers/test_harness.dart';
import '../../../helpers/widget_pump.dart';

class _MockMonitor extends Mock implements BackgroundMonitor {}

class _MockNotifications extends Mock implements NotificationService {}

void main() {
  setUp(() async => setupHarness());
  tearDown(tearDownHarness);

  Future<void> pump(WidgetTester tester, {Size size = const Size(400, 1400)}) =>
      pumpAppWidget(
        tester,
        BlocProvider<LocaleCubit>.value(
          value: getIt<LocaleCubit>(),
          child: const SettingsPage(),
        ),
        surfaceSize: size,
      );

  testWidgets('scan parameters stay folded until asked for', (tester) async {
    await pump(tester);
    expect(find.byType(Slider), findsNothing);

    await tester.tap(find.text('Advanced'));
    await tester.pumpAndSettle();
    expect(find.byType(Slider, skipOffstage: false), findsWidgets);
  });

  testWidgets('one answer sets how long everything is kept', (tester) async {
    final store = getIt<AppSettingsStore>();
    store.update(
      store.value.copyWith(
        scanHistoryRetentionDays: 7,
        speedTestRetentionDays: 60,
        securityEventRetentionDays: 60,
      ),
    );
    await pump(tester);
    // Set apart earlier: the row must not claim one of them for all.
    expect(find.textContaining('7–60'), findsOneWidget);

    await tester.tap(find.text('Keep history'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining('90'));
    await tester.pumpAndSettle();

    expect(store.value.scanHistoryRetentionDays, 90);
    expect(store.value.speedTestRetentionDays, 90);
    expect(store.value.securityEventRetentionDays, 90);
  });

  group('under the background watch', () {
    Future<void> pumpWith(
      WidgetTester tester,
      BackgroundMonitorStatus status,
    ) async {
      final monitor = _MockMonitor();
      when(monitor.status).thenAnswer((_) async => status);
      getIt
        ..allowReassignment = true
        ..registerSingleton<BackgroundMonitor>(monitor);
      final store = getIt<AppSettingsStore>();
      store.update(store.value.copyWith(backgroundMonitoringEnabled: true));
      await pump(tester);
      // The status arrives a frame later; what it adds shows then.
      await tester.pumpAndSettle();
      expect(find.textContaining('Last check'), findsNothing);
      verify(monitor.status).called(1);
    }

    testWidgets('a restricted battery offers the phone setting', (
      tester,
    ) async {
      await pumpWith(
        tester,
        const BackgroundMonitorStatus(batteryRestricted: true),
      );
      expect(find.textContaining('If alerts arrive late'), findsOneWidget);
      expect(find.text('Open settings'), findsOneWidget);
    });

    // The enabler writes to the store itself; the page used to redraw only for
    // its own writes and left the switch reading "off" over a running watch.
    for (final starts in [true, false]) {
      testWidgets(
        'the switch follows the watch (phone ${starts ? 'starts' : 'refuses'} it)',
        (tester) async {
          final monitor = _MockMonitor();
          final notifications = _MockNotifications();
          final permission = Completer<bool>();
          when(
            monitor.status,
          ).thenAnswer((_) async => const BackgroundMonitorStatus());
          when(monitor.start).thenAnswer((_) async => starts);
          when(
            notifications.requestAndroidNotificationPermission,
          ).thenAnswer((_) => permission.future);
          getIt
            ..allowReassignment = true
            ..registerSingleton<BackgroundMonitor>(monitor)
            ..registerSingleton<NotificationService>(notifications);
          final store = getIt<AppSettingsStore>();
          store.update(
            store.value.copyWith(backgroundMonitoringEnabled: false),
          );
          await pump(tester);
          bool isOn() => tester.widget<Switch>(find.byType(Switch).first).value;
          expect(isOn(), isFalse);

          await tester.tap(find.byType(Switch).first);
          await tester.pumpAndSettle();
          expect(isOn(), isTrue, reason: 'while Android asks');

          permission.complete(true);
          await tester.pumpAndSettle();
          expect(isOn(), starts);
          expect(store.value.backgroundMonitoringEnabled, starts);
        },
      );
    }

    testWidgets('nothing is offered that this build cannot do', (tester) async {
      await pumpWith(tester, const BackgroundMonitorStatus());
      expect(find.textContaining('If alerts arrive late'), findsNothing);
      expect(find.text('Access-point watch'), findsNothing);
    });
  });
}
