import 'package:flutter/material.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../domain/entities/speed_test_budget.dart';
import '../../domain/repositories/speed_test_history_repository.dart';
import '../../domain/services/measurement_context_service.dart';

/// Whether a speed test may start now.
///
/// Asks only on mobile data, where a test costs the user something; on Wi-Fi
/// the warning was noise that trained people to tap through it. Reads the
/// link the same way the result is stored with, so the question and the
/// "measured on mobile data" label can never disagree.
Future<bool> confirmSpeedTestData(BuildContext context) async {
  final on = await getIt<MeasurementContextService>().current();
  if (!on.isMobile) return true;
  final megabytes = await _estimatedMegabytes();
  if (!context.mounted) return false;
  final go = await showDialog<bool>(
    context: context,
    builder:
        (ctx) => AlertDialog(
          title: Text(ctx.l10n.dataUsageWarningTitle),
          content: Text(ctx.l10n.speedTestMobileDataBody(megabytes)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(ctx.l10n.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(ctx.l10n.continueAction),
            ),
          ],
        ),
  );
  return go == true;
}

/// Megabytes one run moves, from the user's own last result when there is
/// one.
Future<int> _estimatedMegabytes() async {
  try {
    final last = await getIt<SpeedTestHistoryRepository>().getRecent(limit: 1);
    if (last.isNotEmpty && last.first.downloadMbps > 0) {
      final r = last.first;
      return SpeedTestBudget.megabytesAt(
        downloadMbps: r.downloadMbps,
        uploadMbps: r.uploadMbps > 0 ? r.uploadMbps : r.downloadMbps / 4,
      ).round();
    }
  } catch (_) {}
  return SpeedTestBudget.referenceMegabytes.round();
}
