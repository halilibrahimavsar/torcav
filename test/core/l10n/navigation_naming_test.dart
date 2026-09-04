import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/core/l10n/app_localizations.dart';

/// The onboarding tour teaches the user a name for each tab; the bottom bar
/// then shows one. In Turkish those had drifted apart — the tour said "Panel"
/// and "İşlemler" while the bar said "KONTROL PANELİ" and "OPERASYONLAR", so
/// two of the three tabs changed name between the screen that introduced them
/// and the screen the user landed on. English never had the problem, which is
/// exactly why nobody noticed.
void main() {
  Future<AppLocalizations> load(Locale locale) =>
      AppLocalizations.delegate.load(locale);

  /// Casing is a style choice — the bar shouts, the tour does not. Comparing
  /// case-insensitively lets that stand while still catching a different word.
  Matcher namesTheSame(String other) => equalsIgnoringCase(other);

  for (final locale in AppLocalizations.supportedLocales) {
    group('${locale.languageCode}: the tour names the tabs the bar shows', () {
      test('dashboard', () async {
        final l10n = await load(locale);
        expect(
          l10n.onboardingTourDashboardLabel,
          namesTheSame(l10n.navDashboard),
        );
      });

      test('discovery', () async {
        final l10n = await load(locale);
        expect(
          l10n.onboardingTourDiscoveryLabel,
          namesTheSame(l10n.navDiscovery),
        );
      });

      test('operations', () async {
        final l10n = await load(locale);
        expect(
          l10n.onboardingTourOperationsLabel,
          namesTheSame(l10n.navOperations),
        );
      });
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
