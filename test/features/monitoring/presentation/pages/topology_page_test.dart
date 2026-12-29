import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/features/monitoring/domain/entities/network_topology.dart';
import 'package:torcav/features/monitoring/presentation/bloc/topology_bloc.dart';
import 'package:torcav/features/monitoring/presentation/pages/topology_page.dart';
import 'package:torcav/features/monitoring/presentation/widgets/topology_view_data.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/test_harness.dart';
import '../../../../helpers/widget_pump.dart';

class _MockTopologyBloc extends MockBloc<TopologyEvent, TopologyState>
    implements TopologyBloc {}

class _FakeEvent extends Fake implements TopologyEvent {}

void main() {
  late _MockTopologyBloc bloc;
  const size = Size(360, 560);

  final topology = NetworkTopology(
    nodes: [
      buildTopologyNode(id: 'gw', label: 'Router', isGateway: true),
      buildTopologyNode(id: 'me', label: 'Me', isCurrentDevice: true),
      buildTopologyNode(
        id: 'phone',
        label: 'Alice phone',
        type: TopologyNodeType.mobile,
        ip: '192.168.1.20',
        mac: '00:11:22:33:44:55',
        vendor: 'Apple',
        latencyMs: 12,
      ),
    ],
    edges: const [],
    timestamp: DateTime(2026),
  );

  setUpAll(() => registerFallbackValue(_FakeEvent()));

  setUp(() async {
    await setupHarness();
    bloc = _MockTopologyBloc();
    when(() => bloc.state).thenReturn(TopologyLoaded(topology: topology));
  });

  tearDown(tearDownHarness);

  Future<void> pump(WidgetTester tester) => pumpAppWidget(
    tester,
    BlocProvider<TopologyBloc>.value(value: bloc, child: const TopologyPage()),
    surfaceSize: size,
  );

  testWidgets('nothing on the map moves by itself', (tester) async {
    await pump(tester);
    await tester.pump(const Duration(seconds: 1));

    // Traffic between other devices is not visible to the phone, so the map
    // must not animate any.
    expect(tester.hasRunningAnimations, isFalse);
  });

  testWidgets('tapping a device says what is known and pings on request', (
    tester,
  ) async {
    await pump(tester);
    final canvas = find.descendant(
      of: find.byType(InteractiveViewer),
      matching: find.byWidgetPredicate(
        (w) => w is GestureDetector && w.onTapUp != null,
      ),
    );
    final at =
        TopologyViewData.calculatePositions(
          topology,
          tester.getSize(canvas),
        )['phone']!;
    await tester.tapAt(tester.getTopLeft(canvas) + at);
    await tester.pumpAndSettle();

    expect(find.text('Alice phone'), findsOneWidget);
    expect(find.text('192.168.1.20'), findsOneWidget);
    expect(find.text('Apple'), findsOneWidget);
    expect(find.text('12 ms'), findsOneWidget);

    await tester.tap(find.widgetWithText(OutlinedButton, 'Test latency'));
    verify(
      () => bloc.add(const PingNodeEvent(nodeId: 'phone', ip: '192.168.1.20')),
    ).called(1);
  });

  testWidgets('every node and its name stay inside a phone-sized map', (
    tester,
  ) async {
    final many = NetworkTopology(
      nodes: [
        buildTopologyNode(id: 'gw', isGateway: true),
        for (var i = 0; i < 8; i++) buildTopologyNode(id: 'd$i'),
      ],
      edges: const [],
      timestamp: DateTime(2026),
    );
    final positions = TopologyViewData.calculatePositions(many, size);
    for (final p in positions.values) {
      expect(p.dx, inInclusiveRange(30, size.width - 30));
      expect(p.dy, inInclusiveRange(30, size.height - 30));
    }
  });
}
