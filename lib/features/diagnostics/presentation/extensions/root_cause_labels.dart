import 'package:flutter/material.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/semantic_colors.dart';
import '../../domain/entities/diagnosis_evidence.dart';
import '../../domain/entities/root_cause_category.dart';

/// How a [RootCauseCategory] is named and drawn, in one place.
///
/// The same five-way mapping was written out in the hero card and the primary
/// cause card; a third copy would have made it three screens that could drift
/// apart on a rename.
extension RootCauseLabels on RootCauseCategory {
  String title(AppLocalizations l10n) => switch (this) {
    RootCauseCategory.weakSignal => l10n.primaryCauseWeakSignalTitle,
    RootCauseCategory.crowdedChannel => l10n.primaryCauseCrowdedChannelTitle,
    RootCauseCategory.bufferbloat => l10n.primaryCauseBufferbloatTitle,
    RootCauseCategory.ispSlow => l10n.primaryCauseIspSlowTitle,
    RootCauseCategory.slowDns => l10n.primaryCauseSlowDnsTitle,
    RootCauseCategory.healthy => l10n.primaryCauseHealthyTitle,
  };

  String description(AppLocalizations l10n) => switch (this) {
    RootCauseCategory.weakSignal => l10n.primaryCauseWeakSignalDesc,
    RootCauseCategory.crowdedChannel => l10n.primaryCauseCrowdedChannelDesc,
    RootCauseCategory.bufferbloat => l10n.primaryCauseBufferbloatDesc,
    RootCauseCategory.ispSlow => l10n.primaryCauseIspSlowDesc,
    RootCauseCategory.slowDns => l10n.primaryCauseSlowDnsDesc,
    RootCauseCategory.healthy => l10n.primaryCauseHealthyDesc,
  };

  IconData get icon => switch (this) {
    RootCauseCategory.weakSignal => Icons.signal_wifi_bad_rounded,
    RootCauseCategory.crowdedChannel => Icons.graphic_eq_rounded,
    RootCauseCategory.bufferbloat => Icons.network_check_rounded,
    RootCauseCategory.ispSlow => Icons.cloud_off_rounded,
    RootCauseCategory.slowDns => Icons.dns_rounded,
    RootCauseCategory.healthy => Icons.check_circle_rounded,
  };

  /// Accent for the cause, from the active theme's categorical palette.
  ///
  /// These were fixed Material accents — all of them bright, so all of them
  /// unreadable on the light theme's grounds. The five causes are categories,
  /// not ranks: a crowded channel is not "worse" than slow DNS, the diagnosis
  /// already says which one leads.
  Color accent(SemanticColors semantic) => switch (this) {
    RootCauseCategory.weakSignal => semantic.category(3),
    RootCauseCategory.crowdedChannel => semantic.category(2),
    RootCauseCategory.bufferbloat => semantic.category(4),
    RootCauseCategory.ispSlow => semantic.category(5),
    RootCauseCategory.slowDns => semantic.category(0),
    RootCauseCategory.healthy => semantic.good,
  };
}

/// Plain-language copy the Status screen and the fix guide use for a cause.
///
/// Separate from [RootCauseLabels] on purpose: those titles are the Speed
/// Doctor's technical names ("Bufferbloat"), these are what a person who has
/// never heard the word reads first.
extension RootCauseStatusCopy on RootCauseCategory {
  /// Hero headline: what is wrong, as the user would say it.
  String statusTitle(AppLocalizations l10n) => switch (this) {
    RootCauseCategory.weakSignal => l10n.statusTitleWeakSignal,
    RootCauseCategory.crowdedChannel => l10n.statusTitleCrowdedChannel,
    RootCauseCategory.bufferbloat => l10n.statusTitleBufferbloat,
    RootCauseCategory.ispSlow => l10n.statusTitleIspSlow,
    RootCauseCategory.slowDns => l10n.statusTitleSlowDns,
    RootCauseCategory.healthy => l10n.statusTitleHealthy,
  };

  /// One sentence of why, under the headline.
  String statusCause(AppLocalizations l10n) => switch (this) {
    RootCauseCategory.weakSignal => l10n.statusCauseWeakSignal,
    RootCauseCategory.crowdedChannel => l10n.statusCauseCrowdedChannel,
    RootCauseCategory.bufferbloat => l10n.statusCauseBufferbloat,
    RootCauseCategory.ispSlow => l10n.statusCauseIspSlow,
    RootCauseCategory.slowDns => l10n.statusCauseSlowDns,
    RootCauseCategory.healthy => l10n.statusCauseHealthy,
  };

  /// The fix guide's title: the action, not the symptom.
  String guideTitle(AppLocalizations l10n) => switch (this) {
    RootCauseCategory.weakSignal => l10n.fixGuideTitleWeakSignal,
    RootCauseCategory.crowdedChannel => l10n.fixGuideTitleCrowdedChannel,
    RootCauseCategory.bufferbloat => l10n.fixGuideTitleBufferbloat,
    RootCauseCategory.ispSlow => l10n.fixGuideTitleIspSlow,
    RootCauseCategory.slowDns => l10n.fixGuideTitleSlowDns,
    RootCauseCategory.healthy => l10n.statusTitleHealthy,
  };
}

/// The measured value behind a finding, localized.
extension DiagnosisEvidenceText on DiagnosisEvidence {
  String metricText(AppLocalizations l10n) {
    final key = metricKey;
    if (key == null) return metricLabel;
    final params = metricParams;
    return switch (key) {
      'sdMetricRssi' => l10n.sdMetricRssi(params?['rssi'] ?? 0),
      'sdMetricChannel' => l10n.sdMetricChannel(
        params?['channel'] ?? 0,
        params?['score'] ?? '',
      ),
      'sdMetricBufferbloat' => l10n.sdMetricBufferbloat(
        params?['induced'] ?? '',
        params?['latency'] ?? '',
        params?['loaded'] ?? '',
      ),
      'sdMetricIsp' => l10n.sdMetricIsp(
        params?['download'] ?? '',
        params?['phy'] ?? '',
      ),
      'sdMetricIspNoPhy' => l10n.sdMetricIspNoPhy(params?['download'] ?? ''),
      'sdMetricDns' => l10n.sdMetricDns(
        params?['name'] ?? '',
        params?['latency'] ?? 0,
      ),
      _ => metricLabel,
    };
  }
}
