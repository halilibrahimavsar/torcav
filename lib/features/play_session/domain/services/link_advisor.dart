import 'package:equatable/equatable.dart';

import '../entities/link_check.dart';
import '../entities/play_session.dart';

enum LinkVerdict { steady, wifiUnsteady, lineUnsteady, mobileUnsteady, offline }

class LinkAdvice extends Equatable {
  const LinkAdvice(
    this.verdict, {
    this.mobileIsSteadier = false,
    this.moveTo5Ghz = false,
    this.phoneBusy = false,
  });

  final LinkVerdict verdict;

  /// Mobile data was measured at the same time and did clearly better.
  final bool mobileIsSteadier;
  final bool moveTo5Ghz;

  /// The phone's own apps were filling the connection during the check, so
  /// neither the modem nor the line can be blamed yet. Pausing them helps.
  final bool phoneBusy;

  @override
  List<Object?> get props => [verdict, mobileIsSteadier, moveTo5Ghz, phoneBusy];
}

/// Reads a [LinkCheck]: is this connection steady enough to play or talk on,
/// and if not, which part is to blame.
class LinkAdvisor {
  const LinkAdvisor();

  /// Pings this much above the usual one are felt in a game or a call.
  static const modemSpreadMs = 25.0;
  static const internetSpreadMs = 40.0;

  /// One lost ping in twenty is chance; two are a pattern.
  static const lostPings = 2;

  /// Even a steady ping is a poor one from here on.
  static const highLatencyMs = 120.0;

  /// More than a phone at rest moves; a backup or an update is well above.
  static const phoneBusyMbps = 2.0;

  LinkAdvice advise(LinkCheck check) {
    final mobile = check.mobile;
    if (check.internet.answered == 0) {
      return LinkAdvice(
        LinkVerdict.offline,
        mobileIsSteadier: mobile != null && mobile.lost < lostPings,
      );
    }
    final modem = check.modemAwake;
    final modemBad =
        modem.answered > 0 &&
        (modem.lost >= lostPings || modem.spreadMs! > modemSpreadMs);
    if (!modemBad && !_unsteady(check.internet)) {
      return const LinkAdvice(LinkVerdict.steady);
    }
    final phoneBusy = check.phoneMbps >= phoneBusyMbps;
    if (check.link == CheckedLink.mobile) {
      return LinkAdvice(LinkVerdict.mobileUnsteady, phoneBusy: phoneBusy);
    }
    return LinkAdvice(
      modemBad ? LinkVerdict.wifiUnsteady : LinkVerdict.lineUnsteady,
      mobileIsSteadier:
          mobile != null && _clearlyBetter(mobile, check.internet),
      moveTo5Ghz: modemBad && check.on24Ghz,
      phoneBusy: phoneBusy,
    );
  }

  /// Bad pings to the modem with the radio free and kept awake, or null when
  /// this phone and modem showed no difference worth naming.
  ///
  /// The two were measured in turn, twice. A stray late ping falls into one
  /// round by chance, so the gain must show in both.
  ({double before, double after})? radioGain(LinkCheck check) {
    final free = check.modemDozing.halves, held = check.modemAwake.halves;
    if (!_gained(free.$1, held.$1) || !_gained(free.$2, held.$2)) return null;
    return (before: check.modemDozing.p90Ms!, after: check.modemAwake.p90Ms!);
  }

  bool _gained(PingRun free, PingRun held) {
    final before = free.p90Ms, after = held.p90Ms;
    if (before == null || after == null) return false;
    return before - after >= 8 && after <= before * 0.6;
  }

  bool _unsteady(PingRun run) =>
      run.lost >= lostPings ||
      run.spreadMs! > internetSpreadMs ||
      run.medianMs! > highLatencyMs;

  bool _clearlyBetter(PingRun mobile, PingRun now) {
    if (mobile.answered == 0 || _unsteady(mobile)) return false;
    return now.lost >= lostPings || mobile.p95Ms! <= now.p95Ms! * 0.7;
  }
}

enum SessionVerdict { calm, wifi, line, mobile, mixed }

/// What a finished session is summed up as.
class SessionReviewer {
  const SessionReviewer();

  /// Up to one spike every ten minutes passes for a calm session.
  static const calmMinutesPerSpike = 10;

  SessionVerdict review(PlaySessionSummary session) {
    final total = session.totalSpikes;
    if (total * calmMinutesPerSpike <= session.length.inMinutes || total <= 1) {
      return SessionVerdict.calm;
    }
    for (final (side, verdict) in const [
      (LagSide.wifi, SessionVerdict.wifi),
      (LagSide.line, SessionVerdict.line),
      (LagSide.mobile, SessionVerdict.mobile),
    ]) {
      // Named only when it caused most of them.
      if ((session.spikes[side] ?? 0) * 3 >= total * 2) return verdict;
    }
    return SessionVerdict.mixed;
  }
}
