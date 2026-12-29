import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/core/l10n/app_localizations.dart';

/// The bottom bar has three words and room for little else. They must exist
/// in every language, differ from each other, and be short enough to sit
/// under an icon on a small phone without being cut.
void main() {
  for (final locale in AppLocalizations.supportedLocales) {
    test('${locale.languageCode}: three short, distinct tab names', () async {
      final l10n = await AppLocalizations.delegate.load(locale);
      final names = [l10n.navDashboard, l10n.navDiscovery, l10n.navOperations];
      expect(names.toSet(), hasLength(3));
      for (final name in names) {
        expect(name.trim(), isNotEmpty);
        expect(name.length, lessThanOrEqualTo(13), reason: name);
      }
    });
  }

  test('every supported locale is actually covered here', () {
    // Guards against a new locale being added without the check following it.
    expect(
      AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet(),
      {'tr', 'en', 'de', 'ku'},
      reason: 'a locale was added or removed — extend this test with it',
    );
  });
}
