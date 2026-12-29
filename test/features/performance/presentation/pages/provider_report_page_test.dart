import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/features/diagnostics/presentation/widgets/plan_bars.dart';
import 'package:torcav/features/performance/domain/entities/plan_comparison.dart';
import 'package:torcav/features/performance/presentation/bloc/plan_comparison_cubit.dart';
import 'package:torcav/features/performance/presentation/pages/provider_report_page.dart';

import '../../../../helpers/test_harness.dart';
import '../../../../helpers/widget_pump.dart';

class _MockPlanComparisonCubit extends MockCubit<PlanComparisonState>
    implements PlanComparisonCubit {}

void main() {
  late _MockPlanComparisonCubit cubit;

  setUp(() async {
    await setupHarness();
    cubit = _MockPlanComparisonCubit();
    when(() => cubit.load()).thenAnswer((_) async {});
    replaceSingleton<PlanComparisonCubit>(cubit);
  });

  tearDown(tearDownHarness);

  PlanComparisonLoaded loaded(List<double> tests, {double plan = 100}) {
    final average =
        tests.isEmpty ? 0.0 : tests.reduce((a, b) => a + b) / tests.length;
    return PlanComparisonLoaded(
      PlanComparison(
        planMbps: plan,
        avgDownloadMbps: average,
        bestDownloadMbps:
            tests.isEmpty ? 0 : tests.reduce((a, b) => a > b ? a : b),
        sampleCount: tests.length,
        recentDownloadsMbps: tests,
      ),
    );
  }

  Future<void> pump(WidgetTester tester, PlanComparisonState state) async {
    when(() => cubit.state).thenReturn(state);
    await pumpAppWidget(
      tester,
      const ProviderReportPage(),
      surfaceSize: const Size(400, 900),
    );
    await tester.pump(const Duration(milliseconds: 300));
  }

  testWidgets('asks for the plan first, and nothing else', (tester) async {
    await pump(tester, const PlanComparisonNoPlan());

    expect(find.text('What speed do you pay for?'), findsOneWidget);
    expect(find.text('Send the report'), findsNothing);
  });

  testWidgets('without a test there is nothing to send yet', (tester) async {
    await pump(tester, loaded([]));

    expect(find.text('Measure now'), findsOneWidget);
    expect(find.text('Send the report'), findsNothing);
  });

  testWidgets('a line far below the plan leads to the report', (tester) async {
    await pump(tester, loaded([40, 42, 38]));

    expect(
      find.text("You're not getting the speed you pay for"),
      findsOneWidget,
    );
    expect(find.byType(PlanBars), findsOneWidget);
    expect(find.text('Send the report'), findsOneWidget);
    // Three tests can be sent, but the page says more are more convincing.
    expect(find.textContaining('10 tests'), findsOneWidget);
  });

  testWidgets('two tests are not drawn as a pattern', (tester) async {
    await pump(tester, loaded([40, 42]));

    expect(find.byType(PlanBars), findsNothing);
    expect(find.text('Send the report'), findsOneWidget);
  });

  testWidgets('enough tests: no more nagging', (tester) async {
    await pump(tester, loaded(List.filled(10, 40)));

    expect(find.textContaining('10 tests'), findsNothing);
  });

  testWidgets('a line that keeps its promise has no complaint to send', (
    tester,
  ) async {
    await pump(tester, loaded([92, 95, 90]));

    expect(find.text("You're getting what you pay for"), findsOneWidget);
    expect(find.text('Send the report'), findsNothing);
  });

  for (final (country, turkish) in [('tr', true), ('de', false)]) {
    testWidgets('where to complain depends on the country ($country)', (
      tester,
    ) async {
      const channel = MethodChannel('torcav/cellular');
      final messenger = tester.binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(channel, (_) async => country);
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      await pump(tester, loaded(List.filled(10, 40)));
      await tester.pump();

      expect(
        find.textContaining('BTK', skipOffstage: false),
        turkish ? findsNWidgets(2) : findsNothing,
      );
      expect(
        find.textContaining("country's telecom regulator", skipOffstage: false),
        turkish ? findsNothing : findsNWidgets(2),
      );
    });
  }
}
