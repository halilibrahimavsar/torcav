part of 'settings_page.dart';

// ── Essentials ──────────────────────────────────────────────────────
//
// What a newcomer may actually want: protection while the app is closed and
// the plan speed the paying-vs-getting comparison rests on. Everything else
// is further down or under "Advanced".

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

  Future<void> _setProbe(bool on) async {
    onUpdate(settings.copyWith(scheduledSpeedTestEnabled: on));
    final probe = getIt<ScheduledSpeedProbe>();
    await (on ? probe.start() : probe.stop());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final plan = settings.planDownloadMbps;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PlainSwitchRow(
          title: l10n.backgroundMonitoringLabel,
          subtitle: l10n.backgroundMonitoringDesc,
          value: settings.backgroundMonitoringEnabled,
          divider: !settings.backgroundMonitoringEnabled,
          onChanged:
              (value) => BackgroundWatchEnabler.setEnabled(context, value),
        ),
        if (settings.backgroundMonitoringEnabled)
          const _BackgroundWatchStatus(),
        PlainSwitchRow(
          title: l10n.scheduledSpeedTestLabel,
          subtitle: l10n.scheduledSpeedTestDesc,
          value: settings.scheduledSpeedTestEnabled,
          onChanged: (value) => unawaited(_setProbe(value)),
        ),
        _ValueRow(
          title: l10n.settingsPlanSpeed,
          value:
              plan == null
                  ? l10n.settingsPlanSpeedNotSet
                  : '${plan.fixed(plan % 1 == 0 ? 0 : 1)} Mbps',
          onTap: () => unawaited(_editPlanSpeed(context)),
        ),
      ],
    );
  }
}

/// Under the background-monitoring switch: when the check last ran, the
/// phone's battery restriction while there is one, and the access-point layer
/// in builds that may ask for location "all the time".
class _BackgroundWatchStatus extends StatefulWidget {
  const _BackgroundWatchStatus();

  @override
  State<_BackgroundWatchStatus> createState() => _BackgroundWatchStatusState();
}

class _BackgroundWatchStatusState extends State<_BackgroundWatchStatus>
    with WidgetsBindingObserver {
  late Future<BackgroundMonitorStatus> _status;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _status = getIt<BackgroundMonitor>().status();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Back from the phone's settings, where the restriction may be gone.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _reload();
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
        return Container(
          padding: const EdgeInsets.only(bottom: 14),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: scheme.outlineVariant)),
          ),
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
              if (status.batteryRestricted) ...[
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        l10n.bgBatteryHint,
                        style: context.type.caption.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () => unawaited(openAppSettings()),
                      child: Text(l10n.bgBatteryOpen),
                    ),
                  ],
                ),
              ],
              if (status.accessPointWatchAvailable) ...[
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
