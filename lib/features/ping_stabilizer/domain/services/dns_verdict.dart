import 'package:equatable/equatable.dart';

import '../entities/dns_candidate.dart';

enum DnsVerdictKind {
  /// Not measured yet.
  unknown,

  /// No public resolver answered: switching DNS to one would break names.
  unreachable,

  /// None under [DnsVerdict.slowThresholdMs], but the network's own DNS
  /// is under it: keep the stabilizer off.
  allSlowSystemFaster,

  /// None under [DnsVerdict.slowThresholdMs]: the delay is the connection.
  allSlow,

  /// The network's own DNS is already as fast as the best public one.
  systemFaster,

  /// A public resolver is fast and at least as good as the current one.
  ok,
}

/// Whether switching to a public resolver can help on this network — the
/// honest answer to "does the stabilizer do anything for me here?".
class DnsVerdict extends Equatable {
  /// Above this every lookup visibly delays each new connection. Under it
  /// a resolver is not the bottleneck of a page or call setup.
  static const double slowThresholdMs = 50;

  /// The network's DNS counts as "as fast" within this margin.
  static const double systemMarginMs = 5;

  final DnsVerdictKind kind;
  final DnsCandidate? bestPublic;
  final DnsCandidate? system;

  const DnsVerdict(this.kind, {this.bestPublic, this.system});

  static const unknown = DnsVerdict(DnsVerdictKind.unknown);

  /// [publicCandidates] measured (null RTT = no answer); [system] the
  /// network's own resolver, measured the same way, when known.
  factory DnsVerdict.evaluate(
    List<DnsCandidate> publicCandidates, {
    DnsCandidate? system,
  }) {
    final answered =
        publicCandidates.where((c) => c.lastRttMs != null).toList()
          ..sort((a, b) => a.lastRttMs!.compareTo(b.lastRttMs!));
    if (publicCandidates.isEmpty) return unknown;
    if (answered.isEmpty) {
      return DnsVerdict(DnsVerdictKind.unreachable, system: system);
    }
    final best = answered.first;
    final systemRtt = system?.lastRttMs;
    final systemFaster =
        systemRtt != null && systemRtt <= best.lastRttMs! + systemMarginMs;
    final allSlow = best.lastRttMs! >= slowThresholdMs;

    final DnsVerdictKind kind;
    if (allSlow) {
      // Both slow: the line is the problem, not the resolver.
      kind =
          systemFaster && systemRtt < slowThresholdMs
              ? DnsVerdictKind.allSlowSystemFaster
              : DnsVerdictKind.allSlow;
    } else {
      kind = systemFaster ? DnsVerdictKind.systemFaster : DnsVerdictKind.ok;
    }
    return DnsVerdict(kind, bestPublic: best, system: system);
  }

  /// Starting would make every app's lookups fail.
  bool get blocksStart => kind == DnsVerdictKind.unreachable;

  /// Worth a confirmation before starting: it would not speed DNS up.
  bool get warnsBeforeStart =>
      kind == DnsVerdictKind.allSlow ||
      kind == DnsVerdictKind.allSlowSystemFaster;

  @override
  List<Object?> get props => [kind, bestPublic, system];
}
