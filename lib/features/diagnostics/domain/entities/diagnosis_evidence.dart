import 'package:equatable/equatable.dart';

import 'diagnostic_action.dart';
import 'root_cause_category.dart';

/// One per-category numeric finding.
///
/// [severity] is a normalised 0..1 value used to rank evidence; the highest
/// severity defines [DiagnosisResult.primaryCause].
class DiagnosisEvidence extends Equatable {
  final RootCauseCategory category;
  final double severity;

  /// Fallback label for display if [metricKey] is null.
  final String metricLabel;

  /// Fallback label for display if [thresholdKey] is null.
  final String thresholdLabel;

  final String? metricKey;
  final Map<String, dynamic>? metricParams;
  final String? thresholdKey;
  final Map<String, dynamic>? thresholdParams;

  final List<DiagnosticAction> actions;

  const DiagnosisEvidence({
    required this.category,
    required this.severity,
    this.metricLabel = '',
    this.thresholdLabel = '',
    this.metricKey,
    this.metricParams,
    this.thresholdKey,
    this.thresholdParams,
    this.actions = const [],
  });

  factory DiagnosisEvidence.fromJson(
    Map<String, dynamic> json,
  ) => DiagnosisEvidence(
    category: rootCauseFromStorageKey(json['category'] as String?),
    severity: (json['severity'] as num?)?.toDouble() ?? 0,
    metricLabel: json['metricLabel'] as String? ?? '',
    thresholdLabel: json['thresholdLabel'] as String? ?? '',
    metricKey: json['metricKey'] as String?,
    metricParams: (json['metricParams'] as Map?)?.cast<String, dynamic>(),
    thresholdKey: json['thresholdKey'] as String?,
    thresholdParams: (json['thresholdParams'] as Map?)?.cast<String, dynamic>(),
    actions:
        (json['actions'] as List<dynamic>? ?? const [])
            .map(
              (e) =>
                  DiagnosticAction.fromJson((e as Map).cast<String, dynamic>()),
            )
            .toList(),
  );

  Map<String, dynamic> toJson() => {
    'category': category.storageKey,
    'severity': severity,
    if (metricLabel.isNotEmpty) 'metricLabel': metricLabel,
    if (thresholdLabel.isNotEmpty) 'thresholdLabel': thresholdLabel,
    if (metricKey != null) 'metricKey': metricKey,
    if (metricParams != null) 'metricParams': metricParams,
    if (thresholdKey != null) 'thresholdKey': thresholdKey,
    if (thresholdParams != null) 'thresholdParams': thresholdParams,
    if (actions.isNotEmpty) 'actions': actions.map((a) => a.toJson()).toList(),
  };

  @override
  List<Object?> get props => [
    category,
    severity,
    metricLabel,
    thresholdLabel,
    metricKey,
    metricParams,
    thresholdKey,
    thresholdParams,
    actions,
  ];
}
