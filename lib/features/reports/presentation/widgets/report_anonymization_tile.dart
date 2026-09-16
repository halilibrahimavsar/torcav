import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/neon_widgets.dart';

/// Card toggle for anonymizing BSSID and SSID in exported reports.
class ReportAnonymizationTile extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const ReportAnonymizationTile({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final secondary = Theme.of(context).colorScheme.secondary;

    return StaggeredEntry(
      delay: const Duration(milliseconds: 260),
      child: NeonCard(
        glowColor: secondary,
        glowIntensity: 0.06,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Icon(Icons.privacy_tip_outlined, size: 20, color: secondary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ANONYMIZE BSSID',
                    style: context.type.label.copyWith(
                      color: secondary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    context.l10n.reportsMacMaskDesc,
                    style: GoogleFonts.rajdhani(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Switch(
              value: value,
              onChanged: onChanged,
              activeThumbColor: secondary,
            ),
          ],
        ),
      ),
    );
  }
}
