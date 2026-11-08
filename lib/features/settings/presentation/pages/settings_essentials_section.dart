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
              final store = getIt<AppSettingsStore>();
              final monitor = getIt<BackgroundMonitor>();
              onUpdate(
                store.value.copyWith(backgroundMonitoringEnabled: value),
              );
              if (!value) {
                await monitor.stop();
                return;
              }
              final notifWarning = l10n.backgroundMonitoringNotifWarning;
              final startFailed = l10n.bgStartFailed;
              final granted =
                  await getIt<NotificationService>()
                      .requestAndroidNotificationPermission();
              if (!granted) AppNotifier.warning(notifWarning);
              if (context.mounted) {
                await BatteryOptimization.ensureExemption(context);
              }
              // A switch that reads "on" over a watch that was never
              // scheduled is the worst outcome; undo it and say so.
              if (!await monitor.start()) {
                onUpdate(
                  store.value.copyWith(backgroundMonitoringEnabled: false),
                );
                AppNotifier.warning(startFailed);
              }
            },
          ),
          if (settings.backgroundMonitoringEnabled)
            const _BackgroundWatchStatus(),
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

/// Under the background-monitoring switch: when the check last ran, and the
/// optional access-point layer that needs location "all the time".
class _BackgroundWatchStatus extends StatefulWidget {
  const _BackgroundWatchStatus();

  @override
  State<_BackgroundWatchStatus> createState() => _BackgroundWatchStatusState();
}

class _BackgroundWatchStatusState extends State<_BackgroundWatchStatus> {
  late Future<BackgroundMonitorStatus> _status;

  @override
  void initState() {
    super.initState();
    _status = getIt<BackgroundMonitor>().status();
  }

  void _reload() {
    if (!mounted) return;
    setState(() => _status = getIt<BackgroundMonitor>().status());
  }

  Future<void> _enableAccessPointWatch() async {
    final l10n = context.l10n;
    final proceed =
        await showDialog<bool>(
          context: context,
          builder:
              (ctx) => ProminentDisclosureDialog(
                icon: Icons.location_on_rounded,
                title: l10n.apWatchDisclosureTitle,
                description: l10n.apWatchDisclosureDesc,
                privacyPoints: [
                  l10n.apWatchSettingsHint,
                  l10n.consentNoTracking,
                ],
                actionLabel: l10n.continueLabel,
                onAccept: () => Navigator.of(ctx).pop(true),
                onCancel: () => Navigator.of(ctx).pop(false),
              ),
        ) ??
        false;
    if (!proceed) return;

    // Android asks for "all the time" only after the foreground grant.
    var foreground = await Permission.location.status;
    if (!foreground.isGranted) foreground = await Permission.location.request();
    if (foreground.isGranted) {
      final always = await Permission.locationAlways.request();
      if (always.isPermanentlyDenied) await openAppSettings();
    } else if (foreground.isPermanentlyDenied) {
      await openAppSettings();
    }
    // Re-schedule so the next run (and the immediate prime run) uses it.
    await getIt<BackgroundMonitor>().start();
    _reload();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;

    return FutureBuilder<BackgroundMonitorStatus>(
      future: _status,
      builder: (context, snapshot) {
        final status = snapshot.data ?? BackgroundMonitorStatus.unknown;
        final lastRun = status.lastRunAt;
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                lastRun == null
                    ? l10n.bgNeverRan
                    : l10n.bgLastCheck(RelativeTime.format(l10n, lastRun)),
                style: context.type.caption.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              if (Platform.isAndroid) ...[
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      status.accessPointWatch
                          ? Icons.check_circle_outline_rounded
                          : Icons.router_outlined,
                      size: 20,
                      color:
                          status.accessPointWatch
                              ? scheme.primary
                              : scheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.apWatchTitle,
                            style: context.type.section.copyWith(
                              color: scheme.onSurface,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            status.accessPointWatch
                                ? l10n.apWatchOn
                                : l10n.apWatchOff,
                            style: context.type.caption.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (!status.accessPointWatch)
                      TextButton(
                        onPressed: _enableAccessPointWatch,
                        child: Text(l10n.apWatchGrant),
                      ),
                  ],
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
