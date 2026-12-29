import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torcav/core/di/injection.dart';
import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/core/router/routes.dart';
import 'package:torcav/core/settings/app_settings_store.dart';
import 'package:torcav/core/theme/app_theme.dart';
import 'package:torcav/features/app_shell/presentation/pages/onboarding_page.dart';

import '../../../../helpers/test_harness.dart';
import '../../../../helpers/widget_pump.dart';

const _permissions = MethodChannel('flutter.baseflow.com/permissions/methods');

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);
  late AppLocalizations l10n;

  setUp(() async {
    await setupHarness();
    // permission_handler: report "denied" (0) and answer requests the same.
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_permissions, (call) async {
          if (call.method == 'checkPermissionStatus') return 0;
          if (call.method == 'requestPermissions') {
            final ids = (call.arguments as List).cast<int>();
            return {for (final id in ids) id: 0};
          }
          return null;
        });
    l10n = await AppLocalizations.delegate.load(const Locale('en'));
  });

  tearDown(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_permissions, null);
    await tearDownHarness();
  });

  Future<void> pump(
    WidgetTester tester, {
    Locale locale = const Locale('en'),
  }) async {
    await pumpAppWidget(
      tester,
      const OnboardingPage(),
      locale: locale,
      surfaceSize: const Size(360, 780),
    );
    await tester.pump();
    await tester.pump();
  }

  /// Moves one step on: "Continue" where the page shows it, "Not now" on the
  /// location step, which owns its buttons.
  Future<void> continueTo(
    WidgetTester tester, [
    AppLocalizations? local,
  ]) async {
    final t = local ?? l10n;
    final next = find.text(t.onboardingContinue);
    await tester.tap(
      next.evaluate().isNotEmpty ? next : find.text(t.notNowLabel),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('four steps: intro, permission, plan, agreements', (
    tester,
  ) async {
    await pump(tester);
    expect(find.text(l10n.onboardingIntroTitle), findsOneWidget);
    expect(find.text(l10n.onboardingPromisePrivate), findsOneWidget);

    await continueTo(tester);
    expect(find.text(l10n.onboardingLocationWhyTitle), findsOneWidget);
    expect(find.text(l10n.onboardingLocationPromise), findsOneWidget);
    // One primary action here: allowing, not a generic "Continue".
    expect(
      find.widgetWithText(FilledButton, l10n.onboardingLocationEnable),
      findsOneWidget,
    );
    expect(find.text(l10n.onboardingContinue), findsNothing);

    await continueTo(tester);
    expect(find.text(l10n.onboardingPlanTitle), findsOneWidget);

    await continueTo(tester);
    expect(find.text(l10n.onboardingAgreeTitle), findsOneWidget);
    expect(find.text(l10n.onboardingContinue), findsNothing);
  });

  testWidgets('Start stays disabled until every agreement is ticked', (
    tester,
  ) async {
    await pump(tester);
    for (var i = 0; i < 3; i++) {
      await continueTo(tester);
    }

    FilledButton start() => tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, l10n.onboardingStart),
    );
    expect(start().onPressed, isNull);

    final boxes = find.byType(Checkbox);
    expect(boxes, findsNWidgets(3));
    await tester.tap(boxes.at(0));
    await tester.tap(boxes.at(1));
    await tester.pump();
    expect(start().onPressed, isNull);
    await tester.tap(boxes.at(2));
    await tester.pump();
    expect(start().onPressed, isNotNull);
  });

  /// Walks to the plan step, lets [choose] answer it, and presses Start.
  Future<void> startWithPlan(
    WidgetTester tester,
    Future<void> Function() choose,
  ) async {
    // Start navigates with go_router, so this one runs under a real router.
    final router = GoRouter(
      initialLocation: AppRoutes.onboarding,
      routes: [
        GoRoute(
          path: AppRoutes.onboarding,
          builder: (_, _) => const OnboardingPage(),
        ),
        GoRoute(
          path: AppRoutes.dashboard,
          builder: (_, _) => const Text('status'),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.binding.setSurfaceSize(const Size(360, 780));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        theme: AppTheme.lightTheme,
        locale: const Locale('en'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
      ),
    );
    await tester.pump();
    await continueTo(tester);
    await continueTo(tester);
    await choose();
    await tester.pump();
    await continueTo(tester);

    for (final box in find.byType(Checkbox).evaluate().toList()) {
      await tester.tap(find.byWidget(box.widget));
    }
    await tester.pump();
    await tester.tap(find.text(l10n.onboardingStart));
    await tester.pump();

    await tester.pumpAndSettle();
    expect(find.text('status'), findsOneWidget);
  }

  testWidgets('a chosen plan speed is saved on Start', (tester) async {
    await startWithPlan(tester, () => tester.tap(find.text('100')));
    expect(getIt<AppSettingsStore>().value.planDownloadMbps, 100);
  });

  testWidgets('a plan outside the presets can be typed', (tester) async {
    await startWithPlan(
      tester,
      () => tester.enterText(find.byType(TextField), '16'),
    );
    expect(getIt<AppSettingsStore>().value.planDownloadMbps, 16);
  });

  for (final locale in AppLocalizations.supportedLocales) {
    testWidgets('every step fits 360x780 in ${locale.languageCode}', (
      tester,
    ) async {
      await pump(tester, locale: locale);
      final local = await AppLocalizations.delegate.load(locale);
      for (var step = 0; step < 4; step++) {
        final error = tester.takeException();
        expect(
          error?.toString().contains('overflowed') ?? false,
          isFalse,
          reason: 'step $step: $error',
        );
        if (step < 3) await continueTo(tester, local);
      }
    });
  }

  testWidgets('a permanently denied permission leads to the settings', (
    tester,
  ) async {
    var openedSettings = false;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      _permissions,
      (call) async {
        if (call.method == 'checkPermissionStatus') return 0;
        if (call.method == 'requestPermissions') {
          final ids = (call.arguments as List).cast<int>();
          return {for (final id in ids) id: 4}; // permanently denied
        }
        if (call.method == 'openAppSettings') return openedSettings = true;
        return null;
      },
    );
    await pump(tester);
    await continueTo(tester);
    await tester.tap(find.text(l10n.onboardingLocationEnable));
    await tester.pumpAndSettle();

    expect(find.text(l10n.onboardingLocationBlocked), findsOneWidget);
    await tester.tap(find.text(l10n.openSettingsLabel));
    await tester.pumpAndSettle();
    expect(openedSettings, isTrue);
  });
}
