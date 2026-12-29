import 'package:torcav/core/utils/local_number.dart';
import 'package:injectable/injectable.dart';

import 'package:torcav/core/network/network_context_type.dart';
import '../../../performance/domain/entities/plan_comparison.dart';
import '../../../security/domain/entities/dns_test_result.dart';
import '../../../wifi_scan/domain/entities/wifi_network.dart';
import '../../../wifi_scan/domain/services/channel_rating_engine.dart';
import '../entities/diagnosis_evidence.dart';
import '../entities/diagnosis_inputs.dart';
import '../entities/diagnosis_result.dart';
import '../entities/diagnostic_action.dart';
import '../entities/root_cause_category.dart';
import 'thresholds.dart';

/// Pure decision function. Maps [DiagnosisInputs] → [DiagnosisResult] by
/// scoring each [RootCauseCategory] independently and returning the highest-
/// severity category as the primary cause.
@lazySingleton
class DiagnoseUseCase {
  final ChannelRatingEngine _ratingEngine;

  DiagnoseUseCase(this._ratingEngine);

  DiagnosisResult call(DiagnosisInputs inputs) {
    final evidence = <DiagnosisEvidence>[];

    if (inputs.internetUnreachable) {
      evidence.add(
        const DiagnosisEvidence(
          category: RootCauseCategory.noInternet,
          severity: 1,
        ),
      );
    }

    final signal = _evaluateWeakSignal(inputs.connectedNetwork);
    if (signal != null) evidence.add(signal);

    final channel = _evaluateCrowdedChannel(inputs);
    if (channel != null) evidence.add(channel);

    // A result over mobile data describes the operator's network: no router,
    // plan or home-line advice follows from it.
    final overMobile = inputs.speedTest?.measuredOn.isMobile ?? false;

    final bufferbloat =
        overMobile ? null : _evaluateBufferbloat(inputs.speedTest);
    if (bufferbloat != null) evidence.add(bufferbloat);

    final dns = _evaluateSlowDns(inputs.dnsBenchmark, inputs.systemDns);
    if (dns != null) evidence.add(dns);

    // ISP suppressed on public/guest networks — the user does not own the
    // upstream link, so suggesting "call your ISP" would be misleading.
    if (overMobile) {
      final mobile = _evaluateMobileSlow(inputs);
      if (mobile != null) evidence.add(mobile);
    } else if (inputs.context != NetworkContextType.public &&
        inputs.context != NetworkContextType.guest) {
      final isp = _evaluateIspSlow(inputs);
      // With a weak Wi-Fi signal the slow reading is the Wi-Fi's: the line
      // behind it was not measured.
      final weakWifi =
          (signal?.severity ?? 0) >=
          DiagnosticThresholds.primaryCauseSeverityFloor;
      if (isp != null &&
          !(weakWifi && isp.category == RootCauseCategory.ispSlow)) {
        evidence.add(isp);
      }
    }

    evidence.sort((a, b) => b.severity.compareTo(a.severity));

    final primary =
        inputs.internetUnreachable
            ? RootCauseCategory.noInternet
            : (evidence.isEmpty ||
                evidence.first.severity <
                    DiagnosticThresholds.primaryCauseSeverityFloor)
            ? RootCauseCategory.healthy
            : evidence.first.category;

    return DiagnosisResult(
      timestamp: DateTime.now(),
      primaryCause: primary,
      allEvidence: List.unmodifiable(evidence),
      inputs: inputs,
    );
  }

