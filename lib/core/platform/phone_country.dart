import 'dart:ui';

import 'package:flutter/services.dart';

/// Whether the phone is in Türkiye, for advice that names Turkish offices.
///
/// The mobile network knows best and needs no permission; without a SIM the
/// phone's own region setting answers. Never stored or sent.
abstract final class PhoneCountry {
  static const _channel = MethodChannel('torcav/cellular');

  static Future<bool> isTurkiye() async {
    String? network;
    try {
      network = await _channel.invokeMethod<String>('country');
    } on PlatformException {
      network = null;
    } on MissingPluginException {
      network = null;
    }
    if (network != null && network.isNotEmpty) {
      return network.toUpperCase() == 'TR';
    }
    final region = PlatformDispatcher.instance.locale;
    return (region.countryCode ?? region.languageCode).toUpperCase() == 'TR';
  }
}
