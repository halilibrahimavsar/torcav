import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/errors/failures.dart';
import 'package:torcav/features/dashboard/presentation/bloc/dashboard_cubit.dart';
import 'package:torcav/features/dashboard/presentation/bloc/dashboard_state.dart';
import 'package:torcav/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:torcav/core/di/injection.dart';
import 'package:torcav/core/settings/app_settings_store.dart';
import 'package:torcav/features/cellular/presentation/bloc/connection_compare_cubit.dart';
import 'package:torcav/features/dashboard/presentation/widgets/status_hero_card.dart';
import 'package:torcav/features/dashboard/presentation/widgets/status_tiles.dart';
import 'package:torcav/features/dashboard/presentation/widgets/activity_timeline.dart';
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

class _FakeNotificationEvent extends Fake implements NotificationEvent {}

void main() {
  setUpAll(() {
    registerFallbackValue(_FakeNotificationEvent());
  });

  late _MockDashboardCubit dashboardCubit;
  late _MockNotificationBloc notificationBloc;
  late _MockPingStabilizerCubit pingStabilizerCubit;
  late _MockConnectionCompareCubit compareCubit;

  setUp(() async {
    await setupHarness();

    dashboardCubit = _MockDashboardCubit();
    notificationBloc = _MockNotificationBloc();
    pingStabilizerCubit = _MockPingStabilizerCubit();
    compareCubit = _MockConnectionCompareCubit();
    when(() => compareCubit.refresh()).thenAnswer((_) async {});
    when(() => compareCubit.state).thenReturn(const ConnectionCompareState());

    when(() => dashboardCubit.load()).thenAnswer((_) async {});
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
  });

  tearDown(tearDownHarness);

  testWidgets('Loading state shows scanning spinner', (tester) async {
    when(() => dashboardCubit.state).thenReturn(const DashboardLoading());

    await pumpAppWidget(
      tester,
      DashboardPage(onNavigate: (_) {}),
      surfaceSize: const Size(800, 1600),
    );
    await tester.pump(const Duration(milliseconds: 800));

    expect(tester.takeException(), isNull);
    expect(find.byType(CircularProgressIndicator), findsWidgets);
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

    expect(find.text('boom'), findsOneWidget);
  });

  const success = DashboardSuccess(
    ssid: 'Lab AP',
    ip: '192.168.1.10',
    gateway: '192.168.1.1',
    isConnected: true,
    networkCount: 5,
    securityScore: 85,
    signalQualityPct: 75,
    threatCount: 1,
    newDeviceCount: 0,
    channelRatings: [],
    scoreHistory: [60, 70, 80, 85],
    rssiHistory: [-55, -50],
    recentEvents: [],
    recentSnapshots: [],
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

  testWidgets('Success state answers with a verdict, tiles and one action', (
    tester,
  ) async {
    await pumpSuccess(tester);

    expect(tester.takeException(), isNull);
    // No diagnosis in the state reads as healthy, in words — not a score.
    expect(find.byType(StatusHeroCard), findsOneWidget);
    expect(find.text('All good'), findsOneWidget);
    expect(find.text('Run a speed test'), findsOneWidget);
    expect(find.text('85'), findsNothing);
    expect(find.byType(StatusTiles), findsOneWidget);
    expect(find.text('Check again'), findsOneWidget);
    // The network's name lives in the header.
    expect(find.text('Lab AP'), findsOneWidget);
    // Expert depth stays out of the first screen.
    expect(find.byType(ExpansionTile), findsNothing);
    expect(find.byType(LiveMetricsBento), findsNothing);
  });

  testWidgets('the expert view adds the depth sections below the answer', (
    tester,
  ) async {
    final store = getIt<AppSettingsStore>();
    store.update(store.value.copyWith(isProMode: true));
    addTearDown(() => store.update(store.value.copyWith(isProMode: false)));

    await pumpSuccess(tester);

    expect(tester.takeException(), isNull);
    expect(find.byType(StatusHeroCard), findsOneWidget);
    expect(find.text('Expert details'), findsOneWidget);
    expect(find.byType(ExpansionTile), findsNWidgets(3));
    expect(find.byType(LiveMetricsBento), findsNothing);
    expect(find.byType(ActivityTimeline), findsNothing);

    // Each section opens on its own: taking the first does not unfold the
    // history below it.
    await tester.ensureVisible(find.byType(ExpansionTile).first);
    await tester.tap(find.byType(ExpansionTile).first);
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump(const Duration(milliseconds: 600));

    expect(tester.takeException(), isNull);
    expect(find.byType(LiveMetricsBento), findsOneWidget);
    expect(find.byType(ActivityTimeline), findsNothing);
  });
}
