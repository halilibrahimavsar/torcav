import 'package:flutter/material.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/semantic_colors.dart';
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
