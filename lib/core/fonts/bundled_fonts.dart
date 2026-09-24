import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

/// Every typeface the app draws with ships inside the APK
/// (`assets/google_fonts/`), so nothing is fetched from fonts.gstatic.com
/// at runtime — an endpoint the privacy policy does not list.
abstract final class BundledFonts {
  static const _dir = 'assets/google_fonts';

  static const _licenses = {
    'Orbitron': 'OFL-orbitron.txt',
    'Rajdhani': 'OFL-rajdhani.txt',
    'Outfit': 'OFL-outfit.txt',
    'Share Tech Mono': 'OFL-sharetechmono.txt',
  };

  /// Call once before `runApp`. A missing asset now fails loudly in
  /// development instead of silently downloading the font.
  static void register() {
    GoogleFonts.config.allowRuntimeFetching = false;
    LicenseRegistry.addLicense(() async* {
      for (final entry in _licenses.entries) {
        final text = await rootBundle.loadString('$_dir/${entry.value}');
        yield LicenseEntryWithLineBreaks([entry.key], text);
      }
    });
  }

  /// Raw bytes for PDF export, which cannot use Flutter's font registry.
  static Future<ByteData> load(String fileName) =>
      rootBundle.load('$_dir/$fileName');
}
