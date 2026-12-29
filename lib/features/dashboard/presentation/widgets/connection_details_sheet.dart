import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:torcav/core/network/network_context_type.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/extensions/notification_context_extensions.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/widgets/plain_row.dart';
import '../../../../core/theme/widgets/plain_sheet.dart';
import '../bloc/dashboard_state.dart';
import '../raw_readings.dart';

/// Which network this is: its name, addresses and readings, and what kind of
/// network Torcav takes it for. Tapping a value copies it.
///
/// Resolves to true when the user wants to change the kind.
Future<bool> showConnectionDetails(
  BuildContext context,
  DashboardSuccess state,
) async {
  final l10n = context.l10n;
  final hidden = state.ssid == '—' || state.ssid.isEmpty;
  String? known(String v) => v == '—' || v.isEmpty ? null : v;

  final change = await showPlainSheet<bool>(
    context,
    title: hidden ? l10n.dashSsidHidden : state.ssid,
    message: l10n.dashConnDetailCopyHint,
    children: (sheetContext) {
      Widget row(String label, String? value) => PlainRow(
        title: label,
        value: value ?? '—',
        onTap:
            value == null
                ? null
                : () {
                  Clipboard.setData(ClipboardData(text: value));
                  sheetContext.showSuccess(l10n.dashValueCopied(label));
                },
      );
      return [
        if (state.connectedBssid != null)
          PlainRow(
            title: l10n.networkContextTitle,
            value: networkContextLabel(
              l10n,
              state.connectedContext ?? NetworkContextType.unknown,
            ),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => Navigator.of(sheetContext).pop(true),
          ),
        for (final r in radioReadings(l10n, state)) row(r.label, r.value),
        row(l10n.ipLabel, known(state.ip)),
        row(l10n.gatewayLabel, known(state.gateway)),
        row(l10n.bssidHeader, state.connectedBssid),
      ];
    },
  );
  return change ?? false;
}

/// What the user picked for a network's kind; [reset] goes back to Torcav's
/// own guess.
typedef NetworkContextChoice = ({NetworkContextType? type, bool reset});

Future<NetworkContextChoice?> showNetworkContextSheet(
  BuildContext context, {
  required NetworkContextType current,
  required String ssid,
}) {
  final l10n = context.l10n;
  return showPlainSheet<NetworkContextChoice>(
    context,
    title: l10n.networkContextTitle,
    message: ssid,
    children:
        (sheetContext) => [
          for (final type in NetworkContextType.values)
            PlainRow(
              icon: networkContextIcon(type),
              title: networkContextLabel(l10n, type),
              subtitle: switch (type) {
                NetworkContextType.home => l10n.networkContextHomeDesc,
                NetworkContextType.public => l10n.networkContextPublicDesc,
                NetworkContextType.guest => l10n.networkContextGuestDesc,
                NetworkContextType.unknown => l10n.networkContextUnknownDesc,
              },
              trailing:
                  type == current ? const Icon(Icons.check_rounded) : null,
              onTap:
                  () => Navigator.of(
                    sheetContext,
                  ).pop((type: type, reset: false)),
            ),
          const SizedBox(height: 12),
          TextButton(
            onPressed:
                () => Navigator.of(sheetContext).pop((type: null, reset: true)),
            child: Text(l10n.resetToInferred),
          ),
        ],
  );
}

IconData networkContextIcon(NetworkContextType type) => switch (type) {
  NetworkContextType.home => Icons.home_outlined,
  NetworkContextType.public => Icons.public_rounded,
  NetworkContextType.guest => Icons.group_outlined,
  NetworkContextType.unknown => Icons.help_outline_rounded,
};

String networkContextLabel(AppLocalizations l10n, NetworkContextType type) =>
    switch (type) {
      NetworkContextType.home => l10n.networkContextHomeLabel,
      NetworkContextType.public => l10n.networkContextPublicLabel,
      NetworkContextType.guest => l10n.networkContextGuestLabel,
      NetworkContextType.unknown => l10n.networkContextUnknownLabel,
    };
