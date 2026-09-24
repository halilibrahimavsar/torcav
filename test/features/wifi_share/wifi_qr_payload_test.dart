import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/features/wifi_share/domain/wifi_qr_payload.dart';

void main() {
  group('WifiQrPayload.build', () {
    test('WPA network', () {
      expect(
        WifiQrPayload.build(
          ssid: 'HomeNet',
          password: 'correct horse',
          security: WifiQrSecurity.wpa,
        ),
        'WIFI:T:WPA;S:HomeNet;P:correct horse;;',
      );
    });

    test('open network omits the password field', () {
      expect(
        WifiQrPayload.build(
          ssid: 'Cafe',
          password: 'ignored',
          security: WifiQrSecurity.open,
        ),
        'WIFI:T:nopass;S:Cafe;;',
      );
    });

    test('hidden networks are flagged', () {
      expect(
        WifiQrPayload.build(
          ssid: 'Stealth',
          password: '12345678',
          security: WifiQrSecurity.wpa,
          hidden: true,
        ),
        'WIFI:T:WPA;S:Stealth;P:12345678;H:true;;',
      );
    });

    test('reserved characters are escaped, Unicode is kept', () {
      expect(
        WifiQrPayload.build(
          ssid: r'Ev;Ağı:"5G"',
          password: r'a\b,c;d',
          security: WifiQrSecurity.wpa,
        ),
        r'WIFI:T:WPA;S:Ev\;Ağı\:\"5G\";P:a\\b\,c\;d;;',
      );
    });
  });

  group('WifiQrPayload.validate', () {
    test('requires an SSID', () {
      expect(
        WifiQrPayload.validate(
          ssid: '',
          password: '12345678',
          security: WifiQrSecurity.wpa,
        ),
        WifiQrProblem.missingSsid,
      );
    });

    test('WPA passphrases must be 8 to 64 characters', () {
      expect(
        WifiQrPayload.validate(
          ssid: 'x',
          password: '1234567',
          security: WifiQrSecurity.wpa,
        ),
        WifiQrProblem.passwordTooShort,
      );
      expect(
        WifiQrPayload.validate(
          ssid: 'x',
          password: 'a' * 65,
          security: WifiQrSecurity.wpa,
        ),
        WifiQrProblem.passwordTooLong,
      );
      expect(
        WifiQrPayload.validate(
          ssid: 'x',
          password: '12345678',
          security: WifiQrSecurity.wpa,
        ),
        isNull,
      );
    });

    test('open networks need no password', () {
      expect(
        WifiQrPayload.validate(
          ssid: 'x',
          password: '',
          security: WifiQrSecurity.open,
        ),
        isNull,
      );
    });
  });
}
