import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mocktail/mocktail.dart';
import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/features/play_session/domain/entities/link_check.dart';
import 'package:torcav/features/play_session/domain/entities/play_app.dart';
import 'package:torcav/features/play_session/domain/entities/play_session.dart';
import 'package:torcav/features/play_session/domain/repositories/play_session_repository.dart';
import 'package:torcav/features/play_session/presentation/bloc/play_session_cubit.dart';
import 'package:torcav/features/play_session/presentation/widgets/play_session_cards.dart';
import 'package:torcav/features/play_session/presentation/widgets/play_session_section.dart';

import '../../../helpers/widget_pump.dart';

class _MockRepository extends Mock implements PlaySessionRepository {}

const _game = PlayApp(
  package: 'a.game',
  label: 'Arena',
  kind: PlayAppKind.game,
);
const _mail = PlayApp(package: 'c.mail', label: 'Mail');

final _good = PingRun([for (var i = 0; i < 20; i++) 20]);
final _bad = PingRun([for (var i = 0; i < 20; i++) i % 5 == 0 ? 200 : 20]);

LinkCheck _check(PingRun net, {PingRun? mobile, double phone = 0}) => LinkCheck(
  link: CheckedLink.wifi,
  modemDozing: _good,
  modemAwake: _good,
  internet: net,
  mobile: mobile,
  phoneMbps: phone,
);

