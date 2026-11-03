import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/core/presentation/widgets/status_panel.dart';
import 'package:torcav/core/theme/neon_widgets.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnostic_findings.dart';
import 'package:torcav/features/diagnostics/domain/entities/diagnosis_record.dart';
import 'package:torcav/features/diagnostics/domain/entities/root_cause_category.dart';
import 'package:torcav/features/diagnostics/domain/repositories/diagnostics_repository.dart';
import 'package:torcav/features/diagnostics/presentation/widgets/last_diagnosis_card.dart';
import 'package:torcav/features/diagnostics/presentation/widgets/progress_steps.dart';
import 'package:torcav/features/network_scan/presentation/widgets/lan_view_toggle.dart';
import 'package:torcav/features/network_scan/presentation/widgets/live_scan_banner.dart';
import 'package:torcav/features/performance/domain/entities/speed_test_progress.dart';

import '../../helpers/widget_pump.dart';

/// A small phone in logical pixels — narrower than the 800x600 a widget test
/// defaults to, which is where horizontal overflows hide. Turkish labels run
/// longer than the English ones the layouts were eyeballed with, so the worst
/// case is a narrow screen in Turkish.
const _narrow = Size(360, 780);

/// Fails only on a layout overflow.
///
/// Not a blanket `takeException() == null`: Flutter's Material and Cupertino
/// localizations do not ship Kurdish, so a `ku` pump raises an unrelated
/// framework warning. Swallowing everything would also swallow the thing
/// this file exists to catch.
void expectNoOverflow(WidgetTester tester) {
  final error = tester.takeException();
  if (error == null) return;
  final text = error.toString();
  expect(
    text.contains('overflowed'),
    isFalse,
    reason: 'layout overflowed on a narrow screen:\n$text',
  );
}

