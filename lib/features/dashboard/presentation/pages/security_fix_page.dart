import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/platform/router_admin_page.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/state_field_palette.dart';
import '../../../../core/theme/widgets/guide_layout.dart';
import '../../domain/entities/status_summary.dart';
import '../status_wording.dart';

/// What the user chose on the way out of [SecurityFixPage].
enum SecurityFixResult {
  /// "I did it" — re-check so the verdict reflects the change.
  recheck,

  /// The network was taken for a public one but is the user's own.
  isHomeNetwork,
}

/// The fix guide for a security finding that leads the Status screen.
///
/// Same shape as the connection fix guide — what happened, numbered steps,
/// the one button that does a step, then "I did it, check again" — so the
/// hero's single action always lands on something the user can finish.
/// Torcav changes nothing itself: the router steps happen in the router's
/// own page, opened in the user's browser.
class SecurityFixPage extends StatefulWidget {
  const SecurityFixPage({
    super.key,
    required this.concern,
    required this.gateway,
    required this.onOpenSecurityCenter,
  });

  final SecurityConcern concern;

  /// Router address for the "open the router page" step.
  final String? gateway;

  /// The detailed checks, for whoever wants them.
  final VoidCallback onOpenSecurityCenter;

  static List<String> stepsFor(AppLocalizations l10n, SecurityConcern c) =>
      switch (c) {
        SecurityConcern.openNetwork => [
          l10n.secGuideRouterLogin,
          l10n.secGuideOpen2,
          l10n.secGuideReconnect,
        ],
        SecurityConcern.outdatedEncryption => [
          l10n.secGuideRouterLogin,
          l10n.secGuideOutdated2,
          l10n.secGuideOutdated3,
        ],
        SecurityConcern.publicNetwork => [
          l10n.secGuidePublic1,
          l10n.secGuidePublic2,
          l10n.secGuidePublic3,
        ],
        SecurityConcern.routerRisk => [
          l10n.secGuideRouterLogin,
          l10n.secGuideRouter2,
          l10n.secGuideReconnect,
        ],
      };

  static String titleFor(AppLocalizations l10n, SecurityConcern c) =>
      switch (c) {
        SecurityConcern.openNetwork => l10n.secGuideOpenTitle,
        SecurityConcern.outdatedEncryption => l10n.secGuideOutdatedTitle,
        SecurityConcern.publicNetwork => l10n.secGuidePublicTitle,
        SecurityConcern.routerRisk => l10n.secGuideRouterTitle,
      };

  @override
  State<SecurityFixPage> createState() => _SecurityFixPageState();
}

class _SecurityFixPageState extends State<SecurityFixPage> {
  final Set<int> _done = {};

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final concern = widget.concern;
    final ownRouter = concern != SecurityConcern.publicNetwork;

    return GuideLayout(
      tone: FieldTone.slow,
      title: SecurityFixPage.titleFor(l10n, concern),
      body: concern.statusCause(l10n),
      // A public network has nothing to fix; the only thing to get right is
      // whether it really is public.
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (ownRouter)
            FilledButton(
              key: const ValueKey('security-fix-recheck'),
              onPressed:
                  () => Navigator.of(context).pop(SecurityFixResult.recheck),
              child: Text(l10n.secGuideDoneRecheck),
            )
          else ...[
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.secGuideGotIt),
            ),
            TextButton(
              key: const ValueKey('security-fix-home'),
              onPressed:
                  () => Navigator.of(
                    context,
                  ).pop(SecurityFixResult.isHomeNetwork),
              child: Text(l10n.secGuideThisIsHome),
            ),
          ],
        ],
      ),
      children: [
        GuideSectionTitle(l10n.guideStepsTitle),
        for (final (i, text) in SecurityFixPage.stepsFor(l10n, concern).indexed)
          GuideStep(
            text: text,
            done: _done.contains(i),
            onToggle:
                () => setState(
                  () => _done.contains(i) ? _done.remove(i) : _done.add(i),
                ),
            // The first router step is "open the router's page".
            actionLabel: ownRouter && i == 0 ? l10n.fixOpenRouterPage : null,
            onAction: () => openRouterAdminPage(context, widget.gateway),
          ),
        if (ownRouter) ...[
          const SizedBox(height: 14),
          Text(
            l10n.fixHandsOffNote,
            style: context.type.bodySmall.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
        const SizedBox(height: 4),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: TextButton(
            style: TextButton.styleFrom(padding: EdgeInsets.zero),
            onPressed: widget.onOpenSecurityCenter,
            child: Text(l10n.secGuideOpenSecurity),
          ),
        ),
      ],
    );
  }
}
