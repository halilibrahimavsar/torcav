import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/state_field_palette.dart';
import '../../../core/utils/local_number.dart';
import '../../diagnostics/domain/entities/root_cause_category.dart';
import '../../diagnostics/presentation/extensions/root_cause_labels.dart';
import '../domain/entities/status_summary.dart';
import '../domain/services/path_verdict.dart';

/// What the Status screen's one button does.
enum StatusAction { measure, fixCause, fixSecurity }

/// The Status screen's answer in words: the field's colour, one headline,
/// one sentence, one button. Everything a [StatusSummary] can say passes
/// through here, so no state can end up with a colour that contradicts its
/// sentence.
class StatusWording {
  const StatusWording({
    required this.tone,
    required this.title,
    required this.body,
    this.action,
    this.actionLabel,
  });

  factory StatusWording.of(AppLocalizations l10n, StatusSummary s) {
    if (s.onMobileData) return _mobile(l10n, s);
    if (!s.isConnected) {
      return StatusWording(
        tone: FieldTone.none,
        title: l10n.statusTitleDisconnected,
        body: l10n.statusBodyDisconnected,
      );
    }

    final concern = s.securityConcern;
    if (concern != null) {
      return StatusWording(
        tone: FieldTone.slow,
        title: concern.statusTitle(l10n),
        body: concern.statusCause(l10n),
        action: StatusAction.fixSecurity,
        actionLabel: l10n.statusWhatToDoCta,
      );
    }

    if (s.cause != RootCauseCategory.healthy) {
      final pct = s.speed.deliveredPct;
      return StatusWording(
        tone:
            s.cause == RootCauseCategory.noInternet
                ? FieldTone.off
                : FieldTone.slow,
        title: s.cause.statusTitle(l10n),
        body:
            s.cause == RootCauseCategory.ispSlow && pct != null
                ? l10n.statusCauseIspSlowPlan(pct)
                : s.cause.statusCause(l10n),
        action: StatusAction.fixCause,
        actionLabel: l10n.statusWhatToDoCta,
      );
    }

    if (s.notMeasured) {
      return StatusWording(
        tone: FieldTone.none,
        title: l10n.statusTitleNotMeasured,
        body:
            s.signal.level == StatusLevel.good
                ? l10n.statusCauseNotMeasuredStrong
                : l10n.statusCauseNotMeasured,
        action: StatusAction.measure,
        actionLabel: l10n.statusMeasureCta,
      );
    }

    // Slow, yet no rule could name why: say that, not "you're fine".
    if (s.speed.level == StatusLevel.attention ||
        s.speed.level == StatusLevel.problem) {
      return StatusWording(
        tone: FieldTone.slow,
        title: l10n.statusTitleSpeedLow,
        body: l10n.statusCauseSpeedLow,
        action: StatusAction.measure,
        actionLabel: l10n.fixTryAgain,
      );
    }

    return StatusWording(
      tone: FieldTone.good,
      title: l10n.statusTitleHealthy,
      body: _healthyBody(l10n, s),
      action: StatusAction.measure,
      actionLabel: l10n.fixTryAgain,
    );
  }

  static StatusWording _mobile(AppLocalizations l10n, StatusSummary s) {
    final mobile = s.mobile;
    final network = [
      if (mobile?.operatorName != null) mobile!.operatorName!,
      if (mobile?.generation != null) mobile!.generation!,
    ].join(' ');
    return StatusWording(
      tone: switch (PathVerdict.of(s)) {
        PathVerdict(line: LegCondition.unknown) => FieldTone.none,
        PathVerdict(line: LegCondition.slow) => FieldTone.slow,
        PathVerdict(radio: LegCondition.slow) => FieldTone.slow,
        _ => FieldTone.good,
      },
      title: l10n.statusTitleMobile,
      body: l10n.statusBodyMobile(
        network.isEmpty ? l10n.statusMobileNetworkFallback : network,
      ),
      action: StatusAction.measure,
      actionLabel: l10n.statusSpeedTestCta,
    );
  }

  static String _healthyBody(AppLocalizations l10n, StatusSummary s) {
    if (s.needsLook) return l10n.statusCauseHealthyWithNote;
    final pct = s.speed.deliveredPct;
    if (pct != null) {
      return pct >= 100
          ? l10n.statusCauseHealthyPlanFull
          : l10n.statusCauseHealthyPlan(pct);
    }
    final mbps = s.speed.downloadMbps;
    return mbps == null
        ? l10n.statusCauseHealthyNoSignal
        : l10n.statusCauseHealthyMeasured(mbpsText(mbps));
  }

  final FieldTone tone;
  final String title;
  final String body;

  /// Null when there is nothing to do from here (not on any network).
  final StatusAction? action;
  final String? actionLabel;

  static String mbpsText(double mbps) => mbps.fixed(mbps < 10 ? 1 : 0);

  /// The word on the "your Wi-Fi" half.
  static String radioWord(
    AppLocalizations l10n,
    StatusSummary s,
    PathVerdict path,
  ) => switch (path.radio) {
    LegCondition.off => l10n.legNotConnected,
    LegCondition.unknown || LegCondition.hidden => l10n.legNotChecked,
    LegCondition.ok =>
      s.signal.level == StatusLevel.good ? l10n.legSolid : l10n.signalFair,
    LegCondition.slow =>
      s.cause == RootCauseCategory.crowdedChannel
          ? l10n.legCrowded
          : s.cause == RootCauseCategory.wifiLinkLimited
          ? l10n.legSlow
          : l10n.signalWeak,
  };

  /// The word on the "provider's line" half.
  static String lineWord(AppLocalizations l10n, PathVerdict path) =>
      switch (path.line) {
        LegCondition.ok => l10n.legSolid,
        LegCondition.slow => l10n.legSlow,
        LegCondition.off => l10n.legCut,
        LegCondition.unknown => l10n.legNotChecked,
        LegCondition.hidden => l10n.legHidden,
      };
}

/// Headline words for a security finding that leads the Status screen.
extension SecurityConcernCopy on SecurityConcern {
  String statusTitle(AppLocalizations l10n) => switch (this) {
    SecurityConcern.openNetwork => l10n.statusTitleOpenNetwork,
    SecurityConcern.outdatedEncryption => l10n.statusTitleOutdatedSecurity,
    SecurityConcern.publicNetwork => l10n.statusTitlePublicNetwork,
    SecurityConcern.routerRisk => l10n.statusTitleRouterRisk,
  };

  String statusCause(AppLocalizations l10n) => switch (this) {
    SecurityConcern.openNetwork => l10n.statusCauseOpenNetwork,
    SecurityConcern.outdatedEncryption => l10n.statusCauseOutdatedSecurity,
    SecurityConcern.publicNetwork => l10n.statusCausePublicNetwork,
    SecurityConcern.routerRisk => l10n.statusCauseRouterRisk,
  };
}
