import '../../../core/l10n/app_localizations.dart';
import '../domain/services/signal_tier.dart';

extension SignalTierLabel on SignalTier {
  String label(AppLocalizations l10n) => switch (this) {
    SignalTier.excellent => l10n.signalTierExcellent,
    SignalTier.good => l10n.signalTierGood,
    SignalTier.fair => l10n.signalTierFair,
    SignalTier.weak => l10n.signalTierWeak,
    SignalTier.poor => l10n.signalTierPoor,
  };
}