  DiagnosisEvidence? _evaluateWeakSignal(WifiNetwork? connected) {
    if (connected == null) return null;
    final rssi = connected.signalStrength;
    final span =
        (DiagnosticThresholds.rssiHealthyDbm -
                DiagnosticThresholds.rssiSevereDbm)
            .toDouble(); // 20
    final raw = (DiagnosticThresholds.rssiHealthyDbm - rssi) / span;
    final severity = raw.clamp(0.0, 1.0);
    return DiagnosisEvidence(
      category: RootCauseCategory.weakSignal,
      severity: severity,
      metricKey: 'sdMetricRssi',
      metricParams: {'rssi': rssi},
      thresholdKey: 'sdThresholdRssi',
      thresholdParams: {
        'healthy': DiagnosticThresholds.rssiHealthyDbm,
        'severe': DiagnosticThresholds.rssiSevereDbm,
      },
      actions: const [
        DiagnosticAction(labelKey: 'speedDoctorActionMoveCloser'),
        DiagnosticAction(labelKey: 'speedDoctorActionAddMesh'),
        DiagnosticAction(labelKey: 'speedDoctorActionSwitchTo5Ghz'),
      ],
    );
  }

  DiagnosisEvidence? _evaluateCrowdedChannel(DiagnosisInputs inputs) {
    final connected = inputs.connectedNetwork;
    if (connected == null || inputs.visibleNetworks.isEmpty) return null;

    // The user's own radios are not their channel's crowd.
    final ratings = _ratingEngine.calculateRatings(
      ChannelRatingEngine.neighboursOf(
        inputs.visibleNetworks,
        bssid: connected.bssid,
        ssid: connected.ssid,
      ),
    );
    if (ratings.isEmpty) return null;

    // Find the rating row matching the connected network's frequency.
    // Channel-number alone collides between 2.4 and 6 GHz so we match by
    // frequency, the same key the rating engine uses internally.
    final connectedRating = ratings.firstWhere(
      (r) => r.frequency == connected.frequency,
      orElse: () => ratings.first,
    );

    final score = connectedRating.rating; // 0..10
    const span =
        DiagnosticThresholds.channelHealthyScore -
        DiagnosticThresholds.channelSevereScore;
    final raw = (DiagnosticThresholds.channelHealthyScore - score) / span;
    final severity = raw.clamp(0.0, 1.0);

    return DiagnosisEvidence(
      category: RootCauseCategory.crowdedChannel,
      severity: severity,
      metricKey: 'sdMetricChannel',
      metricParams: {
        'channel': connectedRating.channel,
        'score': score.fixed(1),
      },
      thresholdKey: 'sdThresholdChannel',
      thresholdParams: {
        'healthy': DiagnosticThresholds.channelHealthyScore.fixed(1),
        'severe': DiagnosticThresholds.channelSevereScore.fixed(1),
      },
      actions: const [
        DiagnosticAction(labelKey: 'speedDoctorActionChangeChannel'),
        DiagnosticAction(labelKey: 'speedDoctorActionMoveTo5Ghz'),
      ],
    );
  }

  DiagnosisEvidence? _evaluateBufferbloat(speedTest) {
    if (speedTest == null) return null;
    final induced = speedTest.loadedLatencyMs - speedTest.latencyMs;
    if (induced.isNaN || induced.isInfinite) return null;
    const span =
        DiagnosticThresholds.bufferbloatSevereMs -
        DiagnosticThresholds.bufferbloatHealthyMs;
    final raw = (induced - DiagnosticThresholds.bufferbloatHealthyMs) / span;
    final severity = raw.clamp(0.0, 1.0).toDouble();
    return DiagnosisEvidence(
      category: RootCauseCategory.bufferbloat,
      severity: severity,
      metricKey: 'sdMetricBufferbloat',
      metricParams: {
        'induced': induced.toStringAsFixed(0),
        'latency': speedTest.latencyMs.toStringAsFixed(0),
        'loaded': speedTest.loadedLatencyMs.toStringAsFixed(0),
      },
      thresholdKey: 'sdThresholdBufferbloat',
      thresholdParams: {
        'healthy': DiagnosticThresholds.bufferbloatHealthyMs.toStringAsFixed(0),
        'severe': DiagnosticThresholds.bufferbloatSevereMs.toStringAsFixed(0),
      },
      actions: const [
        DiagnosticAction(
          labelKey: 'speedDoctorActionEnableQos',
          deepLinkRoute: 'router-hardening',
        ),
        DiagnosticAction(labelKey: 'speedDoctorActionUpdateFirmware'),
      ],
    );
  }

