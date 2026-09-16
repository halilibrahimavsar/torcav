import 'package:flutter/material.dart';
import 'package:torcav/core/presentation/widgets/status_panel.dart';

// ── Neon Error Card ──────────────────────────────────────────────────

/// Full-page error, delegating to [StatusPanel].
class NeonErrorCard extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const NeonErrorCard({super.key, required this.message, this.onRetry});

  @override
  Widget build(BuildContext context) =>
      StatusPanel.error(context: context, message: message, onRetry: onRetry);
}
