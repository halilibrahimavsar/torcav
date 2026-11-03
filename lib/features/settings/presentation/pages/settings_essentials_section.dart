part of 'settings_page.dart';

// ── Essentials ──────────────────────────────────────────────────────
//
// The handful of settings a newcomer may actually want, at the top:
// protection while the app is closed, the plan speed the paying-vs-getting
// comparison rests on, and the expert-view switch. Everything else is
// further down or under "Advanced".

class _SettingsEssentialsSection extends StatelessWidget {
  final AppSettings settings;
  final ValueChanged<AppSettings> onUpdate;

  const _SettingsEssentialsSection({
    required this.settings,
    required this.onUpdate,
  });

  Future<void> _editPlanSpeed(BuildContext context) async {
    final mbps = await PlanSpeedSheet.show(
      context,
      current: settings.planDownloadMbps,
    );
    if (mbps != null) onUpdate(settings.copyWith(planDownloadMbps: mbps));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final plan = settings.planDownloadMbps;

    return NeonCard(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        children: [
          // Background monitoring (opt-in)
          SwitchListTile(
            value: settings.backgroundMonitoringEnabled,
            activeThumbColor: Theme.of(context).colorScheme.primary,
            title: Text(
              l10n.backgroundMonitoringLabel,
              style: GoogleFonts.outfit(
                color: Theme.of(context).colorScheme.onSurface,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Text(
              l10n.backgroundMonitoringDesc,
              style: GoogleFonts.outfit(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                fontSize: 12,
              ),
            ),
            onChanged: (value) async {
              onUpdate(settings.copyWith(backgroundMonitoringEnabled: value));
              final monitor = getIt<BackgroundMonitor>();
              if (!value) {
                await monitor.stop();
                return;
              }
              final notifWarning = l10n.backgroundMonitoringNotifWarning;
              final granted =
                  await getIt<NotificationService>()
                      .requestAndroidNotificationPermission();
              if (!granted) AppNotifier.warning(notifWarning);
              if (context.mounted) {
                await BatteryOptimization.ensureExemption(context);
              }
              await monitor.start();
            },
          ),
          // Scheduled background speed probe (opt-in)
          SwitchListTile(
            value: settings.scheduledSpeedTestEnabled,
            activeThumbColor: Theme.of(context).colorScheme.primary,
            title: Text(
              l10n.scheduledSpeedTestLabel,
              style: GoogleFonts.outfit(
                color: Theme.of(context).colorScheme.onSurface,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Text(
              l10n.scheduledSpeedTestDesc,
              style: GoogleFonts.outfit(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                fontSize: 12,
              ),
            ),
            onChanged: (value) async {
              onUpdate(settings.copyWith(scheduledSpeedTestEnabled: value));
              final probe = getIt<ScheduledSpeedProbe>();
              if (value) {
                await probe.start();
              } else {
                await probe.stop();
              }
            },
          ),
          const Divider(indent: 16, endIndent: 16),
          ListTile(
            title: Text(l10n.settingsPlanSpeed),
            subtitle: Text(l10n.settingsPlanSpeedDesc),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  plan == null
                      ? l10n.settingsPlanSpeedNotSet
                      : '${plan.toStringAsFixed(plan % 1 == 0 ? 0 : 1)} Mbps',
                  style: context.type.section.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(Icons.chevron_right_rounded, color: scheme.outline),
              ],
            ),
            onTap: () => _editPlanSpeed(context),
          ),
          const Divider(indent: 16, endIndent: 16),
          SwitchListTile(
            value: settings.isProMode,
            title: Text(l10n.expertViewTitle),
            subtitle: Text(l10n.expertViewSubtitle),
            onChanged: (value) => onUpdate(settings.copyWith(isProMode: value)),
          ),
        ],
      ),
    );
  }
}
