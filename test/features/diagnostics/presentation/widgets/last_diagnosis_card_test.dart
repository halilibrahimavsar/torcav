import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_record.dart';
import 'package:torcav/features/diagnostics/domain/entities/root_cause_category.dart';
import 'package:torcav/features/diagnostics/presentation/widgets/last_diagnosis_card.dart';

import '../../../../helpers/widget_pump.dart';

DiagnosisRecord _record({
  DateTime? at,
  RootCauseCategory cause = RootCauseCategory.crowdedChannel,
  double? downloadMbps = 42.8,
  double? uploadMbps = 12.4,
  int? rssi = -58,
  int? channel = 11,
  int? neighbourCount = 7,
  String? dnsName = 'Cloudflare',
  int? dnsLatencyMs = 14,
}) => DiagnosisRecord(
  recordedAt: at ?? DateTime.now().subtract(const Duration(hours: 2)),
  primaryCause: cause,
  primarySeverity: 0.72,
  evidence: const [],
  rssi: rssi,
  channel: channel,
  neighbourCount: neighbourCount,
  downloadMbps: downloadMbps,
  uploadMbps: uploadMbps,
  dnsName: dnsName,
  dnsLatencyMs: dnsLatencyMs,
);

void main() {
  testWidgets('names the stored verdict', (tester) async {
    await pumpAppWidget(tester, LastDiagnosisCard(record: _record()));

    expect(find.text('LAST DIAGNOSIS'), findsOneWidget);
    expect(find.text('CROWDED CHANNEL'), findsOneWidget);
  });

  testWidgets('restates the measurements the run captured', (tester) async {
    await pumpAppWidget(tester, LastDiagnosisCard(record: _record()));

    expect(find.text('↓ 42.8 Mbps'), findsOneWidget);
    expect(find.text('↑ 12.4 Mbps'), findsOneWidget);
    expect(find.text('-58 dBm'), findsOneWidget);
    expect(find.text('CH11 · 7 neighbours'), findsOneWidget);
    expect(find.text('Cloudflare · 14 ms'), findsOneWidget);
  });

  testWidgets('omits metrics the run never captured', (tester) async {
    await pumpAppWidget(
      tester,
      LastDiagnosisCard(
        record: _record(
          downloadMbps: null,
          uploadMbps: null,
          dnsName: null,
          dnsLatencyMs: null,
        ),
      ),
    );

    expect(find.textContaining('Mbps'), findsNothing);
    expect(find.textContaining('ms'), findsNothing);
    expect(find.text('-58 dBm'), findsOneWidget);
  });

  testWidgets('an upload leg of zero is not shown as a measurement', (
    tester,
  ) async {
    // Background probes record no upload; a "↑ 0.0 Mbps" chip would read as a
    // broken uplink rather than a leg that was never run.
    await pumpAppWidget(
      tester,
      LastDiagnosisCard(record: _record(uploadMbps: 0)),
    );

    expect(find.textContaining('↑'), findsNothing);
    expect(find.text('↓ 42.8 Mbps'), findsOneWidget);
  });

  group('age', () {
    testWidgets('minutes for a run inside the hour', (tester) async {
      await pumpAppWidget(
        tester,
        LastDiagnosisCard(
          record: _record(
            at: DateTime.now().subtract(const Duration(minutes: 12)),
          ),
        ),
      );

      expect(find.text('12 min ago'), findsOneWidget);
    });

    testWidgets('hours for a run earlier today', (tester) async {
      await pumpAppWidget(
        tester,
        LastDiagnosisCard(
          record: _record(
            at: DateTime.now().subtract(const Duration(hours: 5)),
          ),
        ),
      );

      expect(find.text('5 h ago'), findsOneWidget);
    });

    testWidgets('days once it is older than that', (tester) async {
      await pumpAppWidget(
        tester,
        LastDiagnosisCard(
          record: _record(at: DateTime.now().subtract(const Duration(days: 3))),
        ),
      );

      expect(find.text('3 d ago'), findsOneWidget);
    });
  });
}
