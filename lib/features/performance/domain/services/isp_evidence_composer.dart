import 'package:torcav/core/utils/local_number.dart';
import 'package:injectable/injectable.dart';

import '../entities/isp_evidence_labels.dart';
import '../entities/plan_comparison.dart';
import '../entities/speed_test_result.dart';

/// Composes the plain-text "ödediğin vs aldığın" evidence the user can
/// paste into an e-mail or support chat with their ISP.
///
/// Text (not PDF) on purpose: every support channel accepts it, and the
/// user can read exactly what leaves the device before sharing it. No
/// identifiers beyond the measurements are included.
@lazySingleton
class IspEvidenceComposer {
  const IspEvidenceComposer();

  String compose({
    required PlanComparison comparison,
    required List<SpeedTestResult> samples,
    required IspEvidenceLabels labels,
    DateTime? now,
  }) {
    final buffer = StringBuffer();
    final generatedAt = now ?? DateTime.now();

    buffer.writeln(labels.title);
    buffer.writeln('${labels.generatedAtLabel}: ${_stamp(generatedAt)}');
    buffer.writeln();
    buffer.writeln(
      '${labels.planLabel}: '
      '${_mbps(comparison.planMbps)} Mbps',
    );
    buffer.writeln(
      '${labels.averageLabel}: '
      '${_mbps(comparison.avgDownloadMbps)} Mbps '
      '(${labels.percentOfPlan})',
    );
    buffer.writeln(
      '${labels.bestLabel}: ${_mbps(comparison.bestDownloadMbps)} Mbps',
    );
    final downloads = [for (final s in samples) s.downloadMbps]..sort();
    if (labels.spreadLabel != null && downloads.length >= 3) {
      buffer.writeln(
        '${labels.spreadLabel}: '
        '${_mbps(downloads.first)} / ${_mbps(_median(downloads))} / '
        '${_mbps(downloads.last)} Mbps',
      );
    }
    _writePeakSplit(buffer, samples, labels);
    if (labels.serverLine != null) buffer.writeln(labels.serverLine);
    _writeWhere(buffer, samples, labels);
    buffer.writeln();
    buffer.writeln('${labels.samplesHeader}:');
    for (final sample in samples) {
      // Background probes have no upload leg (uploadMbps == 0); listing a
      // zero would misread as "upload broken", so it's skipped.
      final upload =
          sample.uploadMbps > 0 ? '↑ ${_mbps(sample.uploadMbps)} Mbps / ' : '';
      final rssi = sample.measuredOn.rssi;
      buffer.writeln(
        '- ${_stamp(sample.recordedAt)} — '
        '↓ ${_mbps(sample.downloadMbps)} Mbps / '
        '$upload'
        '${sample.latencyMs.round()} ms'
        '${rssi == null ? '' : ' · $rssi dBm'}',
      );
    }
    if (labels.nextStepsHeader != null && labels.nextSteps.isNotEmpty) {
      buffer.writeln();
      buffer.writeln('${labels.nextStepsHeader}:');
      for (var i = 0; i < labels.nextSteps.length; i++) {
        buffer.writeln('${i + 1}. ${labels.nextSteps[i]}');
      }
    }
    buffer.writeln();
    buffer.writeln(labels.disclaimer);
    return buffer.toString();
  }

  /// Evening peak (19:00–23:59, when shared lines are busiest) against the
  /// rest of the day.
  static bool isEveningPeak(DateTime t) => t.hour >= 19;

  void _writePeakSplit(
    StringBuffer buffer,
    List<SpeedTestResult> samples,
    IspEvidenceLabels labels,
  ) {
    final evening = labels.eveningLabel;
    final daytime = labels.daytimeLabel;
    final count = labels.testsCount;
    if (evening == null || daytime == null || count == null) return;
    final peak = [
      for (final s in samples)
        if (isEveningPeak(s.recordedAt)) s.downloadMbps,
    ];
    final rest = [
      for (final s in samples)
        if (!isEveningPeak(s.recordedAt)) s.downloadMbps,
    ];
    if (peak.isEmpty || rest.isEmpty) return;
    double avg(List<double> v) => v.reduce((a, b) => a + b) / v.length;
    buffer.writeln(
      '$evening: ${_mbps(avg(peak))} Mbps (${count(peak.length)}) · '
      '$daytime: ${_mbps(avg(rest))} Mbps (${count(rest.length)})',
    );
  }

  static double _median(List<double> sorted) {
    final mid = sorted.length ~/ 2;
    return sorted.length.isOdd
        ? sorted[mid]
        : (sorted[mid - 1] + sorted[mid]) / 2;
  }

  String _mbps(double value) => value.fixed(value >= 100 ? 0 : 1);

  /// Which network the samples were measured on, and how good the Wi-Fi
  /// link was while they ran. Every sample is a home-line result
  /// ([HomeLineSamples]); this says so, in the report itself.
  void _writeWhere(
    StringBuffer buffer,
    List<SpeedTestResult> samples,
    IspEvidenceLabels labels,
  ) {
    final onLine = labels.measuredOnLine;
    if (onLine != null) {
      final names = <String>{
        for (final s in samples)
          if (s.measuredOn.ssid case final ssid?) ssid,
      };
      if (names.isNotEmpty) buffer.writeln(onLine(names.join(', ')));
    }
    final linkLine = labels.wifiLinkLine;
    if (linkLine == null) return;
    final rssis = [
      for (final s in samples)
        if (s.measuredOn.rssi case final r?) r.toDouble(),
    ]..sort();
    final links = [
      for (final s in samples)
        if (s.measuredOn.linkSpeedMbps case final l?) l.toDouble(),
    ]..sort();
    if (rssis.isEmpty || links.isEmpty) return;
    // A link rate below what was downloaded over it is an idle reading, not
    // the link's capacity; quoting it would invite "your Wi-Fi was the limit".
    final downloads = [for (final s in samples) s.downloadMbps]..sort();
    if (_median(links) < _median(downloads)) return;
    buffer.writeln(linkLine(_median(rssis).round(), _median(links).round()));
  }

  String _stamp(DateTime t) {
    String two(int v) => v.toString().padLeft(2, '0');
    return '${t.year}-${two(t.month)}-${two(t.day)} '
        '${two(t.hour)}:${two(t.minute)}';
  }
}
