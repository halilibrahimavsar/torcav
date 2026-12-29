import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/features/performance/domain/entities/measured_on.dart';
import 'package:torcav/features/cellular/domain/entities/cellular_status.dart';
import 'package:torcav/core/network/network_context_type.dart';
import 'package:torcav/features/dashboard/domain/entities/status_summary.dart';
import 'package:torcav/features/dashboard/domain/services/status_summary_builder.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_evidence.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_inputs.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_result.dart';
import 'package:torcav/features/diagnostics/domain/entities/root_cause_category.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_result.dart';
import 'package:torcav/features/security/domain/entities/security_assessment.dart';

DiagnosisResult _diagnosis(
  RootCauseCategory primary,
  Map<RootCauseCategory, double> severities,
) => DiagnosisResult(
  timestamp: DateTime(2026, 11, 3),
  primaryCause: primary,
  allEvidence: [
    for (final e in severities.entries)
      DiagnosisEvidence(category: e.key, severity: e.value),
  ],
  inputs: const DiagnosisInputs(
    connectedNetwork: null,
    visibleNetworks: [],
    speedTest: null,
    gatewayPingMs: null,
    dnsBenchmark: null,
    context: NetworkContextType.home,
  ),
);

SpeedTestResult _speed(double download) => SpeedTestResult(
  recordedAt: DateTime(2026, 11, 3, 10),
  latencyMs: 20,
  jitterMs: 3,
  downloadMbps: download,
  uploadMbps: 10,
  measuredOn: const MeasuredOn(link: MeasuredLink.wifi),
);

SecurityAssessment _assessment(
  SecurityStatus status, [
  List<String> risks = const [],
]) => SecurityAssessment(
  score: 80,
  status: status,
  evidenceFindings: const [],
  riskFactors: [for (final r in risks) RiskFactor(r)],
);

