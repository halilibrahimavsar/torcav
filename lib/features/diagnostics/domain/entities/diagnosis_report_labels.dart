import 'package:equatable/equatable.dart';

import 'root_cause_category.dart';

/// Localized strings for the shareable diagnosis text, passed in from the
/// presentation layer so the composer stays l10n-free — the same pattern as
/// [IspEvidenceLabels] in the performance feature.
class DiagnosisReportLabels extends Equatable {
  const DiagnosisReportLabels({
    required this.title,
    required this.generatedAtLabel,
    required this.networkLabel,
    required this.primaryCauseLabel,
    required this.measurementsHeader,
    required this.findingsHeader,
    required this.actionsHeader,
    required this.downloadLabel,
    required this.uploadLabel,
    required this.latencyLabel,
    required this.loadedLatencyLabel,
    required this.signalLabel,
    required this.channelLabel,
    required this.dnsLabel,
    required this.disclaimer,
    required this.causeTitles,
    required this.actionLabels,
  });

  final String title;
  final String generatedAtLabel;
  final String networkLabel;
  final String primaryCauseLabel;
  final String measurementsHeader;
  final String findingsHeader;
  final String actionsHeader;

  final String downloadLabel;
  final String uploadLabel;
  final String latencyLabel;
  final String loadedLatencyLabel;
  final String signalLabel;
  final String channelLabel;
  final String dnsLabel;

  final String disclaimer;

  /// Localized name for every cause the record mentions.
  final Map<RootCauseCategory, String> causeTitles;

  /// Localized text keyed by [DiagnosticAction.labelKey].
  final Map<String, String> actionLabels;

  @override
  List<Object?> get props => [
    title,
    generatedAtLabel,
    networkLabel,
    primaryCauseLabel,
    measurementsHeader,
    findingsHeader,
    actionsHeader,
    downloadLabel,
    uploadLabel,
    latencyLabel,
    loadedLatencyLabel,
    signalLabel,
    channelLabel,
    dnsLabel,
    disclaimer,
    causeTitles,
    actionLabels,
  ];
}
