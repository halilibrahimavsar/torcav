import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../extensions/notification_context_extensions.dart';
import '../l10n/app_localizations.dart';

/// Opens the router's admin page (the gateway address) in the user's own
/// browser. Torcav never connects to it itself — the user does, so it is
/// outside the privacy endpoint list.
///
/// When no browser takes the URL, the address is copied instead so the user
/// can paste it; when the gateway is unknown, a warning says so.
Future<void> openRouterAdminPage(
  BuildContext context,
  String? rawGateway,
) async {
  final l10n = AppLocalizations.of(context)!;
  final gateway =
      (rawGateway == null || rawGateway.isEmpty || rawGateway == '—')
          ? null
          : rawGateway.trim();
  if (gateway == null) {
    context.showWarning(l10n.guideOpenFailedMessage);
    return;
  }
  final uri = Uri.parse(
    gateway.startsWith(RegExp(r'https?://')) ? gateway : 'http://$gateway',
  );
  var launched = false;
  try {
    launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (_) {
    launched = false;
  }
  if (launched || !context.mounted) return;
  await Clipboard.setData(ClipboardData(text: gateway));
  if (!context.mounted) return;
  context.showWarning(l10n.gatewayCopyError(gateway));
}
