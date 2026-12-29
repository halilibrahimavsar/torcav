import 'package:equatable/equatable.dart';

/// Localized strings for the ISP evidence text, passed in from the
/// presentation layer so the composer stays l10n-free (same pattern as
/// [ReportLabels] in the reports feature).
class IspEvidenceLabels extends Equatable {
  final String title;
  final String generatedAtLabel;
  final String planLabel;
  final String averageLabel;
  final String bestLabel;

  /// Fully formatted "X% of plan" text — the caller formats the percentage
  /// so this entity stays free of template tokens.
  final String percentOfPlan;
  final String samplesHeader;
  final String disclaimer;

  /// "Lowest / median / highest" line label; omitted when null.
  final String? spreadLabel;

  /// Labels for the evening-peak vs rest-of-day split; the split is shown
  /// only when both are set and both windows have samples. Providers answer
  /// "it is only slow in the evening" differently from "it is always slow".
  final String? eveningLabel;
  final String? daytimeLabel;

  /// "{n} tests" formatter for the split lines.
  final String Function(int count)? testsCount;

  /// Which server measured, and that it is not an official measurement.
  final String? serverLine;

  /// What to do with the report, in order; omitted when empty.
  /// "Measured on: {networks} (Wi-Fi). Mobile data results are not
  /// included." — where the samples come from.
  final String Function(String networks)? measuredOnLine;

  /// Wi-Fi link during the tests: median signal (dBm) and link rate (Mbps),
  /// so the radio cannot be blamed for a slow line.
  final String Function(int dbm, int linkMbps)? wifiLinkLine;

  final String? nextStepsHeader;
  final List<String> nextSteps;

  const IspEvidenceLabels({
    required this.title,
    required this.generatedAtLabel,
    required this.planLabel,
    required this.averageLabel,
    required this.bestLabel,
    required this.percentOfPlan,
    required this.samplesHeader,
    required this.disclaimer,
    this.spreadLabel,
    this.eveningLabel,
    this.daytimeLabel,
    this.testsCount,
    this.serverLine,
    this.measuredOnLine,
    this.wifiLinkLine,
    this.nextStepsHeader,
    this.nextSteps = const [],
  });

  @override
  List<Object?> get props => [
    title,
    generatedAtLabel,
    planLabel,
    averageLabel,
    bestLabel,
    percentOfPlan,
    samplesHeader,
    disclaimer,
    spreadLabel,
    eveningLabel,
    daytimeLabel,
    serverLine,
    nextStepsHeader,
    nextSteps,
  ];
}
