import 'package:torcav/core/utils/local_number.dart';
import 'package:injectable/injectable.dart';

import '../entities/diagnosis_record.dart';
import '../entities/diagnosis_report_labels.dart';
import '../entities/root_cause_category.dart';

/// Composes the plain-text diagnosis a user can paste into a support chat or
/// an e-mail to their ISP.
///
/// Text rather than PDF, for the same reason [IspEvidenceComposer] chose it:
/// every support channel accepts it, and the user can read exactly what leaves
/// the device before sharing it. Nothing beyond the measurements and the
/// network's own name is included.
@lazySingleton
class DiagnosisReportComposer {
  const DiagnosisReportComposer();

  String compose({
    required DiagnosisRecord record,
    required DiagnosisReportLabels labels,
  }) {
    final buffer = StringBuffer()..writeln(labels.title);
    buffer.writeln('${labels.generatedAtLabel}: ${_stamp(record.recordedAt)}');
    if (record.ssid != null && record.ssid!.isNotEmpty) {
      buffer.writeln('${labels.networkLabel}: ${record.ssid}');
    }
    buffer.writeln();

    buffer.writeln(
      '${labels.primaryCauseLabel}: '
      '${labels.causeTitles[record.primaryCause] ?? record.primaryCause.storageKey}',
    );

    final measurements = _measurements(record, labels);
    if (measurements.isNotEmpty) {
      buffer.writeln();
      buffer.writeln('${labels.measurementsHeader}:');
      for (final line in measurements) {
        buffer.writeln('- $line');
      }
    }

    // Only findings that actually breached something — a 0-severity row is
    // the absence of a problem and would read as one in a support message.
    final findings =
        record.evidence.where((e) => e.severity > 0).toList()
          ..sort((a, b) => b.severity.compareTo(a.severity));
    if (findings.isNotEmpty) {
      buffer.writeln();
      buffer.writeln('${labels.findingsHeader}:');
      for (final evidence in findings) {
        final name =
            labels.causeTitles[evidence.category] ??
            evidence.category.storageKey;
        buffer.writeln('- $name (${(evidence.severity * 100).round()}%)');
      }
    }

    final actions = _actions(record, labels);
    if (actions.isNotEmpty) {
      buffer.writeln();
      buffer.writeln('${labels.actionsHeader}:');
      for (final action in actions) {
        buffer.writeln('- $action');
      }
    }

    buffer.writeln();
    buffer.writeln(labels.disclaimer);
    return buffer.toString();
  }

  List<String> _measurements(
    DiagnosisRecord record,
    DiagnosisReportLabels labels,
  ) {
    final out = <String>[];
    if (record.downloadMbps != null) {
      out.add('${labels.downloadLabel}: ${_mbps(record.downloadMbps!)} Mbps');
    }
    // A zero upload leg means the measurement was never run (background
    // probes skip it), not that the uplink is dead.
    if (record.uploadMbps != null && record.uploadMbps! > 0) {
      out.add('${labels.uploadLabel}: ${_mbps(record.uploadMbps!)} Mbps');
    }
    if (record.latencyMs != null) {
      out.add('${labels.latencyLabel}: ${record.latencyMs!.round()} ms');
    }
    if (record.loadedLatencyMs != null && record.loadedLatencyMs! > 0) {
      final induced = record.inducedLatencyMs;
      final suffix = induced == null ? '' : ' (+${induced.round()} ms)';
      out.add(
        '${labels.loadedLatencyLabel}: '
        '${record.loadedLatencyMs!.round()} ms$suffix',
      );
    }
    if (record.rssi != null) {
      out.add('${labels.signalLabel}: ${record.rssi} dBm');
    }
    if (record.channel != null) {
      final neighbours =
          record.neighbourCount == null ? '' : ' (${record.neighbourCount})';
      out.add('${labels.channelLabel}: ${record.channel}$neighbours');
    }
    if (record.dnsName != null && record.dnsLatencyMs != null) {
      out.add(
        '${labels.dnsLabel}: ${record.dnsName} — ${record.dnsLatencyMs} ms',
      );
    }
    return out;
  }

  /// Steps for the primary cause only. Listing every category's advice would
  /// bury the one thing the reader should do first.
  List<String> _actions(DiagnosisRecord record, DiagnosisReportLabels labels) {
    if (record.primaryCause == RootCauseCategory.healthy) return const [];
    for (final evidence in record.evidence) {
      if (evidence.category != record.primaryCause) continue;
      return evidence.actions
          .map((a) => labels.actionLabels[a.labelKey])
          .whereType<String>()
          .toList();
    }
    return const [];
  }

  String _mbps(double value) => value.fixed(value >= 100 ? 0 : 1);

  String _stamp(DateTime t) {
    String two(int v) => v.toString().padLeft(2, '0');
    return '${t.year}-${two(t.month)}-${two(t.day)} '
        '${two(t.hour)}:${two(t.minute)}';
  }
}