  DiagnosisEvidence? _evaluateMobileSlow(DiagnosisInputs inputs) {
    final download = inputs.speedTest!.downloadMbps;
    final severity =
        ((DiagnosticThresholds.ispSlowAbsoluteMbps - download) /
                DiagnosticThresholds.ispSlowAbsoluteMbps)
            .clamp(0.0, 1.0)
            .toDouble();
    if (severity <= 0) return null;
    return DiagnosisEvidence(
      category: RootCauseCategory.mobileSlow,
      severity: severity,
      metricKey: 'sdMetricIspNoPhy',
      metricParams: {'download': download.fixed(1)},
      thresholdKey: 'sdThresholdIsp',
      thresholdParams: {
        'healthy': DiagnosticThresholds.ispSlowAbsoluteMbps.toStringAsFixed(0),
      },
    );
  }

  DiagnosisEvidence? _evaluateIspSlow(DiagnosisInputs inputs) {
    final speed = inputs.speedTest;
    final connected = inputs.connectedNetwork;
    if (speed == null) return null;

    final plan = inputs.planMbps;
    if (plan != null && plan > 0) {
      return _evaluatePlanShortfall(inputs, speed.downloadMbps, plan);
    }

    final phy = connected?.estimatedMaxThroughputMbps;
    final download = speed.downloadMbps;

    // We only blame the ISP when the radio link is clearly capable of more.
    // If we don't know PHY (no Android extended fields), require the
    // absolute floor alone.
    final phyHeadroomOk =
        phy == null
            ? true
            : (download / phy) <= DiagnosticThresholds.ispSlowPhyRatioCeiling;
    if (!phyHeadroomOk) return null;

    final shortfall =
        (DiagnosticThresholds.ispSlowAbsoluteMbps - download) /
        DiagnosticThresholds.ispSlowAbsoluteMbps;
    final severity = shortfall.clamp(0.0, 1.0).toDouble();
    if (severity <= 0) return null;

    return DiagnosisEvidence(
      category: RootCauseCategory.ispSlow,
      severity: severity,
      metricKey: phy == null ? 'sdMetricIspNoPhy' : 'sdMetricIsp',
      metricParams: {
        'download': download.fixed(1),
        'phy': phy?.toStringAsFixed(0),
      },
      thresholdKey: 'sdThresholdIsp',
      thresholdParams: {
        'healthy': DiagnosticThresholds.ispSlowAbsoluteMbps.toStringAsFixed(0),
      },
      actions: const [
        DiagnosticAction(labelKey: 'speedDoctorActionCallIsp'),
        DiagnosticAction(labelKey: 'speedDoctorActionRunWiredTest'),
      ],
    );
  }

