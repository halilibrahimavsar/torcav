import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/core/network/network_context_type.dart';
import 'package:torcav/core/settings/app_settings.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_evidence.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_inputs.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_result.dart';
import 'package:torcav/features/diagnostics/domain/entities/root_cause_category.dart';
import 'package:torcav/features/one_tap/domain/entities/improvement.dart';
import 'package:torcav/features/one_tap/domain/services/one_tap_planner.dart';
import 'package:torcav/features/ping_stabilizer/domain/entities/dns_candidate.dart';
import 'package:torcav/features/ping_stabilizer/domain/services/dns_verdict.dart';

DiagnosisResult _diagnosis(RootCauseCategory cause, {double? plan}) =>
    DiagnosisResult(
      timestamp: DateTime(2026, 12, 22),
      primaryCause: cause,
      allEvidence: [
        if (cause != RootCauseCategory.healthy)
          DiagnosisEvidence(category: cause, severity: 0.8),
      ],
      inputs: DiagnosisInputs(
        connectedNetwork: null,
        visibleNetworks: const [],
        speedTest: null,
        gatewayPingMs: null,
        dnsBenchmark: null,
        context: NetworkContextType.home,
        planMbps: plan,
      ),
    );

DnsVerdict _dns({double? system, double best = 12}) => DnsVerdict.evaluate(
  [DnsCandidate(ip: '1.1.1.1', label: 'Cloudflare', lastRttMs: best)],
  system:
      system == null
          ? null
          : DnsCandidate(ip: '192.168.1.1', label: 'modem', lastRttMs: system),
);

const _watched = AppSettings(backgroundMonitoringEnabled: true);

void main() {
  List<ImprovementKind> kinds({
    RootCauseCategory cause = RootCauseCategory.healthy,
    double? plan,
    DnsVerdict? dns,
    bool dnsActive = false,
    AppSettings settings = _watched,
  }) =>
      const OneTapPlanner()
          .plan(
            diagnosis: _diagnosis(cause, plan: plan),
            dns: dns ?? _dns(system: 14),
            dnsActive: dnsActive,
            settings: settings,
          )
          .map((i) => i.kind)
          .toList();

  test('a healthy line with everything on: nothing is made up', () {
    expect(kinds(), isEmpty);
  });

  test('faster DNS only when it was measured to be clearly faster', () {
    expect(kinds(dns: _dns(system: 48)), [ImprovementKind.fasterDns]);
    expect(kinds(dns: _dns(system: 20)), isEmpty);
    expect(kinds(dns: _dns()), isEmpty, reason: 'nothing to compare with');
    expect(kinds(dns: _dns(system: 48), dnsActive: true), isEmpty);
    expect(kinds(dns: DnsVerdict.unknown), isEmpty);
  });

  test('the offer carries both measured times', () {
    final offer =
        const OneTapPlanner()
            .plan(
              diagnosis: _diagnosis(RootCauseCategory.slowDns),
              dns: _dns(system: 48.4),
              dnsActive: false,
              settings: _watched,
            )
            .single;
    expect((offer.beforeMs, offer.afterMs), (48, 12));
  });

  test('evidence is collected only for a line below its plan', () {
    const slow = RootCauseCategory.ispSlow;
    expect(kinds(cause: slow, plan: 100), [ImprovementKind.evidenceProbe]);
    expect(kinds(cause: slow), isEmpty, reason: 'no plan to fall short of');
    expect(
      kinds(
        cause: slow,
        plan: 100,
        settings: const AppSettings(
          backgroundMonitoringEnabled: true,
          scheduledSpeedTestEnabled: true,
        ),
      ),
      isEmpty,
    );
  });

  test('something already declined is listed, but not decided', () {
    final watch =
        const OneTapPlanner()
            .plan(
              diagnosis: _diagnosis(RootCauseCategory.healthy),
              dns: _dns(system: 14),
              dnsActive: false,
              settings: const AppSettings(watchOfferDismissed: true),
            )
            .single;
    expect(watch.kind, ImprovementKind.backgroundWatch);
    expect(watch.preselected, isFalse);
  });

  test('without internet there is nothing to improve on the phone', () {
    expect(
      kinds(
        cause: RootCauseCategory.noInternet,
        dns: _dns(system: 300),
        settings: const AppSettings(),
      ),
      isEmpty,
    );
  });
}
