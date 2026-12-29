import 'package:flutter/material.dart';

import '../extensions/context_extensions.dart';
import 'app_typography.dart';

/// Says what is about to happen and why, before anything does it.
///
/// Used where Android or the Play Store expects the app to explain itself
/// first (scanning the network, the local VPN, background location).
class ProminentDisclosureDialog extends StatelessWidget {
  const ProminentDisclosureDialog({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.privacyPoints,
    required this.actionLabel,
    required this.onAccept,
    required this.onCancel,
  });

  final IconData icon;
  final String title;
  final String description;
  final List<String> privacyPoints;
  final String actionLabel;
  final VoidCallback onAccept;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Dialog(
      insetPadding: const EdgeInsets.all(24),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Icon(icon, size: 28, color: scheme.onSurface),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              style: context.type.hero.copyWith(
                fontSize: 24,
                color: scheme.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: context.type.body.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 16),
            for (final point in privacyPoints)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 1),
                      child: Icon(
                        Icons.check_rounded,
                        size: 20,
                        color: scheme.onSurface,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        point,
                        style: context.type.bodySmall.copyWith(
                          color: scheme.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 10),
            FilledButton(onPressed: onAccept, child: Text(actionLabel)),
            TextButton(
              onPressed: onCancel,
              child: Text(context.l10n.notNowLabel),
            ),
          ],
        ),
      ),
    );
  }
}
