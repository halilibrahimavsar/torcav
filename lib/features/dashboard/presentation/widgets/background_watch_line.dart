import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../monitoring/domain/entities/background_finding.dart';

/// "While the app was closed: 1 internet outage, weak signal twice" — one
/// line on the Status screen when the background check noticed something
/// in the last day. Silent otherwise: a quiet night needs no sentence.
///
/// Tapping it lists the findings with their check times.
class BackgroundWatchLine extends StatelessWidget {
  const BackgroundWatchLine({super.key, required this.findings});

  final List<BackgroundFinding> findings;

  /// The parts of the summary sentence; empty when there is nothing to say.
  static List<String> summaryParts(
    AppLocalizations l10n,
    List<BackgroundFinding> findings,
  ) {
    int count(BackgroundFindingKind kind) =>
        findings.where((f) => f.kind == kind).length;
    final outages = count(BackgroundFindingKind.internetDown);
    final dns = count(BackgroundFindingKind.dnsFailure);
    final weak = count(BackgroundFindingKind.weakSignal);
    final aps = count(BackgroundFindingKind.unfamiliarAccessPoint);
    return [
      if (outages > 0) l10n.bgWatchOutages(outages),
      if (dns > 0) l10n.bgWatchDnsFailures(dns),
      if (aps > 0) l10n.bgWatchAccessPoints(aps),
      if (weak > 0) l10n.bgWatchWeakSignal(weak),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final parts = summaryParts(l10n, findings);
    if (parts.isEmpty) return const SizedBox.shrink();
    final scheme = Theme.of(context).colorScheme;
    final serious = findings.any((f) => f.isProblem);

    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Material(
        color: scheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: scheme.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => _showDetails(context),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    serious
                        ? Icons.history_toggle_off_rounded
                        : Icons.history_rounded,
                    size: 20,
                    color: scheme.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.bgWatchTitle,
                        style: context.type.section.copyWith(
                          color: scheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        parts.join(' · '),
                        style: context.type.caption.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right_rounded, color: scheme.outline),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showDetails(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => _FindingsSheet(findings: findings),
    );
  }
}

class _FindingsSheet extends StatelessWidget {
  const _FindingsSheet({required this.findings});

  final List<BackgroundFinding> findings;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final newestFirst = findings.reversed.toList();

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.7,
        ),
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          children: [
            Text(
              l10n.bgWatchSheetTitle,
              style: context.type.title.copyWith(color: scheme.onSurface),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.bgWatchCheckNote,
              style: context.type.bodySmall.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            for (final f in newestFirst)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(_iconOf(f.kind), color: _colorOf(scheme, f)),
                title: Text(_describe(context, l10n, f)),
                trailing: Text(
                  _time(context, f.at),
                  style: context.type.caption.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  static String _time(BuildContext context, DateTime at) =>
      MaterialLocalizations.of(
        context,
      ).formatTimeOfDay(TimeOfDay.fromDateTime(at));

  static String _describe(
    BuildContext context,
    AppLocalizations l10n,
    BackgroundFinding f,
  ) {
    final since = f.since == null ? '—' : _time(context, f.since!);
    return switch (f.kind) {
      BackgroundFindingKind.internetDown => l10n.bgFindingInternetDown,
      BackgroundFindingKind.internetRestored => l10n.bgFindingInternetRestored(
        since,
      ),
      BackgroundFindingKind.dnsFailure => l10n.bgFindingDnsFailure,
      BackgroundFindingKind.dnsRestored => l10n.bgFindingDnsRestored(since),
      BackgroundFindingKind.weakSignal => l10n.bgFindingWeakSignal(
        f.rssi ?? -75,
      ),
      BackgroundFindingKind.unfamiliarAccessPoint => l10n.bgFindingUnfamiliarAp,
      BackgroundFindingKind.environmentShift => l10n.bgFindingEnvShift(
        f.fromCount ?? 0,
        f.toCount ?? 0,
      ),
    };
  }

  static IconData _iconOf(BackgroundFindingKind kind) => switch (kind) {
    BackgroundFindingKind.internetDown => Icons.cloud_off_rounded,
    BackgroundFindingKind.internetRestored => Icons.cloud_done_rounded,
    BackgroundFindingKind.dnsFailure => Icons.dns_rounded,
    BackgroundFindingKind.dnsRestored => Icons.dns_rounded,
    BackgroundFindingKind.weakSignal => Icons.network_wifi_1_bar_rounded,
    BackgroundFindingKind.unfamiliarAccessPoint => Icons.router_rounded,
    BackgroundFindingKind.environmentShift => Icons.wifi_find_rounded,
  };

  static Color _colorOf(ColorScheme scheme, BackgroundFinding f) =>
      f.isProblem ? scheme.error : scheme.onSurfaceVariant;
}
