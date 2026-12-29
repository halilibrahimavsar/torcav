import 'package:flutter/material.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../domain/entities/measured_on.dart';

/// "Wi-Fi · Home", "Mobile data · Turkcell 4G", … — where a result was
/// measured, in the words the history list and the result screen use.
String measuredOnLabel(AppLocalizations l10n, MeasuredOn on) {
  switch (on.link) {
    case MeasuredLink.wifi:
      final ssid = on.ssid;
      return ssid == null
          ? l10n.measuredOnWifi
          : l10n.measuredOnWifiNamed(ssid);
    case MeasuredLink.mobile:
      final operator = [
        on.carrier,
        on.generation,
      ].whereType<String>().join(' ');
      return operator.isEmpty
          ? l10n.measuredOnMobile
          : l10n.measuredOnMobileNamed(operator);
    case MeasuredLink.ethernet:
      return l10n.measuredOnEthernet;
    case MeasuredLink.unknown:
      return l10n.measuredOnUnknown;
  }
}

IconData measuredOnIcon(MeasuredOn on) => switch (on.link) {
  MeasuredLink.wifi => Icons.wifi_rounded,
  MeasuredLink.mobile => Icons.signal_cellular_alt_rounded,
  MeasuredLink.ethernet => Icons.settings_ethernet_rounded,
  MeasuredLink.unknown => Icons.help_outline_rounded,
};
