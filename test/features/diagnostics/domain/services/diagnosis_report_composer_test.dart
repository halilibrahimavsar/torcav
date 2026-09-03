import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_evidence.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_record.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_report_labels.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnostic_action.dart';
import 'package:torcav/features/diagnostics/domain/entities/root_cause_category.dart';
import 'package:torcav/features/diagnostics/domain/services/diagnosis_report_composer.dart';

const _labels = DiagnosisReportLabels(
  title: 'TORCAV — DIAGNOSIS REPORT',
  generatedAtLabel: 'Generated',
  networkLabel: 'Network',
  primaryCauseLabel: 'Primary cause',
  measurementsHeader: 'Measurements',
  findingsHeader: 'EVIDENCE',
  actionsHeader: 'Suggested steps',
  downloadLabel: 'DOWNLOAD',
  uploadLabel: 'UPLOAD',
  latencyLabel: 'LATENCY',
  loadedLatencyLabel: 'LOADED LATENCY',
  signalLabel: 'SIGNAL',
  channelLabel: 'CHANNEL',
  dnsLabel: 'DNS',
  disclaimer: 'Note: measured on-device.',
  causeTitles: {
    RootCauseCategory.crowdedChannel: 'CROWDED CHANNEL',
    RootCauseCategory.slowDns: 'SLOW DNS',
    RootCauseCategory.healthy: 'NETWORK HEALTHY',
  },
  actionLabels: {
    'speedDoctorActionChangeChannel': 'Change the channel',
    'speedDoctorActionMoveTo5Ghz': 'Move to 5 GHz',
    'speedDoctorActionChangeDns': 'Change DNS',
  },
);

DiagnosisRecord _record({
  RootCauseCategory cause = RootCauseCategory.crowdedChannel,
  List<DiagnosisEvidence> evidence = const [],
  String? ssid = 'Lab AP',
  double? downloadMbps = 42.8,
  double? uploadMbps = 12.4,
  double? latencyMs = 18,
  double? loadedLatencyMs = 95,
  int? rssi = -58,
  int? channel = 11,
  int? neighbourCount = 7,
  String? dnsName = 'Cloudflare',
  int? dnsLatencyMs = 14,
}) => DiagnosisRecord(
  recordedAt: DateTime(2026, 9, 4, 14, 32),
  primaryCause: cause,
  primarySeverity: 0.72,
  evidence: evidence,
  ssid: ssid,
  rssi: rssi,
  channel: channel,
  neighbourCount: neighbourCount,
  downloadMbps: downloadMbps,
  uploadMbps: uploadMbps,
  latencyMs: latencyMs,
  loadedLatencyMs: loadedLatencyMs,
  dnsName: dnsName,
  dnsLatencyMs: dnsLatencyMs,
);

const _channelEvidence = DiagnosisEvidence(
  category: RootCauseCategory.crowdedChannel,
  severity: 0.72,
  actions: [
    DiagnosticAction(labelKey: 'speedDoctorActionChangeChannel'),
    DiagnosticAction(labelKey: 'speedDoctorActionMoveTo5Ghz'),
  ],
);

const _dnsEvidence = DiagnosisEvidence(
  category: RootCauseCategory.slowDns,
  severity: 0.31,
  actions: [DiagnosticAction(labelKey: 'speedDoctorActionChangeDns')],
);

void main() {
  const composer = DiagnosisReportComposer();

  String compose(DiagnosisRecord record) =>
      composer.compose(record: record, labels: _labels);

  test('leads with the verdict and the network it was measured on', () {
    final text = compose(_record(evidence: const [_channelEvidence]));

    expect(text, startsWith('TORCAV — DIAGNOSIS REPORT\n'));
    expect(text, contains('Generated: 2026-09-04 14:32'));
    expect(text, contains('Network: Lab AP'));
    expect(text, contains('Primary cause: CROWDED CHANNEL'));
  });

  test('lists every captured measurement', () {
    final text = compose(_record());

    expect(text, contains('- DOWNLOAD: 42.8 Mbps'));
    expect(text, contains('- UPLOAD: 12.4 Mbps'));
    expect(text, contains('- LATENCY: 18 ms'));
    expect(text, contains('- SIGNAL: -58 dBm'));
    expect(text, contains('- CHANNEL: 11 (7)'));
    expect(text, contains('- DNS: Cloudflare — 14 ms'));
  });

  test('states loaded latency with the induced delta beside it', () {
    // The bufferbloat number is the whole point of the reading; 95 ms alone
    // does not say how much of it the load added.
    final text = compose(_record());

    expect(text, contains('- LOADED LATENCY: 95 ms (+77 ms)'));
  });

  test('omits measurements the run never captured', () {
    final text = compose(
      _record(
        ssid: null,
        downloadMbps: null,
        uploadMbps: null,
        dnsName: null,
        dnsLatencyMs: null,
      ),
    );

    expect(text, isNot(contains('Network:')));
    expect(text, isNot(contains('DOWNLOAD')));
    expect(text, isNot(contains('DNS')));
    expect(text, contains('- SIGNAL: -58 dBm'));
  });

  test('an upload leg of zero is left out, not reported as broken', () {
    final text = compose(_record(uploadMbps: 0));

    expect(text, isNot(contains('UPLOAD')));
    expect(text, contains('DOWNLOAD'));
  });

  test('findings are ranked by severity and shown as percentages', () {
    final text = compose(
      _record(evidence: const [_dnsEvidence, _channelEvidence]),
    );

    final channelAt = text.indexOf('- CROWDED CHANNEL (72%)');
    final dnsAt = text.indexOf('- SLOW DNS (31%)');
    expect(channelAt, greaterThan(-1));
    expect(dnsAt, greaterThan(-1));
    expect(channelAt, lessThan(dnsAt));
  });

  test('a zero-severity finding is not listed as a problem', () {
    final text = compose(
      _record(
        evidence: const [
          _channelEvidence,
          DiagnosisEvidence(category: RootCauseCategory.slowDns, severity: 0),
        ],
      ),
    );

    expect(text, isNot(contains('SLOW DNS')));
  });

  test('suggests steps for the primary cause only', () {
    final text = compose(
      _record(evidence: const [_channelEvidence, _dnsEvidence]),
    );

    expect(text, contains('- Change the channel'));
    expect(text, contains('- Move to 5 GHz'));
    expect(
      text,
      isNot(contains('- Change DNS')),
      reason: 'secondary advice would bury the one step to take first',
    );
  });

  test('a healthy verdict suggests no steps', () {
    final text = compose(
      _record(cause: RootCauseCategory.healthy),
    );

    expect(text, contains('Primary cause: NETWORK HEALTHY'));
    expect(text, isNot(contains('Suggested steps')));
  });

  test('closes with the disclaimer', () {
    expect(
      compose(_record()).trimRight(),
      endsWith('Note: measured on-device.'),
    );
  });
}
