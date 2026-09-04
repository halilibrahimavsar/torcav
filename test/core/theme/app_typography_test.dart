import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torcav/core/theme/app_theme.dart';
import 'package:torcav/core/theme/app_typography.dart';

/// Files allowed to set sizes below the screen floor.
///
/// One entry, and it is not screen text: the PDF exporter draws to paper,
/// where 9 pt is a normal body size and the on-screen readability argument
/// does not apply.
///
/// Everything else in `lib/` is on [AppTypography]. The backlog this list
/// used to hold — 80 files, 277 sites — is gone; what remains is the rule.
const _exempt = <String, int>{
  'features/reports/data/repositories/report_export_repository_impl.dart': 3,
};

final _tinyFontSize = RegExp(
  r'fontSize:\s*(?:[0-9]|1[01])(?:\.[0-9]+)?\s*[,)]',
);

void main() {
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('the scale itself', () {
    testWidgets('no role is below the floor', (tester) async {
      for (final style in AppTypography.standard.all) {
        expect(
          style.fontSize,
          greaterThanOrEqualTo(AppTypography.minimumSize),
          reason: 'a role at ${style.fontSize} defeats the floor it defines',
        );
      }
    });

    testWidgets('roles are distinguishable, not eight names for one size', (
      tester,
    ) async {
      final sizes = AppTypography.standard.all.map((s) => s.fontSize).toSet();
      expect(sizes.length, greaterThanOrEqualTo(5));
    });

    testWidgets('the scale ranks: hero > title > section >= label', (
      tester,
    ) async {
      final t = AppTypography.standard;
      expect(t.hero.fontSize!, greaterThan(t.title.fontSize!));
      expect(t.title.fontSize!, greaterThan(t.section.fontSize!));
      expect(t.section.fontSize!, greaterThanOrEqualTo(t.label.fontSize!));
      expect(t.body.fontSize!, greaterThan(t.bodySmall.fontSize!));
      expect(t.bodySmall.fontSize!, greaterThanOrEqualTo(t.caption.fontSize!));
    });

    testWidgets('both themes carry it', (tester) async {
      for (final theme in [AppTheme.darkTheme, AppTheme.lightTheme]) {
        late ThemeData seen;
        await tester.pumpWidget(
          MaterialApp(
            theme: theme,
            home: Builder(
              builder: (context) {
                seen = Theme.of(context);
                return const SizedBox();
              },
            ),
          ),
        );
        expect(seen.extension<AppTypography>(), isNotNull);
      }
    });
  });

  group('the floor holds across the source tree', () {
    // A one-time cleanup decays; a test does not. This walks the real files
    // and fails on any sub-12 size outside the recorded backlog.
    late Map<String, int> offenders;

    setUpAll(() {
      offenders = {};
      final root = Directory('lib');
      for (final entity in root.listSync(recursive: true)) {
        if (entity is! File || !entity.path.endsWith('.dart')) continue;
        if (entity.path.contains('/l10n/')) continue;
        final hits = _tinyFontSize.allMatches(entity.readAsStringSync()).length;
        if (hits > 0) {
          offenders[entity.path.replaceFirst('lib/', '')] = hits;
        }
      }
    });

    test('no screen text is set below the floor', () {
      final unexpected = {
        for (final e in offenders.entries)
          if (!_exempt.containsKey(e.key)) e.key: e.value,
      };
      expect(
        unexpected,
        isEmpty,
        reason:
            'these files set text below ${AppTypography.minimumSize.toInt()}; '
            'use a context.type role (or AppTypography.standard in a painter) '
            'instead of a literal fontSize',
      );
    });

    test('no exempt file grew more of them', () {
      final regressed = {
        for (final e in offenders.entries)
          if (_exempt.containsKey(e.key) && e.value > _exempt[e.key]!)
            e.key: '${_exempt[e.key]} → ${e.value}',
      };
      expect(
        regressed,
        isEmpty,
        reason: 'sub-floor text was added to an exempt file',
      );
    });

    test('the exemption list has no stale entries', () {
      // An exemption that no longer applies must go, so the list keeps
      // meaning something.
      final stale =
          _exempt.keys.where((f) => !offenders.containsKey(f)).toList();
      expect(
        stale,
        isEmpty,
        reason: 'these files are clean now — remove them from _exempt',
      );
    });
  });

  group('the app speaks in a fixed set of faces', () {
    test('no screen widget reaches for a face outside the set', () {
      // Four monospace families were doing one job (shareTechMono,
      // sourceCodePro, firaCode, jetBrainsMono). One is enough, and a fifth
      // face arriving by copy-paste is how the set grew to seven.
      const allowed = {'orbitron', 'rajdhani', 'outfit', 'shareTechMono'};
      final used = <String, Set<String>>{};
      final call = RegExp(r'GoogleFonts\.(\w+)\(');

      for (final entity in Directory('lib').listSync(recursive: true)) {
        if (entity is! File || !entity.path.endsWith('.dart')) continue;
        // The PDF exporter embeds its own faces through PdfGoogleFonts.
        if (entity.path.endsWith('report_export_repository_impl.dart')) {
          continue;
        }
        for (final m in call.allMatches(entity.readAsStringSync())) {
          final family = m.group(1)!;
          if (!allowed.contains(family)) {
            used.putIfAbsent(family, () => {}).add(entity.path);
          }
        }
      }

      expect(
        used,
        isEmpty,
        reason:
            'unexpected typefaces; the app uses ${allowed.join(", ")} — add '
            'a role to AppTypography rather than a fifth family',
      );
    });
  });
}
