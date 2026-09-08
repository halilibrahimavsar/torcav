import 'package:equatable/equatable.dart';
import 'nat_type.dart';

/// Qualitative grading based on ITU-T G.107 MOS thresholds.
enum CallQualityRating {
  /// MOS >= 4.2: Crisp audio and smooth video with no perceptible delay.
  excellent,

  /// 3.8 <= MOS < 4.2: Clear speech and stable video; minor occasional frame drop.
  good,

  /// 3.3 <= MOS < 3.8: Noticeable impairments; occasional audio stutter or video blur.
  fair,

  /// 2.8 <= MOS < 3.3: Significant delay or robotic voice; frequent keyframe loss.
  poor,

  /// MOS < 2.8: Unusable call quality with frequent dropouts and severe latency.
  bad,
}

/// Comprehensive pre-call diagnostics result.
class CallHealthResult extends Equatable {
  final double mosScore;
  final double rFactor;
  final double rttMs;
  final double jitterMs;
  final double packetLossPct;
  final NatType natType;
  final String? publicIp;
  final DateTime testedAt;

  const CallHealthResult({
    required this.mosScore,
    required this.rFactor,
    required this.rttMs,
    required this.jitterMs,
    required this.packetLossPct,
    required this.natType,
    this.publicIp,
    required this.testedAt,
  });

  CallQualityRating get rating {
    if (mosScore >= 4.2) return CallQualityRating.excellent;
    if (mosScore >= 3.8) return CallQualityRating.good;
    if (mosScore >= 3.3) return CallQualityRating.fair;
    if (mosScore >= 2.8) return CallQualityRating.poor;
    return CallQualityRating.bad;
  }

  CallHealthResult copyWith({
    double? mosScore,
    double? rFactor,
    double? rttMs,
    double? jitterMs,
    double? packetLossPct,
    NatType? natType,
    String? publicIp,
    DateTime? testedAt,
  }) => CallHealthResult(
    mosScore: mosScore ?? this.mosScore,
    rFactor: rFactor ?? this.rFactor,
    rttMs: rttMs ?? this.rttMs,
    jitterMs: jitterMs ?? this.jitterMs,
    packetLossPct: packetLossPct ?? this.packetLossPct,
    natType: natType ?? this.natType,
    publicIp: publicIp ?? this.publicIp,
    testedAt: testedAt ?? this.testedAt,
  );

  @override
  List<Object?> get props => [
    mosScore,
    rFactor,
    rttMs,
    jitterMs,
    packetLossPct,
    natType,
    publicIp,
    testedAt,
  ];
}
