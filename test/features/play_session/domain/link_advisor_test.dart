import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/features/play_session/domain/entities/link_check.dart';
import 'package:torcav/features/play_session/domain/entities/play_session.dart';
import 'package:torcav/features/play_session/domain/services/link_advisor.dart';

PingRun _run(double usual, {double? bad, int badCount = 0, int lost = 0}) =>
    PingRun([
      for (var i = 0; i < 20 - badCount - lost; i++) usual,
      for (var i = 0; i < badCount; i++) bad,
      for (var i = 0; i < lost; i++) null,
    ]);

void main() {
  const advisor = LinkAdvisor();

  LinkCheck wifi({
    PingRun? modem,
    PingRun? net,
    PingRun? mobile,
    int mhz = 5180,
  }) => LinkCheck(
    link: CheckedLink.wifi,
    modemDozing: _run(3),
    modemAwake: modem ?? _run(3),
    internet: net ?? _run(25),
    mobile: mobile,
    frequencyMhz: mhz,
  );

  group('LinkAdvisor', () {
    test('a steady link starts without a word, one lost ping included', () {
      expect(advisor.advise(wifi()).verdict, LinkVerdict.steady);
      expect(
        advisor.advise(wifi(net: _run(25, lost: 1))).verdict,
        LinkVerdict.steady,
      );
    });

    test('a late modem blames the Wi-Fi, and names 5 GHz only on 2.4', () {
      final late = _run(4, bad: 90, badCount: 3);
      final on5 = advisor.advise(wifi(modem: late, net: _run(25, lost: 3)));
      expect(on5.verdict, LinkVerdict.wifiUnsteady);
      expect(on5.moveTo5Ghz, isFalse);
      expect(advisor.advise(wifi(modem: late, mhz: 2437)).moveTo5Ghz, isTrue);
    });

    test('a quick modem moves the blame past it', () {
      final advice = advisor.advise(
        wifi(net: _run(25, bad: 140, badCount: 3), mhz: 2437),
      );
      expect(advice.verdict, LinkVerdict.lineUnsteady);
      expect(advice.moveTo5Ghz, isFalse);
    });

    test('a modem that never answers pings is not called broken', () {
      expect(
        advisor.advise(wifi(modem: _run(0, lost: 20))).verdict,
        LinkVerdict.steady,
      );
    });

    test('mobile data is suggested only when it measured clearly better', () {
      final shaky = _run(25, bad: 160, badCount: 4);
      expect(
        advisor.advise(wifi(net: shaky, mobile: _run(38))).mobileIsSteadier,
        isTrue,
      );
      expect(
        advisor
            .advise(wifi(net: shaky, mobile: _run(38, bad: 150, badCount: 3)))
            .mobileIsSteadier,
        isFalse,
      );
      // Never while the Wi-Fi is fine.
      expect(advisor.advise(wifi(mobile: _run(10))).mobileIsSteadier, isFalse);
    });

    test('no answer at all is offline', () {
      final advice = advisor.advise(wifi(net: PingRun.empty, mobile: _run(40)));
      expect(advice.verdict, LinkVerdict.offline);
      expect(advice.mobileIsSteadier, isTrue);
    });

    group('the radio gain', () {
      // Two rounds of thirteen; late pings per round.
      PingRun rounds(int first, int second, {double late = 60}) => PingRun([
        for (final count in [first, second])
          for (var i = 0; i < 13; i++) i < count ? late : 4.0,
      ]);
      ({double before, double after})? gain(PingRun free, PingRun held) =>
          advisor.radioGain(
            LinkCheck(
              link: CheckedLink.wifi,
              modemDozing: free,
              modemAwake: held,
            ),
          );

      test('is named when both rounds show it', () {
        expect(gain(rounds(4, 4), rounds(0, 1)), (before: 60.0, after: 4.0));
      });

      test('is not named from one round, a stray ping or a small step', () {
        expect(gain(rounds(5, 0), rounds(0, 0)), isNull);
        expect(gain(rounds(1, 1), rounds(0, 0)), isNull);
        expect(gain(rounds(4, 4, late: 10), rounds(0, 0)), isNull);
        expect(gain(rounds(4, 4), rounds(3, 3)), isNull);
        expect(gain(rounds(4, 4), PingRun.empty), isNull);
      });
    });
  });

  group('SessionReviewer', () {
    SessionVerdict review(Map<LagSide, int> spikes, {int minutes = 30}) =>
        const SessionReviewer().review(
          PlaySessionSummary(
            appLabel: 'Game',
            startedAt: DateTime(2026, 12, 23, 20),
            endedAt: DateTime(2026, 12, 23, 20, minutes),
            answered: minutes * 60,
            spikes: spikes,
          ),
        );

    test('a few spikes in half an hour are calm', () {
      expect(review(const {}), SessionVerdict.calm);
      expect(review(const {LagSide.wifi: 3}), SessionVerdict.calm);
      expect(review(const {LagSide.line: 1}, minutes: 2), SessionVerdict.calm);
    });

    test('a side is named only when it caused most of them', () {
      expect(
        review(const {LagSide.wifi: 9, LagSide.line: 2}),
        SessionVerdict.wifi,
      );
      expect(review(const {LagSide.line: 8}), SessionVerdict.line);
      expect(review(const {LagSide.mobile: 8}), SessionVerdict.mobile);
      expect(
        review(const {LagSide.wifi: 5, LagSide.line: 5}),
        SessionVerdict.mixed,
      );
      expect(review(const {LagSide.unknown: 8}), SessionVerdict.mixed);
    });
  });
}
