part of 'settings_page.dart';

// ── Scan Behavior Section ───────────────────────────────────────────

class _SettingsScanBehaviorSection extends StatelessWidget {
  final AppSettings settings;
  final ValueChanged<AppSettings> onUpdate;

  const _SettingsScanBehaviorSection({
    required this.settings,
    required this.onUpdate,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final tertiary = Theme.of(context).colorScheme.tertiary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StaggeredEntry(
          delay: const Duration(milliseconds: 300),
          child: NeonSectionHeader(
            label: l10n.settingsScanBehavior.toUpperCase(),
            icon: Icons.tune_rounded,
            color: tertiary,
          ),
        ),
        const SizedBox(height: 12),
        StaggeredEntry(
          delay: const Duration(milliseconds: 350),
          child: NeonCard(
            glowColor: tertiary,
            glowIntensity: 0.04,
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                // Passes Slider
                _NeonSliderTile(
                  label: l10n.settingsDefaultScanPasses,
                  value: settings.defaultScanPasses.toDouble(),
                  min: 1,
                  max: 6,
                  divisions: 5,
                  displayValue: '${settings.defaultScanPasses}',
                  color: Theme.of(context).colorScheme.primary,
                  onChanged: (value) {
                    onUpdate(
                      settings.copyWith(defaultScanPasses: value.round()),
                    );
                  },
                ),
                Divider(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.1),
                  height: 24,
                ),
                // Interval Slider
                _NeonSliderTile(
                  label: l10n.settingsMonitoringInterval,
                  value: settings.scanIntervalSeconds.toDouble(),
                  min: 2,
                  max: 30,
                  divisions: 14,
                  displayValue: l10n.secondsCount(settings.scanIntervalSeconds),
                  color: Theme.of(context).colorScheme.secondary,
                  onChanged: (value) {
                    onUpdate(
                      settings.copyWith(scanIntervalSeconds: value.round()),
                    );
                  },
                ),
                Divider(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.1),
                  height: 24,
                ),
                // Backend
                DropdownButtonFormField<WifiBackendPreference>(
                  initialValue: settings.defaultBackendPreference,
                  dropdownColor:
                      Theme.of(context).colorScheme.surfaceContainerHigh,
                  decoration: InputDecoration(
                    labelText: l10n.settingsBackendPreference,
                  ),
                  items:
                      WifiBackendPreference.values
                          .map(
                            (backend) => DropdownMenuItem(
                              value: backend,
                              child: Text(
                                backend.name.toUpperCase(),
                                style: GoogleFonts.rajdhani(
                                  color:
                                      Theme.of(context).colorScheme.onSurface,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                  onChanged: (value) {
                    if (value == null) return;
                    onUpdate(
                      settings.copyWith(defaultBackendPreference: value),
                    );
                  },
                ),
                const SizedBox(height: 8),
                // Hidden SSIDs
                SwitchListTile(
                  value: settings.includeHiddenSsids,
                  activeThumbColor: tertiary,
                  title: Text(
                    l10n.settingsIncludeHidden,
                    style: GoogleFonts.rajdhani(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    l10n.settingsIncludeHiddenDesc,
                    style: GoogleFonts.rajdhani(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  ),
                  onChanged: (value) {
                    onUpdate(settings.copyWith(includeHiddenSsids: value));
                  },
                ),
                // AI Classification
                SwitchListTile(
                  value: settings.isAiEnabled,
                  activeThumbColor: Theme.of(context).colorScheme.primary,
                  title: Text(
                    l10n.settingsAiClassification,
                    style: GoogleFonts.rajdhani(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    l10n.settingsAiClassificationDesc,
                    style: GoogleFonts.rajdhani(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  ),
                  onChanged: (value) {
                    onUpdate(settings.copyWith(isAiEnabled: value));
                  },
                ),
                // Auto-Scan
                SwitchListTile(
                  value: settings.autoScanEnabled,
                  activeThumbColor: Theme.of(context).colorScheme.primary,
                  title: Text(
                    l10n.autoScanLabel,
                    style: GoogleFonts.rajdhani(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    l10n.autoScanDesc(settings.scanIntervalSeconds),
                    style: GoogleFonts.rajdhani(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  ),
                  onChanged: (value) {
                    onUpdate(settings.copyWith(autoScanEnabled: value));
                  },
                ),
                // Safety Mode
                SwitchListTile(
                  value: settings.strictSafetyMode,
                  activeThumbColor: Theme.of(context).colorScheme.error,
                  title: Text(
                    l10n.settingsStrictSafety,
                    style: GoogleFonts.rajdhani(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    l10n.settingsStrictSafetyDesc,
                    style: GoogleFonts.rajdhani(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  ),
                  onChanged: (value) {
                    onUpdate(settings.copyWith(strictSafetyMode: value));
                  },
                ),
                // Deep Scan
                SwitchListTile(
                  value: settings.isDeepScanEnabled,
                  activeThumbColor: Theme.of(context).colorScheme.error,
                  title: Text(
                    l10n.deepScanLabel,
                    style: GoogleFonts.rajdhani(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    l10n.deepScanDesc,
                    style: GoogleFonts.rajdhani(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  ),
                  onChanged: (value) async {
                    if (value) {
                      final confirmed = await _confirmDeepScan(context);
                      if (!confirmed) return;
                    }
                    onUpdate(settings.copyWith(isDeepScanEnabled: value));
                  },
                ),
                // Restrict deep scan on public networks
                SwitchListTile(
                  value: settings.restrictDeepScanOnPublic,
                  activeThumbColor: Theme.of(context).colorScheme.primary,
                  title: Text(
                    l10n.restrictDeepScanPublicLabel,
                    style: GoogleFonts.rajdhani(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    l10n.restrictDeepScanPublicDesc,
                    style: GoogleFonts.rajdhani(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  ),
                  onChanged: (value) {
                    onUpdate(
                      settings.copyWith(restrictDeepScanOnPublic: value),
                    );
                  },
                ),
                // Background monitoring (opt-in)
                SwitchListTile(
                  value: settings.backgroundMonitoringEnabled,
                  activeThumbColor: Theme.of(context).colorScheme.primary,
                  title: Text(
                    l10n.backgroundMonitoringLabel,
                    style: GoogleFonts.rajdhani(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    l10n.backgroundMonitoringDesc,
                    style: GoogleFonts.rajdhani(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  ),
                  onChanged: (value) async {
                    onUpdate(
                      settings.copyWith(backgroundMonitoringEnabled: value),
                    );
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
                    style: GoogleFonts.rajdhani(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    l10n.scheduledSpeedTestDesc,
                    style: GoogleFonts.rajdhani(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontSize: 12,
                    ),
                  ),
                  onChanged: (value) async {
                    onUpdate(
                      settings.copyWith(scheduledSpeedTestEnabled: value),
                    );
                    final probe = getIt<ScheduledSpeedProbe>();
                    if (value) {
                      await probe.start();
                    } else {
                      await probe.stop();
                    }
                  },
                ),
                Divider(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.1),
                  height: 24,
                ),
                // Port scan timeout
                _NeonSliderTile(
                  label: l10n.portScanTimeoutLabel,
                  value: settings.portScanTimeoutMs.toDouble(),
                  min: 200,
                  max: 2000,
                  divisions: 18,
                  displayValue: l10n.millisecondsCount(
                    settings.portScanTimeoutMs,
                  ),
                  color: tertiary,
                  onChanged: (value) {
                    onUpdate(
                      settings.copyWith(portScanTimeoutMs: value.round()),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<bool> _confirmDeepScan(BuildContext context) async {
    final l10n = context.l10n;
    final result = await showDialog<bool>(
      context: context,
      builder:
          (ctx) => AlertDialog(
            backgroundColor: Theme.of(ctx).colorScheme.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: Text(
              l10n.enableDeepScanTitle,
              style: GoogleFonts.orbitron(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Theme.of(ctx).colorScheme.error,
              ),
            ),
            content: Text(
              l10n.enableDeepScanBody,
              style: GoogleFonts.rajdhani(
                color: Theme.of(ctx).colorScheme.onSurface,
                fontSize: 14,
                height: 1.4,
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(
                  l10n.cancel,
                  style: context.type.label.copyWith(
                    color: Theme.of(ctx).colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(
                  l10n.understandEnable,
                  style: context.type.label.copyWith(
                    color: Theme.of(ctx).colorScheme.error,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
    );
    return result ?? false;
  }
}
