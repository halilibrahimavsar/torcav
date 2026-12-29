import 'package:torcav/features/performance/domain/entities/speed_test_result.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/errors/failures.dart';
import 'package:torcav/core/theme/neon_widgets.dart';
import 'package:torcav/features/dashboard/presentation/bloc/dashboard_cubit.dart';
import 'package:torcav/features/dashboard/presentation/bloc/dashboard_state.dart';
import 'package:torcav/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:torcav/features/dashboard/presentation/widgets/status_skeleton.dart';
import 'package:torcav/features/cellular/presentation/bloc/connection_compare_cubit.dart';
import 'package:torcav/features/dashboard/presentation/widgets/status_field.dart';
import 'package:torcav/features/diagnostics/presentation/bloc/diagnostics_bloc.dart';
import 'package:torcav/features/diagnostics/presentation/bloc/diagnostics_event.dart';
import 'package:torcav/features/diagnostics/presentation/bloc/diagnostics_state.dart';
import 'package:torcav/features/performance/domain/entities/measured_on.dart';
import 'package:torcav/features/performance/domain/services/measurement_context_service.dart';
import 'package:torcav/features/dashboard/presentation/widgets/live_metrics_bento.dart';
import 'package:torcav/features/ping_stabilizer/presentation/bloc/ping_stabilizer_cubit.dart';
import 'package:torcav/features/ping_stabilizer/presentation/bloc/ping_stabilizer_state.dart';
import 'package:torcav/features/security/presentation/bloc/notification/notification_bloc.dart';

import '../../../../helpers/test_harness.dart';
import '../../../../helpers/widget_pump.dart';

class _MockDashboardCubit extends MockCubit<DashboardState>
    implements DashboardCubit {}

class _MockNotificationBloc
    extends MockBloc<NotificationEvent, NotificationState>
    implements NotificationBloc {}

class _MockPingStabilizerCubit extends MockCubit<PingStabilizerState>
    implements PingStabilizerCubit {}

class _MockConnectionCompareCubit extends MockCubit<ConnectionCompareState>
    implements ConnectionCompareCubit {}

class _MockDiagnosticsBloc extends MockBloc<DiagnosticsEvent, DiagnosticsState>
    implements DiagnosticsBloc {}

class _MockLine extends Mock implements MeasurementContextService {}

class _FakeNotificationEvent extends Fake implements NotificationEvent {}

