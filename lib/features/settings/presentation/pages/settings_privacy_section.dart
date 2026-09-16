part of 'settings_page.dart';

// ── Privacy & Data Section ──────────────────────────────────────────

class _SettingsPrivacySection extends StatelessWidget {
  final AppSettings settings;
  final ValueChanged<AppSettings> onUpdate;

  const _SettingsPrivacySection({
    required this.settings,
    required this.onUpdate,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final errorColor = Theme.of(context).colorScheme.error;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StaggeredEntry(
          delay: const Duration(milliseconds: 500),
          child: NeonSectionHeader(
            label: l10n.privacyAndDataLabel,
            icon: Icons.privacy_tip_rounded,
            color: errorColor,
          ),
        ),
        const SizedBox(height: 12),
        StaggeredEntry(
          delay: const Duration(milliseconds: 550),
          child: NeonCard(
            glowColor: errorColor,
            glowIntensity: 0.04,
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                // Data Retention
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text(
                    l10n.dataRetentionLabel,
                    style: context.type.label.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                _NeonSliderTile(
                  label: l10n.scanHistoryRetentionLabel,
                  value: settings.scanHistoryRetentionDays.toDouble(),
                  min: 7,
                  max: 365,
                  divisions: 20,
                  displayValue:
                      settings.scanHistoryRetentionDays == 0
                          ? '∞'
                          : l10n.daysCount(settings.scanHistoryRetentionDays),
                  color: Theme.of(context).colorScheme.primary,
                  onChanged:
                      (v) => onUpdate(
                        settings.copyWith(scanHistoryRetentionDays: v.round()),
                      ),
                ),
                _NeonSliderTile(
                  label: l10n.speedTestsRetentionLabel,
                  value: settings.speedTestRetentionDays.toDouble(),
                  min: 7,
                  max: 365,
                  divisions: 20,
                  displayValue: l10n.daysCount(settings.speedTestRetentionDays),
                  color: Theme.of(context).colorScheme.secondary,
                  onChanged:
                      (v) => onUpdate(
                        settings.copyWith(speedTestRetentionDays: v.round()),
                      ),
                ),
                _NeonSliderTile(
                  label: l10n.securityEventsRetentionLabel,
                  value: settings.securityEventRetentionDays.toDouble(),
                  min: 7,
                  max: 365,
                  divisions: 20,
                  displayValue: l10n.daysCount(
                    settings.securityEventRetentionDays,
                  ),
                  color: errorColor,
                  onChanged:
                      (v) => onUpdate(
                        settings.copyWith(
                          securityEventRetentionDays: v.round(),
                        ),
                      ),
                ),
                Divider(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.1),
                  height: 16,
                ),
                ListTile(
                  leading: _NeonIconCircle(
                    icon: Icons.replay_rounded,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  title: Text(
                    l10n.replayOnboardingLabel,
                    style: GoogleFonts.rajdhani(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    l10n.replayOnboardingDesc,
                    style: GoogleFonts.rajdhani(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  ),
                  trailing: IconButton(
                    icon: Icon(
                      Icons.chevron_right_rounded,
                      color: Theme.of(
                        context,
                      ).colorScheme.primary.withValues(alpha: 0.6),
                    ),
                    onPressed: () => _replayOnboarding(context),
                  ),
                  onTap: () => _replayOnboarding(context),
                  contentPadding: EdgeInsets.zero,
                ),
                Divider(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.1),
                  height: 8,
                ),
                ListTile(
                  leading: _NeonIconCircle(
                    icon: Icons.delete_forever_rounded,
                    color: errorColor,
                  ),
                  title: Text(
                    l10n.wipeAllDataLabel,
                    style: GoogleFonts.rajdhani(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    l10n.wipeAllDataDesc,
                    style: GoogleFonts.rajdhani(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  ),
                  trailing: IconButton(
                    icon: Icon(
                      Icons.chevron_right_rounded,
                      color: errorColor.withValues(alpha: 0.6),
                    ),
                    onPressed: () => _confirmWipeAll(context),
                  ),
                  onTap: () => _confirmWipeAll(context),
                  contentPadding: EdgeInsets.zero,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _replayOnboarding(BuildContext context) async {
    await getIt<HiveStorageService>().save(OnboardingPage.completionKey, false);
    if (!context.mounted) return;
    context.go(AppRoutes.onboarding);
  }

  Future<void> _confirmWipeAll(BuildContext context) async {
    final allDataWipedMsg = context.l10n.allDataWiped;

    final confirmed = await showDialog<bool>(
      context: context,
      builder:
          (ctx) => AlertDialog(
            backgroundColor: Theme.of(ctx).colorScheme.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: Text(
              context.l10n.wipeAllDialogTitle,
              style: GoogleFonts.orbitron(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Theme.of(ctx).colorScheme.error,
              ),
            ),
            content: Text(
              context.l10n.wipeAllDialogBody,
              style: GoogleFonts.rajdhani(fontSize: 14, height: 1.4),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(context.l10n.cancel, style: context.type.label),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(
                  context.l10n.wipeAllAction,
                  style: context.type.label.copyWith(
                    color: Theme.of(ctx).colorScheme.error,
                  ),
                ),
              ),
            ],
          ),
    );

    if (confirmed != true || !context.mounted) return;

    await getIt<DataRetentionService>().wipeAllUserData();

    if (!context.mounted) return;
    AppNotifier.warning(allDataWipedMsg);
  }
}
