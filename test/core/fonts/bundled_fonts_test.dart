import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

/// With runtime fetching off, any family/weight the UI can request must
/// resolve to a bundled asset — otherwise it throws instead of quietly
/// downloading from fonts.gstatic.com.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => GoogleFonts.config.allowRuntimeFetching = false);

  const families = ['Orbitron', 'Rajdhani', 'Outfit', 'Share Tech Mono'];

  for (final family in families) {
    test('$family resolves every weight from bundled assets', () async {
      for (final weight in FontWeight.values) {
        GoogleFonts.getFont(family, fontWeight: weight);
      }
      await expectLater(GoogleFonts.pendingFonts(), completes);
    });
  }
}
