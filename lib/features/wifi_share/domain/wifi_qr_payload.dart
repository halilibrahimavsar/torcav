/// Security field of the Wi-Fi QR format understood by Android and iOS
/// camera apps. WPA covers WPA/WPA2/WPA3-Personal for joining purposes.
enum WifiQrSecurity { wpa, wep, open }

/// Why a payload cannot be built yet; the page shows it instead of a QR.
enum WifiQrProblem { missingSsid, passwordTooShort, passwordTooLong }

/// Builds the `WIFI:` payload (ZXing / Wi-Fi Alliance convention) that
/// phone cameras turn into a one-tap "join network" prompt.
abstract final class WifiQrPayload {
  static WifiQrProblem? validate({
    required String ssid,
    required String password,
    required WifiQrSecurity security,
  }) {
    if (ssid.isEmpty) return WifiQrProblem.missingSsid;
    if (security == WifiQrSecurity.wpa) {
      // WPA-Personal passphrases are 8–63 characters (or 64 hex).
      if (password.length < 8) return WifiQrProblem.passwordTooShort;
      if (password.length > 64) return WifiQrProblem.passwordTooLong;
    }
    if (security == WifiQrSecurity.wep && password.isEmpty) {
      return WifiQrProblem.passwordTooShort;
    }
    return null;
  }

  static String build({
    required String ssid,
    required String password,
    required WifiQrSecurity security,
    bool hidden = false,
  }) {
    final buffer =
        StringBuffer('WIFI:')
          ..write('T:${_type(security)};')
          ..write('S:${escape(ssid)};');
    if (security != WifiQrSecurity.open) {
      buffer.write('P:${escape(password)};');
    }
    if (hidden) buffer.write('H:true;');
    buffer.write(';');
    return buffer.toString();
  }

  static String _type(WifiQrSecurity security) => switch (security) {
    WifiQrSecurity.wpa => 'WPA',
    WifiQrSecurity.wep => 'WEP',
    WifiQrSecurity.open => 'nopass',
  };

  /// Backslash-escapes the characters the format reserves.
  static String escape(String value) =>
      value.replaceAllMapped(RegExp(r'[\\;,:"]'), (m) => '\\${m[0]}');
}
