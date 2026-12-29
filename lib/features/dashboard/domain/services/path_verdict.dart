import 'package:equatable/equatable.dart';

import '../../../diagnostics/domain/entities/root_cause_category.dart';
import '../entities/status_summary.dart';

/// How one stretch of the way to the internet is doing.
enum LegCondition {
  ok,
  slow,

  /// Nothing gets through.
  off,

  /// Never measured on this connection.
  unknown,

  /// Measured, but the stretch before it is the bottleneck: what lies
  /// behind it cannot be judged from here.
  hidden,
}

/// The two stretches between the phone and the internet: phone → router (or
/// cell tower), and router → internet.
///
/// Derived from the same [StatusSummary] the headline is, and only from its
/// *leading* cause — a picture that marked a minor issue would argue with the
/// sentence above it.
class PathVerdict extends Equatable {
  const PathVerdict({required this.radio, required this.line});

  factory PathVerdict.of(StatusSummary s) {
    if (s.onMobileData) {
      return PathVerdict(
        radio: _radio(s.signal.level),
        line: _line(s.speed.level),
      );
    }
    if (!s.isConnected) {
      return const PathVerdict(
        radio: LegCondition.off,
        line: LegCondition.unknown,
      );
    }
    switch (s.cause) {
      case RootCauseCategory.noInternet:
        return PathVerdict(
          radio: _radio(s.signal.level),
          line: LegCondition.off,
        );
      case RootCauseCategory.weakSignal:
      case RootCauseCategory.wifiLinkLimited:
      case RootCauseCategory.crowdedChannel:
        return PathVerdict(
          radio: LegCondition.slow,
          line: switch (s.speed.level) {
            StatusLevel.good => LegCondition.ok,
            StatusLevel.unknown => LegCondition.unknown,
            _ => LegCondition.hidden,
          },
        );
      case RootCauseCategory.ispSlow:
      case RootCauseCategory.bufferbloat:
      case RootCauseCategory.slowDns:
      case RootCauseCategory.mobileSlow:
        return PathVerdict(
          radio: _radio(s.signal.level),
          line: LegCondition.slow,
        );
      case RootCauseCategory.healthy:
        return PathVerdict(
          radio: _radio(s.signal.level),
          line: _line(s.speed.level),
        );
    }
  }

  final LegCondition radio;
  final LegCondition line;

  static LegCondition _radio(StatusLevel level) => switch (level) {
    StatusLevel.good || StatusLevel.attention => LegCondition.ok,
    StatusLevel.problem => LegCondition.slow,
    StatusLevel.unknown => LegCondition.unknown,
  };

  static LegCondition _line(StatusLevel level) => switch (level) {
    StatusLevel.good => LegCondition.ok,
    StatusLevel.attention || StatusLevel.problem => LegCondition.slow,
    StatusLevel.unknown => LegCondition.unknown,
  };

  @override
  List<Object?> get props => [radio, line];
}
