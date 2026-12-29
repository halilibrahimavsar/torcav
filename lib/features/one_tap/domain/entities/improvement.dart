import 'package:equatable/equatable.dart';

/// What Torcav can do by itself, on this phone, once the user says yes.
///
/// Nothing here touches the router, the network or another device; those
/// steps stay with the user (`FixGuidePage`).
enum ImprovementKind {
  /// Look names up at a resolver that was measured to answer faster.
  fasterDns,

  /// Sample the speed twice a day, so one low result becomes evidence.
  evidenceProbe,

  /// Check the connection while the app is closed.
  backgroundWatch,
}

/// One improvement worth offering now, with what it was judged on.
class Improvement extends Equatable {
  const Improvement(
    this.kind, {
    this.preselected = true,
    this.beforeMs,
    this.afterMs,
  });

  final ImprovementKind kind;

  /// False when the user already said "not now" to it: still listed, since
  /// they asked what can be done, but not decided for them.
  final bool preselected;

  /// Lookup time of the DNS in use and of the faster one, both measured.
  final int? beforeMs;
  final int? afterMs;

  @override
  List<Object?> get props => [kind, preselected, beforeMs, afterMs];
}