void main() {
  late _MockRepository repo;
  late StreamController<PlaySessionLive?> live;

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    registerFallbackValue(_game);
  });

  setUp(() {
    repo = _MockRepository();
    live = StreamController.broadcast();
    when(() => repo.watch()).thenAnswer((_) => live.stream);
    when(() => repo.apps()).thenAnswer((_) async => const [_mail, _game]);
    when(() => repo.icon(any())).thenAnswer((_) async => null);
    when(() => repo.lastSession()).thenAnswer((_) async => null);
    when(() => repo.preflight()).thenAnswer((_) async => const PlayPreflight());
    when(() => repo.requestVpnApproval()).thenAnswer((_) async => true);
    when(() => repo.check()).thenAnswer((_) async => _check(_good));
    when(() => repo.stop()).thenAnswer((_) async {});
    when(() => repo.openInternetPanel()).thenAnswer((_) async {});
    when(() => repo.lastApp).thenReturn(null);
    when(() => repo.keepOpen).thenReturn(const {});
    when(() => repo.pauseOthers).thenReturn(true);
    when(() => repo.pauseExplained).thenReturn(true);
    when(() => repo.setPauseExplained()).thenAnswer((_) async {});
    when(() => repo.setPauseOthers(any())).thenAnswer((_) async {});
    when(() => repo.rememberApp(any())).thenAnswer((_) async {});
    when(
      () => repo.start(
        any(),
        pauseOthers: any(named: 'pauseOthers'),
        keepOpen: any(named: 'keepOpen'),
        texts: any(named: 'texts'),
      ),
    ).thenAnswer((_) async => true);
  });

  tearDown(() => live.close());

  Future<void> open(WidgetTester tester, {Locale? locale, Size? size}) async {
    await pumpAppWidget(
      tester,
      BlocProvider(
        create: (_) => PlaySessionCubit(repo),
        child: const SingleChildScrollView(child: PlaySessionSection()),
      ),
      locale: locale ?? const Locale('en'),
      surfaceSize: size ?? const Size(412, 1200),
    );
    await tester.pumpAndSettle();
  }

  bool? pausedOnStart() =>
      verify(
            () => repo.start(
              _game,
              pauseOthers: captureAny(named: 'pauseOthers'),
              keepOpen: any(named: 'keepOpen'),
              texts: any(named: 'texts'),
            ),
          ).captured.single
          as bool?;

  final start = find.byKey(const ValueKey('play-start'));

  testWidgets('a game is ready to start; a steady link starts on one tap', (
    tester,
  ) async {
    await open(tester);
    expect(find.text('Arena'), findsOneWidget);
    await tester.tap(start);
    await tester.pump();
    await tester.pump();
    expect(pausedOnStart(), isTrue);
  });

  testWidgets('pausing is explained before the first time; no means no', (
    tester,
  ) async {
    when(() => repo.pauseExplained).thenReturn(false);
    await open(tester);
    await tester.tap(start);
    await tester.pumpAndSettle();
    expect(find.textContaining('local VPN'), findsOneWidget);
    await tester.tap(find.text('Not now'));
    await tester.pumpAndSettle();
    verifyNever(() => repo.check());
    verifyNever(() => repo.setPauseExplained());
  });

  for (final allowed in [true, false]) {
    testWidgets(
      'the explanation is remembered only once Android allows it ($allowed)',
      (tester) async {
        when(() => repo.pauseExplained).thenReturn(false);
        when(() => repo.requestVpnApproval()).thenAnswer((_) async => allowed);
        await open(tester);
        await tester.tap(start);
        await tester.pumpAndSettle();
        await tester.tap(find.text('Continue'));
        // The running card animates; frames, not settling.
        for (var i = 0; i < 5; i++) {
          await tester.pump(const Duration(milliseconds: 200));
        }
        expect(pausedOnStart(), allowed);
        if (allowed) {
          verify(() => repo.setPauseExplained()).called(1);
        } else {
          verifyNever(() => repo.setPauseExplained());
        }
      },
    );
  }

  testWidgets('a refused Android question starts without pausing', (
    tester,
  ) async {
    when(() => repo.preflight()).thenAnswer((_) async => const PlayPreflight());
    when(() => repo.requestVpnApproval()).thenAnswer((_) async => false);
    await open(tester);
    await tester.tap(start);
    await tester.pump();
    await tester.pump();
    expect(pausedOnStart(), isFalse);
  });

  testWidgets("someone else's VPN is left alone", (tester) async {
    when(
      () => repo.preflight(),
    ).thenAnswer((_) async => const PlayPreflight(otherVpnActive: true));
    await open(tester);
    expect(find.textContaining('Another VPN is on'), findsOneWidget);
    await tester.tap(start);
    await tester.pump();
    await tester.pump();
    expect(pausedOnStart(), isFalse);
    verifyNever(() => repo.requestVpnApproval());
  });

  testWidgets('a shaky link asks first and offers what measured better', (
    tester,
  ) async {
    when(
      () => repo.check(),
    ).thenAnswer((_) async => _check(_bad, mobile: _good));
    await open(tester);
    await tester.tap(start);
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('play-advice-lineUnsteady')),
      findsOneWidget,
    );
    expect(find.textContaining('mobile data was measured'), findsOneWidget);
    await tester.tap(find.text('Connection settings'));
    verify(() => repo.openInternetPanel()).called(1);
    await tester.tap(find.byKey(const ValueKey('play-start-anyway')));
    await tester.pump();
    expect(pausedOnStart(), isTrue);
  });

  testWidgets('a phone filling its own line is paused, not lectured', (
    tester,
  ) async {
    when(() => repo.check()).thenAnswer((_) async => _check(_bad, phone: 18));
    await open(tester);
    await tester.tap(start);
    await tester.pump();
    await tester.pump();
    expect(pausedOnStart(), isTrue);
  });

  testWidgets('with pausing off, a busy phone is told what would help', (
    tester,
  ) async {
    when(() => repo.pauseOthers).thenReturn(false);
    when(() => repo.check()).thenAnswer((_) async => _check(_bad, phone: 18));
    await open(tester);
    await tester.tap(start);
    await tester.pumpAndSettle();
    expect(find.textContaining('using a lot of internet'), findsOneWidget);
    await tester.tap(find.text('Pause other apps'));
    await tester.pump();
    await tester.pump();
    verify(() => repo.setPauseOthers(true)).called(1);
    expect(pausedOnStart(), isTrue);
  });

  testWidgets('without a game the button asks for an app first', (
    tester,
  ) async {
    when(() => repo.apps()).thenAnswer((_) async => const [_mail]);
    await open(tester);
    expect(find.text('Pick an app'), findsOneWidget);
    await tester.tap(start);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mail'));
    await tester.pumpAndSettle();
    verify(() => repo.rememberApp('c.mail')).called(1);
    verifyNever(() => repo.check());
  });

  testWidgets('a running session shows itself, then how it went', (
    tester,
  ) async {
    await open(tester);
    live.add(
      PlaySessionLive(
        appLabel: 'Arena',
        startedAt: DateTime(2026),
        pausedCount: 14,
        latencyMs: 31.6,
        side: LagSide.wifi,
        lowLatency: true,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('32 ms'), findsOneWidget);
    expect(find.text('14 apps paused'), findsOneWidget);
    // On mobile data there is no Wi-Fi to keep awake, so none is mentioned.
    expect(find.textContaining('Wi-Fi is kept'), findsNothing);
    await tester.tap(find.byKey(const ValueKey('play-stop')));
    verify(() => repo.stop()).called(1);

    when(() => repo.lastSession()).thenAnswer(
      (_) async => PlaySessionSummary(
        appLabel: 'Arena',
        startedAt: DateTime(2026, 1, 1, 20),
        endedAt: DateTime(2026, 1, 1, 20, 25),
        answered: 1500,
        medianMs: 31,
        spikes: const {LagSide.wifi: 9},
      ),
    );
    live.add(null);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('play-last-session')), findsOneWidget);
    expect(find.textContaining('came from the Wi-Fi'), findsOneWidget);
    expect(start, findsOneWidget);
  });

  testWidgets('every state fits a small phone in every language', (
    tester,
  ) async {
    when(
      () => repo.preflight(),
    ).thenAnswer((_) async => const PlayPreflight(canFloat: false));
    when(
      () => repo.check(),
    ).thenAnswer((_) async => _check(_bad, mobile: _good));
    for (final locale in AppLocalizations.supportedLocales) {
      await tester.pumpWidget(const SizedBox());
      await open(tester, locale: locale, size: const Size(320, 640));
      expect(tester.takeException(), isNull, reason: 'setup $locale');
      await tester.ensureVisible(start);
      await tester.tap(start);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'advice $locale');
      live.add(
        PlaySessionLive(
          appLabel: 'A game with quite a long name',
          startedAt: DateTime(2026),
          pausedCount: 128,
          latencyMs: 1234,
          side: LagSide.mobile,
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'running $locale');
      live.add(null);
      await tester.pumpWidget(const SizedBox());
      await pumpAppWidget(
        tester,
        const PlayLimits(),
        locale: locale,
        surfaceSize: const Size(320, 640),
      );
      expect(tester.takeException(), isNull, reason: 'limits $locale');
    }
  });
}
