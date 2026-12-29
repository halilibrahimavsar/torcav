import '../../../../core/l10n/app_localizations.dart';
import '../../domain/entities/play_session.dart';

/// Texts the native side shows while the app is out of sight: the floating
/// window and the notification. Placeholders stay for Kotlin to fill.
Map<String, String> playNativeTexts(AppLocalizations l10n) => {
  'vpnName': 'Torcav',
  'channelName': l10n.playChannelName,
  'channelDesc': l10n.playChannelDesc,
  'offline': l10n.stabilizerHudOffline,
  'measuring': l10n.stabilizerHudMeasuring,
  'steady': l10n.playHudSteady,
  'sideWifi': l10n.playHudWifi,
  'sideLine': l10n.playHudLine,
  'sideMobile': l10n.playHudMobile,
  'sideUnknown': l10n.playHudUnknown,
  'backTo': l10n.playHudBack('{app}'),
  'finish': l10n.playFinish,
  'paused': l10n.playNotifPaused('{n}'),
  'nothingPaused': l10n.playNothingPaused,
  'endedTitle': l10n.playEndedTitle,
  'endedBody': l10n.playEndedBody,
};

String lagSideLabel(AppLocalizations l10n, LagSide? side) => switch (side) {
  null => l10n.playHudSteady,
  LagSide.wifi => l10n.playHudWifi,
  LagSide.line => l10n.playHudLine,
  LagSide.mobile => l10n.playHudMobile,
  LagSide.unknown => l10n.playHudUnknown,
};
