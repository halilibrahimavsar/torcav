import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// What the Play Console declarations and the privacy texts say about the
/// manifest. A permission that comes back here needs those changed first.
void main() {
  final manifest =
      File('android/app/src/main/AndroidManifest.xml').readAsStringSync();

  bool declares(String permission) => RegExp(
    '<uses-permission[^>]*"android.permission.$permission"(?![^>]*remove)',
  ).hasMatch(manifest);

  test('permissions Play grants to few apps are not declared', () {
    expect(declares('ACCESS_FINE_LOCATION'), isTrue, reason: 'pattern works');
    expect(declares('ACCESS_BACKGROUND_LOCATION'), isFalse);
    expect(declares('REQUEST_IGNORE_BATTERY_OPTIMIZATIONS'), isFalse);
    expect(declares('QUERY_ALL_PACKAGES'), isFalse);
  });

  test('every contacted address is named in the privacy policy', () {
    final policy = File('docs/PRIVACY_POLICY.md').readAsStringSync();
    for (final host in const [
      'speed.cloudflare.com',
      'cloudflare-dns.com',
      'connectivitycheck.gstatic.com',
      'api.pwnedpasswords.com',
      'stun.l.google.com',
      'stun1.l.google.com',
      'google.com',
      'cloudflare.com',
      'whoami.akamai.net',
      'dnssec-failed.org',
    ]) {
      expect(policy, contains('`$host'), reason: host);
    }
  });

  test('the app links to the policy its own document names', () {
    final page =
        File(
          'lib/features/settings/presentation/pages/privacy_policy_page.dart',
        ).readAsStringSync();
    final url =
        RegExp("'(https://[^']*torcav-privacy/)'").firstMatch(page)![1]!;
    expect(File('docs/PRIVACY_POLICY.md').readAsStringSync(), contains(url));
  });
}