/// Widgets that sit in a row with siblings and must give way rather than
/// push past the edge.
void main() {
  Future<void> pumpNarrow(
    WidgetTester tester,
    Widget child, {
    Locale locale = const Locale('tr'),
  }) => pumpAppWidget(tester, child, surfaceSize: _narrow, locale: locale);

  group('diagnosis progress', () {
    testWidgets('a long finding does not push the row past the edge', (
      tester,
    ) async {
      await pumpNarrow(
        tester,
        ProgressSteps(
          currentStep: DiagnosticsStep.speedTest,
          progress: 0.6,
          findings: const DiagnosticFindings(
            ssid: 'Uzun Bir Ağ Adı Burada',
            rssi: -58,
            channel: 149,
            neighbourCount: 27,
            channelDataAvailable: true,
            dnsName: 'Cloudflare Public DNS',
            dnsLatencyMs: 148,
          ),
          speedSample: const SpeedTestProgress(
            phase: SpeedTestPhase.download,
            downloadMbps: 1234.5,
            loadedLatencyMs: 250,
          ),
          onStop: () {},
        ),
      );

      expectNoOverflow(tester);
    });

    testWidgets('the stale-scan caveat also fits', (tester) async {
      await pumpNarrow(
        tester,
        const ProgressSteps(
          currentStep: DiagnosticsStep.dns,
          progress: 0.9,
          findings: DiagnosticFindings(
            channel: 149,
            neighbourCount: 31,
            channelDataAvailable: true,
            scanAgeSeconds: 5400,
          ),
        ),
      );

      expectNoOverflow(tester);
    });
  });

  group('last diagnosis card', () {
    testWidgets('every metric chip present, still fits', (tester) async {
      await pumpNarrow(
        tester,
        LastDiagnosisCard(
          record: DiagnosisRecord(
            recordedAt: DateTime.now().subtract(const Duration(hours: 2)),
            primaryCause: RootCauseCategory.crowdedChannel,
            primarySeverity: 0.72,
            evidence: const [],
            ssid: 'Uzun Bir Ağ Adı',
            rssi: -58,
            channel: 149,
            neighbourCount: 27,
            downloadMbps: 1234.5,
            uploadMbps: 456.7,
            dnsName: 'Cloudflare Public DNS',
            dnsLatencyMs: 148,
          ),
        ),
      );

      expectNoOverflow(tester);
    });
  });

  group('status panel', () {
    testWidgets('a long error message wraps rather than overflows', (
      tester,
    ) async {
      await pumpNarrow(
        tester,
        Builder(
          builder:
              (context) => StatusPanel.error(
                context: context,
                title: 'Teşhis başarısız oldu',
                message:
                    'Ağ geçidine ulaşılamadı ve DNS çözümlemesi zaman aşımına '
                    'uğradı, bu yüzden ölçüm tamamlanamadı.',
                onRetry: () {},
              ),
        ),
      );

      expectNoOverflow(tester);
    });

    testWidgets('the inline shape fits too', (tester) async {
      await pumpNarrow(
        tester,
        Builder(
          builder:
              (context) => StatusPanel.error(
                context: context,
                message: 'Bağlantı kurulamadı, lütfen yeniden deneyin.',
                shape: StatusPanelShape.inline,
                onRetry: () {},
              ),
        ),
      );

      expectNoOverflow(tester);
    });
  });

  group('lan view toggle', () {
    testWidgets('keeps its touch targets on a narrow screen', (tester) async {
      await pumpNarrow(
        tester,
        Row(
          children: [
            const Expanded(child: Text('bir yer kaplayan komşu')),
            LanViewToggle(mapView: false, onChanged: (_) {}),
          ],
        ),
      );

      expectNoOverflow(tester);
      final size = tester.getSize(
        find
            .ancestor(
              of: find.byIcon(Icons.hub_rounded),
              matching: find.byType(SizedBox),
            )
            .first,
      );
      expect(size.width, greaterThanOrEqualTo(48));
    });
  });

  group('lan scan banner', () {
    testWidgets('three metrics fit beside the view toggle', (tester) async {
      // The regression this catches: the banner used to own the full row and
      // overflowed by ~50 px once the toggle moved in beside it.
      await pumpNarrow(
        tester,
        Row(
          children: [
            Expanded(
              child: LiveScanBanner(
                startedAt: DateTime.now().subtract(const Duration(minutes: 12)),
                foundCount: 254,
              ),
            ),
            const SizedBox(width: 10),
            LanViewToggle(mapView: false, onChanged: (_) {}),
          ],
        ),
      );

      expectNoOverflow(tester);
    });

    testWidgets('it fits in every locale', (tester) async {
      for (final locale in AppLocalizations.supportedLocales) {
        await pumpNarrow(
          tester,
          Row(
            children: [
              Expanded(
                child: LiveScanBanner(
                  startedAt: DateTime.now().subtract(const Duration(hours: 1)),
                  foundCount: 1024,
                ),
              ),
              const SizedBox(width: 10),
              LanViewToggle(mapView: true, onChanged: (_) {}),
            ],
          ),
          locale: locale,
        );
        expectNoOverflow(tester);
      }
    });
  });

  group('every locale', () {
    // German compounds and Turkish suffixes both run longer than English;
    // a layout that only fits in English is not finished.
    for (final locale in AppLocalizations.supportedLocales) {
      testWidgets('${locale.languageCode}: progress steps fit', (tester) async {
        await pumpNarrow(
          tester,
          const ProgressSteps(
            currentStep: DiagnosticsStep.channel,
            progress: 0.15,
            findings: DiagnosticFindings(rssi: -58),
          ),
          locale: locale,
        );

        expectNoOverflow(tester);
      });
    }
  });

  group('section header', () {
    testWidgets('a long label ellipsizes instead of overflowing', (
      tester,
    ) async {
      // The regression: turning the operations group headers into questions
      // ("AM I GETTING THE SPEED?") made the label long enough to push the
      // whole row off a narrow screen, because only the divider could shrink.
      await pumpNarrow(
        tester,
        const NeonSectionHeader(
          label: 'BU GERÇEKTEN ÇOK UZUN BİR BÖLÜM BAŞLIĞI OLUYOR',
          icon: Icons.hub_rounded,
        ),
      );

      expectNoOverflow(tester);
    });

    testWidgets('a short label still pushes the trailing widget to the end', (
      tester,
    ) async {
      // Making the label flexible must not pull the trailing control in
      // next to it: the row still spans the width.
      await pumpAppWidget(
        tester,
        const NeonSectionHeader(
          label: 'Hız',
          icon: Icons.hub_rounded,
          trailing: Icon(Icons.expand_more_rounded, key: Key('trailing')),
        ),
        surfaceSize: const Size(360, 200),
      );

      final trailing = tester.getTopRight(find.byKey(const Key('trailing')));
      expect(
        trailing.dx,
        greaterThan(300),
        reason: 'the trailing widget belongs at the end of the row',
      );
    });
  });
}
