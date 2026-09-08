import '../entities/call_health_result.dart';

/// Pure computational service implementing the ITU-T G.107 E-Model
/// for VoIP and WebRTC Transmission Rating Factor (R) and Mean Opinion Score (MOS).
class MosCalculator {
  const MosCalculator._();

  /// Calculates the ITU-T G.107 Transmission Rating Factor (R) from network metrics.
  /// R ranges from 0 (terrible) to ~94 (pristine wideband audio).
  static double calculateRFactor({
    required double rttMs,
    required double jitterMs,
    required double packetLossPct,
  }) {
    // R0: Basic signal-to-noise ratio baseline for digital VoIP codecs (Opus/G.711)
    const double r0 = 94.0;

    // Is: Simultaneous impairments (quantization distortion)
    const double isImpairment = 1.4;

    // Effective one-way delay T in ms including jitter buffer compensation
    final double oneWayDelay = (rttMs / 2.0) + (2.0 * jitterMs) + 10.0;

    // Id: Delay impairment factor
    double id;
    if (oneWayDelay < 100.0) {
      id = 0.024 * oneWayDelay;
    } else if (oneWayDelay <= 177.3) {
      id = 0.024 * oneWayDelay;
    } else {
      id = 0.024 * oneWayDelay + 0.11 * (oneWayDelay - 177.3);
    }

    // Ie-eff: Equipment impairment factor under packet loss
    const double ie = 5.0; // Opus codec baseline impairment
    const double bpl = 10.0; // Packet loss robustness factor for Opus
    final double safeLoss = packetLossPct.clamp(0.0, 100.0);
    final double ieEff = ie + (95.0 - ie) * (safeLoss / (safeLoss + bpl));

    // Calculate total transmission rating factor
    final double r = r0 - isImpairment - id - ieEff;
    return r.clamp(0.0, 100.0);
  }

  /// Converts the ITU-T G.107 Transmission Rating Factor (R) to a 1.0 - 4.5 MOS score.
  static double rFactorToMos(double rFactor) {
    if (rFactor <= 0.0) return 1.0;
    if (rFactor >= 100.0) return 4.5;

    final double mos =
        1.0 +
        (0.035 * rFactor) +
        (rFactor * (rFactor - 60.0) * (100.0 - rFactor) * 0.000007);

    return mos.clamp(1.0, 4.5);
  }

  /// Convenience method calculating both R-factor and MOS from network metrics.
  static double calculateMos({
    required double rttMs,
    required double jitterMs,
    required double packetLossPct,
  }) {
    final r = calculateRFactor(
      rttMs: rttMs,
      jitterMs: jitterMs,
      packetLossPct: packetLossPct,
    );
    return rFactorToMos(r);
  }

  /// Maps a MOS score to its qualitative rating tier.
  static CallQualityRating rate(double mosScore) {
    if (mosScore >= 4.2) return CallQualityRating.excellent;
    if (mosScore >= 3.8) return CallQualityRating.good;
    if (mosScore >= 3.3) return CallQualityRating.fair;
    if (mosScore >= 2.8) return CallQualityRating.poor;
    return CallQualityRating.bad;
  }
}
