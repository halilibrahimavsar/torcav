import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/live_stats.dart';
import 'package:torcav/features/ping_stabilizer/presentation/bloc/ping_stabilizer_cubit.dart';
import 'package:torcav/features/ping_stabilizer/presentation/bloc/ping_stabilizer_state.dart';
import 'package:torcav/features/ping_stabilizer/presentation/bloc/stabilizer_start_check.dart';
import 'package:torcav/features/ping_stabilizer/presentation/widgets/stabilizer_start_flow.dart';

import '../../../helpers/widget_pump.dart';

class _MockCubit extends Mock implements PingStabilizerCubit {}

/// Google Play's VPN policy: the disclosure comes before Android's VPN prompt,
/// and saying no — to either — means it is shown again on the next try.
void main() {
  late _MockCubit cubit;
  late bool remembered;
  late bool androidAllows;
  late List<bool> results;

  setUp(() {
    cubit = _MockCubit();
    remembered = false;
    androidAllows = true;
    results = [];
    var status = StabilizerStatus.idle;
    when(
      cubit.checkBeforeStart,
    ).thenAnswer((_) async => const StabilizerStartCheck());
    when(() => cubit.disclosureAccepted).thenAnswer((_) => remembered);
    when(cubit.acceptDisclosure).thenAnswer((_) async => remembered = true);
    when(cubit.startStabilizer).thenAnswer((_) async {
      status =
          androidAllows ? StabilizerStatus.active : StabilizerStatus.failure;
    });
    when(() => cubit.state).thenAnswer(
      (_) => PingStabilizerState(status: status, stats: LiveStats.empty()),
    );
  });

  Future<void> flip(WidgetTester tester) async {
    await tester.tap(find.text('flip'));
    await tester.pumpAndSettle();
  }

  Future<void> open(WidgetTester tester) => pumpAppWidget(
    tester,
    Builder(
      builder:
          (context) => TextButton(
            onPressed:
                () async => results.add(
                  await startStabilizerFlow(context, cubit: cubit),
                ),
            child: const Text('flip'),
          ),
    ),
    surfaceSize: const Size(412, 1000),
  );

  final disclosure = find.text('Turn on Fast DNS');

  testWidgets('declining the disclosure starts nothing and asks again', (
    tester,
  ) async {
    await open(tester);
    await flip(tester);
    expect(disclosure, findsOneWidget);
    await tester.tap(find.text('Not now'));
    await tester.pumpAndSettle();
    verifyNever(cubit.startStabilizer);
    expect(results, [false]);

    await flip(tester);
    expect(disclosure, findsOneWidget);
  });

  testWidgets("refusing Android's prompt brings the disclosure back", (
    tester,
  ) async {
    androidAllows = false;
    await open(tester);
    await flip(tester);
    await tester.tap(find.text('Start'));
    await tester.pumpAndSettle();
    expect(results, [false]);

    await flip(tester);
    expect(disclosure, findsOneWidget);
  });

  testWidgets('once allowed, it is not repeated', (tester) async {
    await open(tester);
    await flip(tester);
    await tester.tap(find.text('Start'));
    await tester.pumpAndSettle();
    expect(results, [true]);

    await flip(tester);
    expect(disclosure, findsNothing);
    expect(results, [true, true]);
  });
}