  /// With a declared plan, "slow" means "well below what is paid for" — the
  /// same line the Status speed tile and the plan card draw, so the hero,
  /// the tile and the Speed Doctor give one answer.
  ///
  /// When the phone's own Wi-Fi link rate could not have carried the plan,
  /// the shortfall is the Wi-Fi's, not the provider's: blaming the line then
  /// would send the user to a complaint the provider rightly rejects.
  DiagnosisEvidence? _evaluatePlanShortfall(
    DiagnosisInputs inputs,
    double download,
    double plan,
  ) {
    final ratio = download / plan;
    final severity = planShortfallSeverity(ratio);
    if (severity <= 0) return null;

    final link = inputs.linkSpeedMbps;
    // A link rate below what was actually downloaded is an idle or stale
    // reading (radios drop the rate when quiet), not a ceiling.
    final linkCredible = link != null && link > 0 && link >= download;
    final neededLink =
        plan *
        PlanComparison.deliveringRatio /
        DiagnosticThresholds.wifiPracticalShare;
    if (linkCredible && link < neededLink) {
      return DiagnosisEvidence(
        category: RootCauseCategory.wifiLinkLimited,
        severity: severity,
        metricKey: 'sdMetricWifiLink',
        metricParams: {'link': '$link', 'plan': _mbps(plan)},
        thresholdKey: 'sdThresholdWifiLink',
        thresholdParams: {'needed': neededLink.ceil().toString()},
        actions: const [
          DiagnosticAction(labelKey: 'speedDoctorActionSwitchTo5Ghz'),
          DiagnosticAction(labelKey: 'speedDoctorActionMoveCloser'),
        ],
      );
    }

    return DiagnosisEvidence(
      category: RootCauseCategory.ispSlow,
      severity: severity,
      metricKey: 'sdMetricIspPlan',
      metricParams: {
        'download': download.fixed(1),
        'plan': _mbps(plan),
        'pct': (ratio * 100).round().toString(),
      },
      thresholdKey: 'sdThresholdIspPlan',
      thresholdParams: {
        'healthy': (PlanComparison.deliveringRatio * 100).round().toString(),
      },
      actions: const [
        DiagnosticAction(labelKey: 'speedDoctorActionCallIsp'),
        DiagnosticAction(labelKey: 'speedDoctorActionRunWiredTest'),
      ],
    );
  }

  /// Severity of delivering [ratio] of the plan, on the scale every other
  /// rule uses: 0 at or above the "delivering" line, from the primary-cause
  /// floor (0.4, "worth watching") up to just under the problem line (0.7)
  /// across the "acceptable" band, and 0.7–1.0 below it — so the hero's
  /// attention/problem split falls exactly where the plan card's does.
  static double planShortfallSeverity(double ratio) {
    const delivering = PlanComparison.deliveringRatio;
    const acceptable = PlanComparison.acceptableRatio;
    const floor = DiagnosticThresholds.primaryCauseSeverityFloor;
    if (ratio.isNaN || ratio >= delivering) return 0;
    if (ratio >= acceptable) {
      return floor + (delivering - ratio) / (delivering - acceptable) * 0.29;
    }
    return (0.7 + (acceptable - ratio) / acceptable * 0.3).clamp(0.7, 1.0);
  }

  static String _mbps(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : v.fixed(1);

  DiagnosisEvidence? _evaluateSlowDns(
    DnsBenchmarkResult? best,
    DnsBenchmarkResult? system,
  ) {
    if (best == null || best.latencyMs < 0) return null; // -1: failed probe
    // Without a reading of the resolver in use, the best public one is the
    // only DNS figure there is.
    final comparable = system != null && system.latencyMs >= 0;
    final latency = comparable ? system.latencyMs : best.latencyMs;
    final switchable =
        !comparable ||
        DiagnosticThresholds.dnsWorthSwitching(
          currentMs: system.latencyMs,
          candidateMs: best.latencyMs,
        );
    final span =
        (DiagnosticThresholds.dnsSevereMs - DiagnosticThresholds.dnsHealthyMs)
            .toDouble();
    final raw = (latency - DiagnosticThresholds.dnsHealthyMs) / span;
    // Nothing faster to switch to means DNS is not what to fix.
    final severity = switchable ? raw.clamp(0.0, 1.0).toDouble() : 0.0;
    return DiagnosisEvidence(
      category: RootCauseCategory.slowDns,
      severity: severity,
      metricKey: comparable ? 'sdMetricDnsCurrent' : 'sdMetricDns',
      metricParams: {
        'name': best.name,
        'latency': latency,
        if (comparable) 'best': best.latencyMs,
      },
      thresholdKey: 'sdThresholdDns',
      thresholdParams: {
        'healthy': DiagnosticThresholds.dnsHealthyMs,
        'severe': DiagnosticThresholds.dnsSevereMs,
      },
      actions: const [
        DiagnosticAction(labelKey: 'speedDoctorActionChangeDns'),
        DiagnosticAction(labelKey: 'speedDoctorActionEnableDoh'),
      ],
    );
  }
}
