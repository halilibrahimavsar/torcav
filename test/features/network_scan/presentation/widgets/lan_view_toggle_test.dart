import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/features/network_scan/presentation/widgets/lan_view_toggle.dart';

import '../../../../helpers/widget_pump.dart';

Future<void> _pump(
  WidgetTester tester, {
  required bool mapView,
  ValueChanged<bool>? onChanged,
}) => pumpAppWidget(
  tester,
  Center(
    child: LanViewToggle(mapView: mapView, onChanged: onChanged ?? (_) {}),
  ),
);

void main() {
  testWidgets('offers both views', (tester) async {
    await _pump(tester, mapView: false);

    expect(find.byIcon(Icons.view_list_rounded), findsOneWidget);
    expect(find.byIcon(Icons.hub_rounded), findsOneWidget);
  });

  testWidgets('each option is a reliable touch target', (tester) async {
    // The switch moved inline to save a row; shrinking the tap area with it
    // would have traded one problem for a worse one. 48x48 is Material's
    // floor.
    await _pump(tester, mapView: false);

    for (final icon in [Icons.view_list_rounded, Icons.hub_rounded]) {
      final target = find.ancestor(
        of: find.byIcon(icon),
        matching: find.byType(SizedBox),
      );
      final size = tester.getSize(target.first);
      expect(size.width, greaterThanOrEqualTo(48));
      expect(size.height, greaterThanOrEqualTo(48));
    }
  });

  testWidgets('reports the view the user picked', (tester) async {
    final picked = <bool>[];
    await _pump(tester, mapView: false, onChanged: picked.add);

    await tester.tap(find.byIcon(Icons.hub_rounded));
    await tester.tap(find.byIcon(Icons.view_list_rounded));

    expect(picked, [true, false]);
  });

  testWidgets('announces which view is selected', (tester) async {
    // Icon-only now, so the name has to reach a screen reader some other way.
    final handle = tester.ensureSemantics();
    await _pump(tester, mapView: true);

    final l10n = await AppLocalizations.delegate.load(const Locale('en'));

    expect(
      tester.getSemantics(find.byIcon(Icons.hub_rounded)),
      matchesSemantics(
        label: l10n.lanViewMapLabel,
        isButton: true,
        isSelected: true,
        hasSelectedState: true,
        hasTapAction: true,
      ),
    );
    expect(
      tester.getSemantics(find.byIcon(Icons.view_list_rounded)),
      matchesSemantics(
        label: l10n.lanViewListLabel,
        isButton: true,
        hasSelectedState: true,
        hasTapAction: true,
      ),
    );

    handle.dispose();
  });

  testWidgets('the selection is visible, not only announced', (tester) async {
    await _pump(tester, mapView: false);
    final listSelected = tester.widget<Icon>(
      find.byIcon(Icons.view_list_rounded),
    );
    final mapUnselected = tester.widget<Icon>(find.byIcon(Icons.hub_rounded));

    expect(listSelected.color, isNot(mapUnselected.color));
  });
}
