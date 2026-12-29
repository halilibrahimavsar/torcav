/// Numbers shown to people carry their language's decimal mark ("68,4").
///
/// Only for display: exports, keys and anything parsed back keep using
/// [num.toStringAsFixed]. Kept off `Intl.defaultLocale`, which would make
/// `DateFormat` throw for Kurdish.
extension LocalNumber on num {
  static const _commaLanguages = {'tr', 'de', 'ku'};

  /// The app's current language, set where the locale is applied.
  static String language = 'en';

  String fixed(int digits) {
    final text = toStringAsFixed(digits);
    return _commaLanguages.contains(language)
        ? text.replaceFirst('.', ',')
        : text;
  }

  /// "%53", "53%" or "53 %", as the language writes it.
  String percent([int digits = 0]) => switch (language) {
    'tr' || 'ku' => '%${fixed(digits)}',
    'de' => '${fixed(digits)}\u00A0%',
    _ => '${fixed(digits)}%',
  };
}
