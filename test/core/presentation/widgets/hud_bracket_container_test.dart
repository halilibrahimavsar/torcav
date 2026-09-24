import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/core/presentation/widgets/hud_bracket_container.dart';
import 'package:torcav/core/theme/app_theme.dart';

import '../../../helpers/widget_pump.dart';

void main() {
  group('HudBracketContainer Widget Tests', () {
    testWidgets('renders child content faithfully', (tester) async {
      await pumpAppWidget(
        tester,
        const HudBracketContainer(child: Text('TELEMETRY_LINK_ACTIVE')),
      );

      expect(find.text('TELEMETRY_LINK_ACTIVE'), findsOneWidget);
    });

    testWidgets('applies default padding of AppSpacing.md (16.0)', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        const HudBracketContainer(child: Text('CONTENT')),
      );

      final paddingWidget = tester.widget<Padding>(
        find.descendant(
          of: find.byType(HudBracketContainer),
          matching: find.byType(Padding),
        ),
      );

      expect(paddingWidget.padding, const EdgeInsets.all(AppSpacing.md));
    });

    testWidgets('respects custom padding when provided', (tester) async {
      const customPadding = EdgeInsets.symmetric(horizontal: 8, vertical: 4);
      await pumpAppWidget(
        tester,
        const HudBracketContainer(
          padding: customPadding,
          child: Text('CONTENT'),
        ),
      );

      final paddingWidget = tester.widget<Padding>(
        find.descendant(
          of: find.byType(HudBracketContainer),
          matching: find.byType(Padding),
        ),
      );

      expect(paddingWidget.padding, customPadding);
    });

    testWidgets('resolves to AppColors.neonCyan by default in dark theme', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        const HudBracketContainer(child: Text('DARK_MODE')),
      );

      final customPaint = tester.widget<CustomPaint>(
        find.descendant(
          of: find.byType(HudBracketContainer),
          matching: find.byType(CustomPaint),
        ),
      );

      final painter = customPaint.painter as HudBracketPainter?;
      expect(painter, isNotNull);
      expect(painter!.bracketColor, AppColors.neonCyan);
      expect(painter.isDark, isTrue);
    });

    testWidgets(
      'resolves to AppColors.inkCyan by default in light theme for WCAG contrast',
      (tester) async {
        await pumpAppWidget(
          tester,
          const HudBracketContainer(child: Text('LIGHT_MODE')),
          themeMode: ThemeMode.light,
        );

        final customPaint = tester.widget<CustomPaint>(
          find.descendant(
            of: find.byType(HudBracketContainer),
            matching: find.byType(CustomPaint),
          ),
        );

        final painter = customPaint.painter as HudBracketPainter?;
        expect(painter, isNotNull);
        expect(painter!.bracketColor, AppColors.inkCyan);
        expect(painter.isDark, isFalse);
      },
    );

    testWidgets(
      'preserves explicit bracketColor override regardless of theme',
      (tester) async {
        await pumpAppWidget(
          tester,
          const HudBracketContainer(
            bracketColor: AppColors.neonGreen,
            child: Text('OVERRIDE'),
          ),
          themeMode: ThemeMode.light,
        );

        final customPaint = tester.widget<CustomPaint>(
          find.descendant(
            of: find.byType(HudBracketContainer),
            matching: find.byType(CustomPaint),
          ),
        );

        final painter = customPaint.painter as HudBracketPainter?;
        expect(painter, isNotNull);
        expect(painter!.bracketColor, AppColors.neonGreen);
      },
    );

    testWidgets('propagates optional decoration flags to painter', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        const HudBracketContainer(
          bracketSize: 20.0,
          borderWidth: 2.0,
          bracketStrokeWidth: 3.0,
          showBorder: false,
          showGlow: true,
          showScanlines: true,
          showCornerDots: true,
          backgroundColor: AppColors.darkSurface,
          cornerOffset: 4.0,
          child: Text('CUSTOM_PROPS'),
        ),
      );

      final customPaint = tester.widget<CustomPaint>(
        find.descendant(
          of: find.byType(HudBracketContainer),
          matching: find.byType(CustomPaint),
        ),
      );

      final painter = customPaint.painter as HudBracketPainter?;
      expect(painter, isNotNull);
      expect(painter!.bracketSize, 20.0);
      expect(painter.borderWidth, 2.0);
      expect(painter.bracketStrokeWidth, 3.0);
      expect(painter.showBorder, isFalse);
      expect(painter.showGlow, isTrue);
      expect(painter.showScanlines, isTrue);
      expect(painter.showCornerDots, isTrue);
      expect(painter.backgroundColor, AppColors.darkSurface);
      expect(painter.cornerOffset, 4.0);
    });

    testWidgets('renders cleanly on narrow 360x780 viewport without overflow', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        const SizedBox(
          width: 360,
          child: HudBracketContainer(
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Sehr lange Beschreibung für die Netzwerkdiagnose',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
        surfaceSize: const Size(360, 780),
      );

      expect(tester.takeException(), isNull);
    });

    testWidgets(
      'handles compact/micro constraints gracefully without crash or crossover',
      (tester) async {
        // Dimensions (10x10) are smaller than default bracketSize (12.0)
        await pumpAppWidget(
          tester,
          const SizedBox(
            width: 10,
            height: 10,
            child: HudBracketContainer(
              padding: EdgeInsets.zero,
              child: SizedBox(),
            ),
          ),
        );

        expect(tester.takeException(), isNull);
      },
    );

    testWidgets('handles zero-dimension boundary without throwing', (
      tester,
    ) async {
      await pumpAppWidget(
        tester,
        const SizedBox(
          width: 0,
          height: 0,
          child: HudBracketContainer(
            padding: EdgeInsets.zero,
            child: SizedBox(),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
    });
  });

  group('HudBracketPainter Unit Tests', () {
    test('shouldRepaint returns false when properties are identical', () {
      const painter1 = HudBracketPainter(
        bracketColor: AppColors.neonCyan,
        bracketSize: 12.0,
        borderWidth: 1.0,
        bracketStrokeWidth: 2.0,
        showBorder: true,
        showGlow: false,
        showScanlines: false,
        showCornerDots: false,
        backgroundColor: null,
        cornerOffset: 0.0,
        isDark: true,
      );

      const painter2 = HudBracketPainter(
        bracketColor: AppColors.neonCyan,
        bracketSize: 12.0,
        borderWidth: 1.0,
        bracketStrokeWidth: 2.0,
        showBorder: true,
        showGlow: false,
        showScanlines: false,
        showCornerDots: false,
        backgroundColor: null,
        cornerOffset: 0.0,
        isDark: true,
      );

      expect(painter1.shouldRepaint(painter2), isFalse);
    });

    test('shouldRepaint returns true when any visual property changes', () {
      const basePainter = HudBracketPainter(
        bracketColor: AppColors.neonCyan,
        bracketSize: 12.0,
        borderWidth: 1.0,
        bracketStrokeWidth: 2.0,
        showBorder: true,
        showGlow: false,
        showScanlines: false,
        showCornerDots: false,
        backgroundColor: null,
        cornerOffset: 0.0,
        isDark: true,
      );

      expect(
        basePainter.shouldRepaint(
          const HudBracketPainter(
            bracketColor: AppColors.neonGreen,
            bracketSize: 12.0,
            borderWidth: 1.0,
            bracketStrokeWidth: 2.0,
            showBorder: true,
            showGlow: false,
            showScanlines: false,
            showCornerDots: false,
            backgroundColor: null,
            cornerOffset: 0.0,
            isDark: true,
          ),
        ),
        isTrue,
      );

      expect(
        basePainter.shouldRepaint(
          const HudBracketPainter(
            bracketColor: AppColors.neonCyan,
            bracketSize: 16.0,
            borderWidth: 1.0,
            bracketStrokeWidth: 2.0,
            showBorder: true,
            showGlow: false,
            showScanlines: false,
            showCornerDots: false,
            backgroundColor: null,
            cornerOffset: 0.0,
            isDark: true,
          ),
        ),
        isTrue,
      );

      expect(
        basePainter.shouldRepaint(
          const HudBracketPainter(
            bracketColor: AppColors.neonCyan,
            bracketSize: 12.0,
            borderWidth: 1.0,
            bracketStrokeWidth: 2.0,
            showBorder: true,
            showGlow: true,
            showScanlines: false,
            showCornerDots: false,
            backgroundColor: null,
            cornerOffset: 0.0,
            isDark: true,
          ),
        ),
        isTrue,
      );
    });
  });
}
