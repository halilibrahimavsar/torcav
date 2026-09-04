import 'package:flutter/material.dart';

import '../../../../core/l10n/app_localizations.dart';

/// List / map switch for the LAN results.
///
/// Icon-only and inline in the scan bar rather than a full-width segmented
/// control on its own row. Two identical-looking pill selectors stacked above
/// the content cost ~90 px before anything was shown, and the second one read
/// as another level of navigation when it only changes how one set of results
/// is drawn.
class LanViewToggle extends StatelessWidget {
  const LanViewToggle({
    super.key,
    required this.mapView,
    required this.onChanged,
  });

  final bool mapView;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;

    // No fixed height: the 48x48 segments define it, so the border cannot
    // eat into the touch target the way a hard-coded 48 did (it left 46).
    return Container(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: scheme.primary.withValues(alpha: 0.12)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _ToggleSegment(
            icon: Icons.view_list_rounded,
            label: l10n.lanViewListLabel,
            selected: !mapView,
            onTap: () => onChanged(false),
          ),
          _ToggleSegment(
            icon: Icons.hub_rounded,
            label: l10n.lanViewMapLabel,
            selected: mapView,
            onTap: () => onChanged(true),
          ),
        ],
      ),
    );
  }
}

class _ToggleSegment extends StatelessWidget {
  const _ToggleSegment({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = selected ? scheme.primary : scheme.onSurfaceVariant;

    return Tooltip(
      message: label,
      child: Semantics(
        button: true,
        selected: selected,
        label: label,
        child: GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          // 48x48 is the smallest target Material considers reliable; the
          // icon inside is smaller but the tap area is not.
          child: SizedBox(
            width: 48,
            height: 48,
            child: Center(
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color:
                      selected
                          ? scheme.primary.withValues(alpha: 0.16)
                          : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 20, color: color),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
