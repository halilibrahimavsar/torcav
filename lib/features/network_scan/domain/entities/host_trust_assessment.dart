import 'package:equatable/equatable.dart';

/// What the user sees on a LAN device card.
enum HostTrustLevel {
  /// No port of this device has been probed, and nothing else was found.
  /// Not a verdict.
  unchecked,

  /// Ports were probed and nothing risky answered.
  safe,

  /// One or more medium-severity findings, an unexpected device or a
  /// service that *can* be misconfigured. Worth a glance.
  caution,

  /// At least one high or critical finding — open service that should
  /// not be exposed, gateway in an unsafe configuration, etc.
  risky,
}

/// The one sentence next to the badge; worded by the widget.
enum HostTrustHeadline {
  routerClean,
  routerUnchecked,
  noRiskyPorts,
  portsUnchecked,
  unfamiliar,

  /// The first reason's own summary.
  finding,
  multipleIssues,
  someWeakSignals,
}

enum HostTrustReasonKind { finding, highExposure, unfamiliarDevice }

/// One reason that contributed to the assessment. [summary] and
/// [remediation] carry a scan finding's text; the other kinds are worded by
/// the widget, with [score] for [HostTrustReasonKind.highExposure].
class HostTrustReason extends Equatable {
  final HostTrustReasonKind kind;
  final String summary;
  final String? remediation;
  final double? score;

  const HostTrustReason({
    this.kind = HostTrustReasonKind.finding,
    this.summary = '',
    this.remediation,
    this.score,
  });

  @override
  List<Object?> get props => [kind, summary, remediation, score];
}

class HostTrustAssessment extends Equatable {
  final HostTrustLevel level;
  final List<HostTrustReason> reasons;
  final HostTrustHeadline headline;

  const HostTrustAssessment({
    required this.level,
    required this.headline,
    required this.reasons,
  });

  @override
  List<Object?> get props => [level, headline, reasons];
}
