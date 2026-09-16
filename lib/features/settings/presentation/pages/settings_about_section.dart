part of 'settings_page.dart';

// ── About Section ───────────────────────────────────────────────────

class _SettingsAboutSection extends StatelessWidget {
  const _SettingsAboutSection();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final secondary = Theme.of(context).colorScheme.secondary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StaggeredEntry(
          delay: const Duration(milliseconds: 600),
          child: NeonSectionHeader(
            label: l10n.aboutLabel,
            icon: Icons.info_outline_rounded,
            color: secondary,
          ),
        ),
        const SizedBox(height: 12),
        StaggeredEntry(
          delay: const Duration(milliseconds: 650),
          child: NeonCard(
            glowColor: secondary,
            glowIntensity: 0.04,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.legalDisclaimerTitle,
                  style: context.type.label.copyWith(
                    color: secondary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.legalDisclaimerBody,
                  style: GoogleFonts.outfit(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.65),
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
                const Divider(height: 32, thickness: 0.5),
                ListTile(
                  leading: Icon(Icons.privacy_tip_outlined, color: secondary),
                  title: Text(
                    l10n.privacyPolicyTitle.toUpperCase(),
                    style: GoogleFonts.orbitron(
                      color: secondary,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  trailing: Icon(Icons.chevron_right_rounded, color: secondary),
                  onTap: () {
                    context.push(AppRoutes.privacyPolicy);
                  },
                  contentPadding: EdgeInsets.zero,
                ),
                const Divider(height: 16, thickness: 0.5),
                ListTile(
                  leading: Icon(Icons.description_outlined, color: secondary),
                  title: Text(
                    l10n.tosTitle,
                    style: GoogleFonts.orbitron(
                      color: secondary,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  trailing: Icon(Icons.chevron_right_rounded, color: secondary),
                  onTap: () {
                    context.push(AppRoutes.termsOfService);
                  },
                  contentPadding: EdgeInsets.zero,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
