import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/core/presentation/widgets/status_panel.dart';
import 'package:torcav/core/theme/semantic_colors.dart';

import '../../../helpers/widget_pump.dart';

void main() {
  group('error', () {
    testWidgets('states what went wrong and offers a way out', (tester) async {
      var retried = 0;
      await pumpAppWidget(
        tester,
        Builder(
          builder:
              (context) => StatusPanel.error(
                context: context,
                message: 'Scan failed',
                onRetry: () => retried++,
              ),
        ),
      );

      final l10n = await AppLocalizations.delegate.load(const Locale('en'));
      expect(find.text('Scan failed'), findsOneWidget);

      await tester.tap(find.text(l10n.retry));
      expect(retried, 1);
    });

    testWidgets('offers no action when there is nothing to retry', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        Builder(
          builder:
              (context) =>
                  StatusPanel.error(context: context, message: 'Read-only'),
        ),
      );

      expect(find.byIcon(Icons.refresh_rounded), findsNothing);
      expect(find.text('Read-only'), findsOneWidget);
    });

    testWidgets('is painted in the theme critical tone, not a fixed red', (
      tester,
    ) async {
      // One of the three old versions used Colors.redAccent, which reads at
      // 2.59:1 on the light surfaces — the exact failure SemanticColors exists
      // to prevent.
      await pumpAppWidget(
        tester,
        Builder(
          builder:
              (context) => StatusPanel.error(context: context, message: 'x'),
        ),
        themeMode: ThemeMode.light,
      );

      final icon = tester.widget<Icon>(
        find.byIcon(Icons.error_outline_rounded),
      );
      expect(icon.color, SemanticColors.light.critical);
      expect(icon.color, isNot(Colors.redAccent));
    });

    testWidgets('shows a title above the message when given one', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        Builder(
          builder:
              (context) => StatusPanel.error(
                context: context,
                title: 'Diagnosis failed',
                message: 'no route to host',
              ),
        ),
      );

      expect(find.text('Diagnosis failed'), findsOneWidget);
      expect(find.text('no route to host'), findsOneWidget);
    });
  });

  group('empty', () {
    testWidgets('reads as neutral, not as a failure', (tester) async {
      await pumpAppWidget(
        tester,
        const StatusPanel.empty(
          icon: Icons.inbox_rounded,
          message: 'No scans yet',
        ),
      );

      final icon = tester.widget<Icon>(find.byIcon(Icons.inbox_rounded));
      expect(icon.color, SemanticColors.dark.neutral);
      expect(icon.color, isNot(SemanticColors.dark.critical));
    });

    testWidgets('can carry its own call to action', (tester) async {
      var tapped = 0;
      await pumpAppWidget(
        tester,
        StatusPanel.empty(
          icon: Icons.inbox_rounded,
          message: 'No scans yet',
          actionLabel: 'Scan now',
          onAction: () => tapped++,
        ),
      );

      await tester.tap(find.text('SCAN NOW')); // NeonButton uppercases
      expect(tapped, 1);
    });
  });

  group('shape', () {
    testWidgets('the page shape centres itself', (tester) async {
      await pumpAppWidget(
        tester,
        const StatusPanel.empty(icon: Icons.inbox_rounded, message: 'nothing'),
      );

      expect(find.byType(Center), findsWidgets);
    });

    testWidgets('the inline shape stays a block in the flow', (tester) async {
      // A failed section sits among content that is still fine, so it must
      // not take over the screen the way a whole-page failure does.
      await pumpAppWidget(
        tester,
        const Column(
          children: [
            Text('above'),
            StatusPanel.empty(
              icon: Icons.inbox_rounded,
              message: 'nothing',
              shape: StatusPanelShape.inline,
            ),
            Text('below'),
          ],
        ),
      );

      expect(find.text('above'), findsOneWidget);
      expect(find.text('below'), findsOneWidget);
      expect(find.text('nothing'), findsOneWidget);
    });

    testWidgets('the inline icon is smaller than the page one', (tester) async {
      await pumpAppWidget(
        tester,
        const StatusPanel.empty(
          icon: Icons.inbox_rounded,
          message: 'nothing',
          shape: StatusPanelShape.inline,
        ),
      );
      final inline = tester.widget<Icon>(find.byIcon(Icons.inbox_rounded)).size;

      await pumpAppWidget(
        tester,
        const StatusPanel.empty(icon: Icons.inbox_rounded, message: 'nothing'),
      );
      final page = tester.widget<Icon>(find.byIcon(Icons.inbox_rounded)).size;

      expect(inline, lessThan(page!));
    });
  });
}
