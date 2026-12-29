import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/features/cellular/domain/entities/cellular_status.dart';
import 'package:torcav/features/dashboard/domain/entities/status_summary.dart';
import 'package:torcav/features/dashboard/domain/services/path_verdict.dart';
import 'package:torcav/features/diagnostics/domain/entities/root_cause_category.dart';

StatusSummary _summary({
  bool connected = true,
  RootCauseCategory cause = RootCauseCategory.healthy,
  StatusLevel signal = StatusLevel.good,
  StatusLevel speed = StatusLevel.good,
  CellularStatus? mobile,
}) => StatusSummary(
  isConnected: connected,
  overall: StatusLevel.good,
  cause: cause,
  signal: SignalReading(level: signal),
  speed: SpeedReading(level: speed),
  security: const SecurityReading(level: StatusLevel.good),
  mobile: mobile,
);

void main() {
  PathVerdict of(StatusSummary s) => PathVerdict.of(s);

  test('both halves fine when nothing is wrong and both were measured', () {
    expect(
      of(_summary()),
      const PathVerdict(radio: LegCondition.ok, line: LegCondition.ok),
    );
  });

  test('a line nobody measured is unknown, never fine', () {
    expect(of(_summary(speed: StatusLevel.unknown)).line, LegCondition.unknown);
  });

  test('a slow provider leaves the Wi-Fi half alone', () {
    expect(
      of(
        _summary(
          cause: RootCauseCategory.ispSlow,
          speed: StatusLevel.attention,
        ),
      ),
      const PathVerdict(radio: LegCondition.ok, line: LegCondition.slow),
    );
  });

  test('behind weak Wi-Fi a slow result does not accuse the line', () {
    for (final cause in [
      RootCauseCategory.weakSignal,
      RootCauseCategory.wifiLinkLimited,
      RootCauseCategory.crowdedChannel,
    ]) {
      expect(
        of(_summary(cause: cause, speed: StatusLevel.problem)),
        const PathVerdict(radio: LegCondition.slow, line: LegCondition.hidden),
        reason: '$cause',
      );
    }
  });

  test('no internet cuts the line half only', () {
    expect(
      of(_summary(cause: RootCauseCategory.noInternet)),
      const PathVerdict(radio: LegCondition.ok, line: LegCondition.off),
    );
  });

  test('off every network the radio half is the one that is off', () {
    expect(
      of(_summary(connected: false)),
      const PathVerdict(radio: LegCondition.off, line: LegCondition.unknown),
    );
  });
}
