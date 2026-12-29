import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/features/performance/domain/entities/measured_on.dart';
import 'package:torcav/core/settings/app_settings.dart';
import 'package:torcav/features/dashboard/domain/entities/status_summary.dart';
import 'package:torcav/features/dashboard/domain/services/status_summary_builder.dart';
import 'package:torcav/features/dashboard/presentation/widgets/status_offer_card.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_result.dart';

SpeedTestResult _speed(double mbps) => SpeedTestResult(
  recordedAt: DateTime(2026, 11, 23, 10),
  latencyMs: 20,
  jitterMs: 2,
  downloadMbps: mbps,
  uploadMbps: 10,
  measuredOn: const MeasuredOn(link: MeasuredLink.wifi),
);

void main() {
  const builder = StatusSummaryBuilder();

  StatusSummary below() => builder.build(
    isConnected: true,
    lastSpeedTest: _speed(60),
    planMbps: 100,
  );

  StatusSummary delivering() => builder.build(
    isConnected: true,
    lastSpeedTest: _speed(95),
    planMbps: 100,
  );

  test('a line below the plan is offered evidence collection first', () {
    expect(
      StatusOfferCard.pick(below(), const AppSettings()),
      StatusOffer.evidenceProbe,
    );
  });

  test('with no shortfall the closed-app watch is offered', () {
    expect(
      StatusOfferCard.pick(delivering(), const AppSettings()),
      StatusOffer.backgroundWatch,
    );
  });

  test('"Not now" is final for each offer', () {
    expect(
      StatusOfferCard.pick(
        below(),
        const AppSettings(probeOfferDismissed: true),
      ),
      StatusOffer.backgroundWatch,
    );
    expect(
      StatusOfferCard.pick(
        below(),
        const AppSettings(probeOfferDismissed: true, watchOfferDismissed: true),
      ),
      isNull,
    );
  });

  test('nothing is offered once both are on', () {
    expect(
      StatusOfferCard.pick(
        below(),
        const AppSettings(
          scheduledSpeedTestEnabled: true,
          backgroundMonitoringEnabled: true,
        ),
      ),
      isNull,
    );
  });

  test('offline, nothing is offered', () {
    expect(
      StatusOfferCard.pick(
        builder.build(isConnected: false),
        const AppSettings(),
      ),
      isNull,
    );
  });
}
