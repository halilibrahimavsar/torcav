import '../../../core/l10n/app_localizations.dart';
import '../domain/entities/wifi_network.dart';

/// The encryption as people read it on their router ("WPA2", "Açık").
extension SecurityTypeLabel on SecurityType {
  String label(AppLocalizations l10n) => switch (this) {
    SecurityType.open => l10n.wifiSecurityOpen,
    SecurityType.wep => 'WEP',
    SecurityType.wpa => 'WPA',
    SecurityType.wpa2 => 'WPA2',
    SecurityType.wpa3 => 'WPA3',
    SecurityType.unknown => l10n.statusLevelUnknown,
  };
}
