import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/di/injection.dart';
import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/core/settings/app_settings_store.dart';
import 'package:torcav/core/theme/neon_widgets.dart';
import 'package:torcav/features/app_shell/presentation/bloc/operations_status_cubit.dart';
import 'package:torcav/features/app_shell/presentation/pages/operations_hub_page.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_result.dart';

import '../../../../helpers/test_harness.dart';
import '../../../../helpers/widget_pump.dart';

class _MockStatusCubit extends MockCubit<OperationsStatus>
    implements OperationsStatusCubit {}

void main() {
  late _MockStatusCubit statusCubit;

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  setUp(() async {
    await setupHarness();
    statusCubit = _MockStatusCubit();
    when(() => statusCubit.load()).thenAnswer((_) async {});
    when(() => statusCubit.state).thenReturn(const OperationsStatus());
    replaceSingleton<OperationsStatusCubit>(statusCubit);
  });

  tearDown(tearDownHarness);

  Future<AppLocalizations> pump(WidgetTester tester) async {
    await pumpAppWidget(
      tester,
      const OperationsHubPage(),
      surfaceSize: const Size(600, 1800),
    );
    // Rows enter with StaggeredEntry delays up to ~340 ms.
    await tester.pump(const Duration(milliseconds: 800));
    return AppLocalizations.delegate.load(const Locale('en'));
  }

  testWidgets('renders every operation group header', (tester) async {
    final l10n = await pump(tester);

    for (final header in [
      l10n.opsGroupSecurity,
      l10n.opsGroupSpeed,
      l10n.opsGroupCoverage,
      l10n.opsGroupReports,
      l10n.toolsExpertGroup,
    ]) {
      expect(find.text(header), findsOneWidget);
    }
  });

  testWidgets('a group header never repeats its own row title', (tester) async {
    // "SECURITY" used to be both the header and the name of the single row
    // beneath it, and the same in Reports — a stutter the list layout made
    // obvious. Headers now ask the question the group answers, which is the
    // hub's stated organising idea.
    final l10n = await pump(tester);

    final headers = {
      l10n.opsGroupSecurity,
      l10n.opsGroupSpeed,
      l10n.opsGroupCoverage,
      l10n.opsGroupReports,
      l10n.toolsExpertGroup,
    };
    final rowTitles = {
      l10n.securityLabel,
      l10n.speedHubTitle,
      l10n.pingStabilizerTitle,
      l10n.spectrumOptimizationCaps,
      l10n.heatmapTooltip,
      l10n.reportsTitle,
      l10n.profileTitle,
      l10n.toolsNearbyNetworks,
    };

    expect(headers.intersection(rowTitles), isEmpty);
  });

  testWidgets('a newcomer sees four question groups, one row each', (
    tester,
  ) async {
    final l10n = await pump(tester);

    expect(find.byIcon(Icons.speed_rounded), findsOneWidget);
    expect(find.byIcon(Icons.map_outlined), findsOneWidget);
    expect(find.byIcon(Icons.shield_outlined), findsOneWidget);
    expect(find.byIcon(Icons.description_outlined), findsOneWidget);
    // Every row is a destination, so every row shows it leads somewhere.
    expect(find.byIcon(Icons.chevron_right_rounded), findsNWidgets(4));
    // Expert tools are announced, not listed.
    expect(find.text(l10n.toolsExpertHint), findsOneWidget);
    expect(find.text(l10n.spectrumOptimizationCaps), findsNothing);
  });

  testWidgets('the expert switch lists the expert tools in place', (
    tester,
  ) async {
    final store = getIt<AppSettingsStore>();
    addTearDown(() => store.update(store.value.copyWith(isProMode: false)));
    final l10n = await pump(tester);

    await tester.tap(find.byType(Switch));
    // One frame for the settings stream to rebuild the list, then let the
    // new rows' entry animations finish.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 800));

    expect(store.value.isProMode, isTrue);
    expect(find.text(l10n.toolsExpertHint), findsNothing);
    for (final title in [
      l10n.spectrumOptimizationCaps,
      l10n.toolsNearbyNetworks,
      l10n.pingStabilizerTitle,
      l10n.profileTitle,
    ]) {
      expect(find.text(title), findsOneWidget);
    }
    expect(find.byIcon(Icons.chevron_right_rounded), findsNWidgets(8));
  });

  testWidgets('falls back to the static subtitle while status is unknown', (
    tester,
  ) async {
    final l10n = await pump(tester);

    // "No open alerts" would be a claim; nothing has been read yet.
    expect(find.text(l10n.opsStatusNoAlerts), findsNothing);
    expect(find.text(l10n.opsSecuritySubtitle), findsOneWidget);
    expect(find.text(l10n.opsSpeedSubtitle), findsOneWidget);
  });

  testWidgets('states plainly when nothing needs attention', (tester) async {
    when(
      () => statusCubit.state,
    ).thenReturn(const OperationsStatus(unreadAlerts: 0));

    final l10n = await pump(tester);

    expect(find.text(l10n.opsStatusNoAlerts), findsOneWidget);
  });

  testWidgets('surfaces the open alert count on the security row', (
    tester,
  ) async {
    when(
      () => statusCubit.state,
    ).thenReturn(const OperationsStatus(unreadAlerts: 2));

    final l10n = await pump(tester);

    expect(find.text(l10n.opsStatusAlerts(2)), findsOneWidget);
    expect(find.text(l10n.opsSecuritySubtitle), findsNothing);
  });

  testWidgets('the speed row reports when it last ran and what it saw', (
    tester,
  ) async {
    when(() => statusCubit.state).thenReturn(
      OperationsStatus(
        lastSpeedTest: SpeedTestResult(
          recordedAt: DateTime.now().subtract(const Duration(hours: 3)),
          latencyMs: 18,
          jitterMs: 3,
          downloadMbps: 48.2,
          uploadMbps: 12,
        ),
      ),
    );

    await pump(tester);

    expect(find.text('3 h ago · ↓ 48.2 Mbps'), findsOneWidget);
  });

  testWidgets('renders without exceptions', (tester) async {
    await pump(tester);

    expect(tester.takeException(), isNull);
  });

  testWidgets('rows fit a narrow screen in every locale', (tester) async {
    when(() => statusCubit.state).thenReturn(
      OperationsStatus(
        unreadAlerts: 12,
        lastSpeedTest: SpeedTestResult(
          recordedAt: DateTime.now().subtract(const Duration(days: 3)),
          latencyMs: 18,
          jitterMs: 3,
          downloadMbps: 1234.5,
          uploadMbps: 456,
        ),
      ),
    );

    for (final locale in AppLocalizations.supportedLocales) {
      await pumpAppWidget(
        tester,
        const OperationsHubPage(),
        surfaceSize: const Size(360, 1600),
        locale: locale,
      );
      await tester.pump(const Duration(milliseconds: 800));

      final error = tester.takeException();
      if (error != null) {
        expect(
          error.toString().contains('overflowed'),
          isFalse,
          reason: '${locale.languageCode} overflowed:\n$error',
        );
      }
    }
  });

  testWidgets(
    'renders pulsing status beacon on security row when unreadAlerts > 0',
    (tester) async {
      when(
        () => statusCubit.state,
      ).thenReturn(const OperationsStatus(unreadAlerts: 3));

      await pump(tester);

      // 4 rows each have an ambient 6px beacon, plus the highlighted
      // security row has an 8px beacon = 5 PulsingDots.
      expect(find.byType(PulsingDot), findsAtLeastNWidgets(5));
    },
  );

  testWidgets('operation row guards against text overflow with ellipsis', (
    tester,
  ) async {
    final l10n = await pump(tester);

    final titleFinder = find.text(l10n.speedHubTitle);
    expect(titleFinder, findsOneWidget);
    final titleWidget = tester.widget<Text>(titleFinder);
    expect(titleWidget.maxLines, 1);
    expect(titleWidget.overflow, TextOverflow.ellipsis);
  });
}
