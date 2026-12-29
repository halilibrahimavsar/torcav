import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/prominent_disclosure_dialog.dart';
import '../bloc/ping_stabilizer_cubit.dart';
import '../bloc/ping_stabilizer_state.dart';
import 'dns_verdict_card.dart';

/// Everything between "the user flipped the switch" and a running tunnel.
///
/// 1. Hard stops, explained: strict Private DNS (Android cannot resolve
///    anything with both on) and no reachable public resolver (every app
///    would lose names).
/// 2. Confirmations: another VPN would be disconnected; the DNS measurement
///    says the stabilizer will not make lookups faster here.
/// 3. The VPN disclosure (Play policy) — remembered once the tunnel has run.
///    Refusing Android's own VPN prompt is a refusal: the next try explains
///    again instead of going straight to the prompt.
///
/// Returns whether the tunnel ended up running.
Future<bool> startStabilizerFlow(
  BuildContext context, {
  PingStabilizerCubit? cubit,
}) async {
  cubit ??= context.read<PingStabilizerCubit>();
  final l10n = context.l10n;

  final check = await cubit.checkBeforeStart();
  if (!context.mounted) return false;

  final privateDns = check.privateDnsName;
  if (privateDns != null) {
    await _inform(
      context,
      l10n.stabilizerPrivateDnsTitle,
      l10n.stabilizerPrivateDnsBody(privateDns),
    );
    return false;
  }
  if (check.dnsUnreachable) {
    await _inform(
      context,
      l10n.stabilizerDnsUnreachableTitle,
      l10n.stabilizerDnsUnreachableBody,
    );
    return false;
  }
  if (check.otherVpnActive) {
    final go = await _confirm(
      context,
      l10n.stabilizerOtherVpnTitle,
      l10n.stabilizerOtherVpnBody,
    );
    if (!go || !context.mounted) return false;
  }
  final warning = check.dnsWarning;
  final warningText = warning == null ? null : dnsVerdictText(l10n, warning);
  if (warningText != null) {
    final go = await _confirm(context, warningText.$1, warningText.$2);
    if (!go || !context.mounted) return false;
  }

  if (!cubit.disclosureAccepted) {
    // Google Play VPN policy: prominent disclosure before requesting
    // VpnService permission.
    final accepted = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder:
          (ctx) => ProminentDisclosureDialog(
            icon: Icons.shield_moon_rounded,
            title: l10n.pingStabilizerConsentTitle,
            description: l10n.pingStabilizerConsentDesc,
            privacyPoints: [
              l10n.pingStabilizerConsentRouting,
              l10n.pingStabilizerConsentDns,
              l10n.pingStabilizerConsentControl,
            ],
            actionLabel: l10n.pingStabilizerConsentAction,
            onAccept: () => Navigator.of(ctx).pop(true),
            onCancel: () => Navigator.of(ctx).pop(false),
          ),
    );
    if (accepted != true) return false;
  }

  await cubit.startStabilizer();
  if (cubit.state.status != StabilizerStatus.active) return false;
  if (!cubit.disclosureAccepted) await cubit.acceptDisclosure();
  return true;
}

Future<void> _inform(BuildContext context, String title, String body) {
  return showDialog<void>(
    context: context,
    builder:
        (ctx) => AlertDialog(
          title: Text(title),
          content: Text(body),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text(ctx.l10n.dismissLabel),
            ),
          ],
        ),
  );
}

Future<bool> _confirm(BuildContext context, String title, String body) async {
  final go = await showDialog<bool>(
    context: context,
    builder:
        (ctx) => AlertDialog(
          title: Text(title),
          content: Text(body),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(ctx.l10n.cancelLabel),
            ),
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(ctx.l10n.stabilizerStartAnywayAction),
            ),
          ],
        ),
  );
  return go == true;
}