void main() {
  setUpAll(() {
    registerFallbackValue(_FakeNotificationEvent());
    registerFallbackValue(const DiagnosticsStarted());
  });

  late _MockDashboardCubit dashboardCubit;
  late _MockNotificationBloc notificationBloc;
  late _MockPingStabilizerCubit pingStabilizerCubit;
  late _MockConnectionCompareCubit compareCubit;
  late _MockDiagnosticsBloc diagnosticsBloc;

  setUp(() async {
    await setupHarness();

    dashboardCubit = _MockDashboardCubit();
    notificationBloc = _MockNotificationBloc();
    pingStabilizerCubit = _MockPingStabilizerCubit();
    compareCubit = _MockConnectionCompareCubit();
    when(() => compareCubit.refresh()).thenAnswer((_) async {});
    when(() => compareCubit.state).thenReturn(const ConnectionCompareState());

    diagnosticsBloc = _MockDiagnosticsBloc();
    whenListen(
      diagnosticsBloc,
      const Stream<DiagnosticsState>.empty(),
      initialState: const DiagnosticsState(),
    );
    when(() => diagnosticsBloc.isClosed).thenReturn(false);
    // Measuring first asks which link it would run over.
    final line = _MockLine();
    when(
      line.current,
    ).thenAnswer((_) async => const MeasuredOn(link: MeasuredLink.wifi));

    when(() => dashboardCubit.load()).thenAnswer((_) async {});
    when(() => dashboardCubit.reload()).thenAnswer((_) async {});
    when(
      () => notificationBloc.state,
    ).thenReturn(const NotificationLoaded(notifications: [], unreadCount: 0));
    when(
      () => pingStabilizerCubit.state,
    ).thenReturn(PingStabilizerState.initial());
    when(() => pingStabilizerCubit.bootstrap()).thenAnswer((_) async {});

    replaceSingleton<DashboardCubit>(dashboardCubit);
    replaceSingleton<NotificationBloc>(notificationBloc);
    replaceSingleton<PingStabilizerCubit>(pingStabilizerCubit);
    replaceSingleton<ConnectionCompareCubit>(compareCubit);
    replaceSingleton<DiagnosticsBloc>(diagnosticsBloc);
    replaceSingleton<MeasurementContextService>(line);
  });

  tearDown(tearDownHarness);

  testWidgets('Loading state shows the status outline', (tester) async {
    when(() => dashboardCubit.state).thenReturn(const DashboardLoading());

    await pumpAppWidget(
      tester,
      DashboardPage(onNavigate: (_) {}),
      surfaceSize: const Size(800, 1600),
    );
    await tester.pump(const Duration(milliseconds: 800));

    expect(tester.takeException(), isNull);
    expect(find.byType(StatusSkeleton), findsOneWidget);
  });

  testWidgets('Failure state shows error message', (tester) async {
    when(
      () => dashboardCubit.state,
    ).thenReturn(const DashboardFailure(ServerFailure('boom')));

    await pumpAppWidget(
      tester,
      DashboardPage(onNavigate: (_) {}),
      surfaceSize: const Size(800, 1600),
    );
    await tester.pump(const Duration(milliseconds: 800));

    // In the reader's language, never the raw message.
    expect(find.text('boom'), findsNothing);
    expect(find.byType(NeonErrorCard), findsOneWidget);
  });

  final success = DashboardSuccess(
    lastSpeedTest: SpeedTestResult(
      recordedAt: DateTime(2026, 11, 3),
      latencyMs: 20,
      jitterMs: 2,
      downloadMbps: 90,
      uploadMbps: 20,
    ),
    ssid: 'Lab AP',
    ip: '192.168.1.10',
    gateway: '192.168.1.1',
    isConnected: true,
    networkCount: 5,
    securityScore: 85,
    signalQualityPct: 75,
    threatCount: 1,
    newNetworkCount: 0,
    channelRatings: const [],
    scoreHistory: const [60, 70, 80, 85],
    rssiHistory: const [-55, -50],
    recentEvents: const [],
    recentSnapshots: const [],
  );

  Future<void> pumpSuccess(WidgetTester tester) async {
    when(() => dashboardCubit.state).thenReturn(success);
    await pumpAppWidget(
      tester,
      DashboardPage(onNavigate: (_) {}),
      surfaceSize: const Size(800, 1800),
    );
    // Two pumps: the first fires the StaggeredEntry delay timers, the
    // second settles their slide/fade animations at the final position.
    await tester.pump(const Duration(milliseconds: 800));
    await tester.pump(const Duration(milliseconds: 800));
  }

  testWidgets('answers with a verdict, a path, one action and three rows', (
    tester,
  ) async {
    await pumpSuccess(tester);

    expect(tester.takeException(), isNull);
    expect(find.byType(StatusField), findsOneWidget);
    expect(find.text('Your connection is good'), findsOneWidget);
    expect(find.byKey(const ValueKey('status-action')), findsOneWidget);
    for (final row in ['speed', 'signal', 'security']) {
      expect(find.byKey(ValueKey('status-row-$row')), findsOneWidget);
    }
    expect(find.text('Lab AP'), findsOneWidget);
    // A verdict in words, not a score, and no depth on the first screen.
    expect(find.text('85'), findsNothing);
    expect(find.byType(ExpansionTile), findsNothing);
    expect(find.byType(LiveMetricsBento), findsNothing);
  });

  testWidgets('the check runs on this screen, not on another page', (
    tester,
  ) async {
    await pumpSuccess(tester);
    await tester.tap(find.byKey(const ValueKey('status-action')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    verify(() => diagnosticsBloc.add(const DiagnosticsStarted())).called(1);
    expect(find.byType(DashboardPage), findsOneWidget);
  });

  testWidgets('a finished check is shown only after the screen re-read', (
    tester,
  ) async {
    whenListen(
      diagnosticsBloc,
      Stream.fromIterable(const [
        DiagnosticsState(status: DiagnosticsStatus.running),
        DiagnosticsState(status: DiagnosticsStatus.ready),
      ]),
      initialState: const DiagnosticsState(),
    );
    await pumpSuccess(tester);
    verifyInOrder([
      () => dashboardCubit.reload(),
      () => diagnosticsBloc.add(const DiagnosticsReset()),
    ]);
  });
}
