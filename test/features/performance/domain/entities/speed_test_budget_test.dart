import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_budget.dart';

void main() {
  test('a leg moves speed × time ÷ 8 megabytes', () {
    // 100 Mbit/s for 10 s = 1000 Mbit = 125 MB per leg.
    expect(
      SpeedTestBudget.megabytesAt(downloadMbps: 100, uploadMbps: 0),
      closeTo(125, 0.01),
    );
    expect(
      SpeedTestBudget.megabytesAt(downloadMbps: 0, uploadMbps: 100),
      closeTo(125, 0.01),
    );
  });

  test('both legs are counted', () {
    expect(
      SpeedTestBudget.megabytesAt(downloadMbps: 100, uploadMbps: 100),
      closeTo(250, 0.01),
    );
  });

  test('the cost scales with the link, which is the whole point', () {
    // The figure the UI used to hard-code was a single range; across the
    // spread of links the app runs on it is off by an order of magnitude.
    final slow = SpeedTestBudget.megabytesAt(downloadMbps: 25, uploadMbps: 5);
    final gigabit = SpeedTestBudget.megabytesAt(
      downloadMbps: 1000,
      uploadMbps: 500,
    );

    expect(slow, closeTo(37.5, 0.01));
    expect(gigabit, closeTo(1875, 0.01));
    expect(gigabit / slow, greaterThan(10));
  });

  test('a non-positive reading contributes nothing', () {
    expect(SpeedTestBudget.megabytesAt(downloadMbps: 0, uploadMbps: 0), 0);
    expect(
      SpeedTestBudget.megabytesAt(downloadMbps: -5, uploadMbps: 100),
      closeTo(125, 0.01),
    );
  });

  test('the quoted reference figure matches its stated link speed', () {
    expect(
      SpeedTestBudget.referenceMegabytes,
      SpeedTestBudget.megabytesAt(
        downloadMbps: SpeedTestBudget.referenceMbps,
        uploadMbps: SpeedTestBudget.referenceMbps,
      ),
    );
    expect(SpeedTestBudget.referenceMegabytes.round(), 250);
  });
}