void main() {
  const builder = StatusSummaryBuilder();

  group('on mobile data', () {
    test('the verdict is about the mobile signal, not "no connection"', () {
      final s = builder.build(
        isConnected: false,
        mobile: const CellularStatus(
          operatorName: 'Turkcell',
          generation: '4G',
          dbm: -95,
          level: 3,
          mobileDataActive: true,
        ),
      );
      expect(s.onMobileData, isTrue);
      expect(s.overall, StatusLevel.good);
      expect(s.signal.level, StatusLevel.good);
      expect(s.signal.rssi, -95);
    });

    test('a weak mobile signal is a problem', () {
      final s = builder.build(
        isConnected: false,
        mobile: const CellularStatus(level: 1, mobileDataActive: true),
      );
      expect(s.overall, StatusLevel.problem);
    });

    test('an unread mobile signal stays unknown rather than guessed', () {
      final s = builder.build(
        isConnected: false,
        mobile: const CellularStatus(
          mobileDataActive: true,
          permissionMissing: true,
        ),
      );
      expect(s.overall, StatusLevel.unknown);
    });

    test('a SIM that is not carrying data is still "not connected"', () {
      final s = builder.build(
        isConnected: false,
        mobile: const CellularStatus(level: 4),
      );
      expect(s.onMobileData, isFalse);
      expect(s.overall, StatusLevel.problem);
    });
  });

  group('overall verdict', () {
    test('not connected is a problem whatever else is known', () {
      final s = builder.build(
        isConnected: false,
        diagnosis: _diagnosis(RootCauseCategory.healthy, {}),
        rssi: -40,
      );
      expect(s.isConnected, isFalse);
      expect(s.overall, StatusLevel.problem);
      expect(s.signal.level, StatusLevel.unknown);
    });

    test('a healthy diagnosis is good and names no cause', () {
      final s = builder.build(
        isConnected: true,
        lastSpeedTest: _speed(90),
        diagnosis: _diagnosis(RootCauseCategory.healthy, {
          RootCauseCategory.weakSignal: 0.1,
        }),
      );
      expect(s.overall, StatusLevel.good);
      expect(s.cause, RootCauseCategory.healthy);
      expect(s.causeEvidence, isNull);
    });

    test('without a speed measurement nothing is called good', () {
      final s = builder.build(isConnected: true);
      expect(s.cause, RootCauseCategory.healthy);
      expect(s.overall, StatusLevel.unknown);
      expect(s.notMeasured, isTrue);
    });

    test('a mild cause is attention, a severe one is a problem', () {
      final mild = builder.build(
        isConnected: true,
        diagnosis: _diagnosis(RootCauseCategory.crowdedChannel, {
          RootCauseCategory.crowdedChannel: 0.5,
        }),
      );
      final severe = builder.build(
        isConnected: true,
        diagnosis: _diagnosis(RootCauseCategory.crowdedChannel, {
          RootCauseCategory.crowdedChannel: 0.9,
        }),
      );
      expect(mild.overall, StatusLevel.attention);
      expect(severe.overall, StatusLevel.problem);
      expect(severe.causeEvidence?.severity, 0.9);
    });

    test(
      'other issues: above the floor, most severe first, primary left out',
      () {
        final s = builder.build(
          isConnected: true,
          diagnosis: _diagnosis(RootCauseCategory.crowdedChannel, {
            RootCauseCategory.crowdedChannel: 0.9,
            RootCauseCategory.slowDns: 0.5,
            RootCauseCategory.weakSignal: 0.7,
            RootCauseCategory.bufferbloat: 0.2,
          }),
        );
        expect(s.otherIssues, [
          RootCauseCategory.weakSignal,
          RootCauseCategory.slowDns,
        ]);
      },
    );
  });

  group('signal tile', () {
    test('bands by RSSI', () {
      StatusLevel at(int rssi) =>
          builder.build(isConnected: true, rssi: rssi).signal.level;
      expect(at(-50), StatusLevel.good);
      expect(at(-60), StatusLevel.good);
      expect(at(-65), StatusLevel.attention);
      expect(at(-70), StatusLevel.attention);
      expect(at(-75), StatusLevel.problem);
    });

    test('falls back to quality, then to unknown', () {
      expect(
        builder.build(isConnected: true, signalQualityPct: 80).signal.level,
        StatusLevel.good,
      );
      expect(
        builder.build(isConnected: true, signalQualityPct: 30).signal.level,
        StatusLevel.problem,
      );
      expect(
        builder.build(isConnected: true).signal.level,
        StatusLevel.unknown,
      );
    });
  });

  group('speed tile', () {
    test('no test means unknown, not "slow"', () {
      final s = builder.build(isConnected: true, planMbps: 100);
      expect(s.speed.level, StatusLevel.unknown);
      expect(s.speed.planMbps, 100);
    });

    test('against a plan, uses the plan-comparison thresholds', () {
      SpeedReading at(double mbps) =>
          builder
              .build(
                isConnected: true,
                lastSpeedTest: _speed(mbps),
                planMbps: 100,
              )
              .speed;
      expect(at(92).level, StatusLevel.good);
      expect(at(92).deliveredPct, 92);
      expect(at(60).level, StatusLevel.attention);
      expect(at(41).level, StatusLevel.problem);
      expect(at(41).deliveredPct, 41);
    });

    test('without a plan, never calls it a problem', () {
      final slow =
          builder.build(isConnected: true, lastSpeedTest: _speed(5)).speed;
      final fine =
          builder.build(isConnected: true, lastSpeedTest: _speed(80)).speed;
      expect(slow.level, StatusLevel.attention);
      expect(slow.deliveredPct, isNull);
      expect(fine.level, StatusLevel.good);
    });
  });

  group('security tile', () {
    test('follows the connected network status', () {
      StatusLevel at(SecurityStatus status) =>
          builder
              .build(
                isConnected: true,
                connectedAssessment: _assessment(status),
              )
              .security
              .level;
      expect(at(SecurityStatus.secure), StatusLevel.good);
      expect(at(SecurityStatus.moderate), StatusLevel.attention);
      expect(at(SecurityStatus.atRisk), StatusLevel.problem);
      expect(at(SecurityStatus.critical), StatusLevel.problem);
    });

    test('unread alerts lift a good network to attention, never lower', () {
      final good = builder.build(
        isConnected: true,
        connectedAssessment: _assessment(SecurityStatus.secure),
        unreadAlerts: 2,
      );
      final risky = builder.build(
        isConnected: true,
        connectedAssessment: _assessment(SecurityStatus.critical),
        unreadAlerts: 2,
      );
      expect(good.security.level, StatusLevel.attention);
      expect(good.security.unreadAlerts, 2);
      expect(risky.security.level, StatusLevel.problem);
    });
  });

  group('one verdict', () {
    final healthy = _diagnosis(RootCauseCategory.healthy, const {});

    test('an open home network leads instead of "All good"', () {
      final s = builder.build(
        isConnected: true,
        diagnosis: healthy,
        rssi: -50,
        connectedAssessment: _assessment(SecurityStatus.critical, [
          'riskFactorNoEncryption',
        ]),
        context: NetworkContextType.home,
      );
      expect(s.securityConcern, SecurityConcern.openNetwork);
      expect(s.overall, StatusLevel.problem);
      expect(s.security.concern, SecurityConcern.openNetwork);
    });

    test('WEP/WPA reads as outdated protection', () {
      final s = builder.build(
        isConnected: true,
        diagnosis: healthy,
        connectedAssessment: _assessment(SecurityStatus.atRisk, [
          'riskFactorDeprecatedEncryption',
        ]),
      );
      expect(s.securityConcern, SecurityConcern.outdatedEncryption);
    });

    test('an open café network is something to know, not a fault', () {
      final s = builder.build(
        isConnected: true,
        diagnosis: healthy,
        connectedAssessment: _assessment(SecurityStatus.critical, [
          'riskFactorNoEncryption',
        ]),
        context: NetworkContextType.public,
      );
      expect(s.securityConcern, SecurityConcern.publicNetwork);
      expect(s.overall, StatusLevel.attention);
    });

    test('a connection cause still leads over a security finding', () {
      final s = builder.build(
        isConnected: true,
        diagnosis: _diagnosis(RootCauseCategory.weakSignal, const {
          RootCauseCategory.weakSignal: 0.8,
        }),
        connectedAssessment: _assessment(SecurityStatus.critical, [
          'riskFactorNoEncryption',
        ]),
      );
      expect(s.cause, RootCauseCategory.weakSignal);
      expect(s.securityConcern, isNull);
      expect(s.security.level, StatusLevel.problem);
    });

    test('unread alerts alone never take the headline', () {
      final s = builder.build(
        isConnected: true,
        diagnosis: healthy,
        lastSpeedTest: _speed(90),
        connectedAssessment: _assessment(SecurityStatus.secure),
        unreadAlerts: 1,
      );
      expect(s.securityConcern, isNull);
      expect(s.overall, StatusLevel.good);
      expect(s.needsLook, isTrue);
    });

    test('all tiles good means no note under "All good"', () {
      final s = builder.build(
        isConnected: true,
        diagnosis: healthy,
        rssi: -50,
        lastSpeedTest: _speed(95),
        planMbps: 100,
        connectedAssessment: _assessment(SecurityStatus.secure),
      );
      expect(s.overall, StatusLevel.good);
      expect(s.needsLook, isFalse);
    });
  });

  test('a mobile-data result is never held against the home plan', () {
    final summary = const StatusSummaryBuilder().build(
      isConnected: true,
      lastSpeedTest: SpeedTestResult(
        recordedAt: DateTime(2026, 11, 24, 9),
        latencyMs: 40,
        jitterMs: 5,
        downloadMbps: 12,
        uploadMbps: 4,
        measuredOn: const MeasuredOn(link: MeasuredLink.mobile),
      ),
      planMbps: 100,
    );
    expect(summary.speed.planMbps, isNull);
    expect(summary.speed.deliveredPct, isNull);
    expect(summary.speed.overMobile, isTrue);
  });
}
