part of 'settings_page.dart';

// ── Your data, and the documents about it ───────────────────────────

class _SettingsPrivacySection extends StatelessWidget {
  final AppSettings settings;
  final ValueChanged<AppSettings> onUpdate;

  const _SettingsPrivacySection({
    required this.settings,
    required this.onUpdate,
  });

  static const _choices = [30, 90, 365];

  /// One answer for scans, speed tests and events. Installs that set them
  /// apart earlier see the range until they pick again.
  String _retention(AppLocalizations l10n) {
    final days = [
      settings.scanHistoryRetentionDays,
      settings.speedTestRetentionDays,
      settings.securityEventRetentionDays,
    ]..sort();
    return days.first == days.last
        ? l10n.daysCount(days.first)
        : '${days.first}–${l10n.daysCount(days.last)}';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionTitle(l10n.privacyAndDataLabel),
        _ValueRow(
          title: l10n.dataRetentionLabel,
          value: _retention(l10n),
          onTap: () => _pickRetention(context),
        ),
        _ValueRow(
          title: l10n.privacyPolicyTitle,
          onTap: () => context.push(AppRoutes.privacyPolicy),
        ),
        _ValueRow(
          title: l10n.tosTitle,
          onTap: () => context.push(AppRoutes.termsOfService),
        ),
        _ValueRow(
          title: l10n.replayOnboardingLabel,
          onTap: () => unawaited(_replayOnboarding(context)),
        ),
        _ValueRow(
          title: l10n.wipeAllDataLabel,
          onTap: () => unawaited(_confirmWipeAll(context)),
        ),
      ],
    );
  }

  void _pickRetention(BuildContext context) {
    final l10n = context.l10n;
    final current = {
      settings.scanHistoryRetentionDays,
      settings.speedTestRetentionDays,
      settings.securityEventRetentionDays,
    };
    unawaited(
      showPlainSheet<void>(
        context,
        title: l10n.dataRetentionLabel,
        message: l10n.dataRetentionBody,
        children:
            (sheet) => [
              for (final days in _choices)
                _ChoiceRow(
                  title: l10n.daysCount(days),
                  selected: current.length == 1 && current.first == days,
                  onTap: () {
                    onUpdate(
                      settings.copyWith(
                        scanHistoryRetentionDays: days,
                        speedTestRetentionDays: days,
                        securityEventRetentionDays: days,
                      ),
                    );
                    Navigator.pop(sheet);
                  },
                ),
            ],
      ),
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
            title: Text(context.l10n.wipeAllDialogTitle),
            content: Text(context.l10n.wipeAllDialogBody),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(context.l10n.cancel),
              ),
              TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: Theme.of(ctx).colorScheme.error,
                ),
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(context.l10n.wipeAllAction),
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
