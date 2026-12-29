part of 'settings_page.dart';

// ── Advanced: how scans run ─────────────────────────────────────────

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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Backend: a desktop choice (nmcli / iw). Android has one way to
        // scan, so offering the choice there is noise.
        if (!Platform.isAndroid)
          DropdownButtonFormField<WifiBackendPreference>(
            initialValue: settings.defaultBackendPreference,
            decoration: InputDecoration(
              labelText: l10n.settingsBackendPreference,
            ),
            items: [
              for (final backend in WifiBackendPreference.values)
                DropdownMenuItem(
                  value: backend,
                  child: Text(backend.name.toUpperCase()),
                ),
            ],
            onChanged: (value) {
              if (value == null) return;
              onUpdate(settings.copyWith(defaultBackendPreference: value));
            },
          ),
        PlainSwitchRow(
          title: l10n.settingsIncludeHidden,
          subtitle: l10n.settingsIncludeHiddenDesc,
          value: settings.includeHiddenSsids,
          onChanged:
              (value) => onUpdate(settings.copyWith(includeHiddenSsids: value)),
        ),
        PlainSwitchRow(
          title: l10n.settingsAiClassification,
          subtitle: l10n.settingsAiClassificationDesc,
          value: settings.isAiEnabled,
          onChanged: (value) => onUpdate(settings.copyWith(isAiEnabled: value)),
        ),
        PlainSwitchRow(
          title: l10n.settingsStrictSafety,
          subtitle: l10n.settingsStrictSafetyDesc,
          value: settings.strictSafetyMode,
          onChanged:
              (value) => onUpdate(settings.copyWith(strictSafetyMode: value)),
        ),
        PlainSwitchRow(
          title: l10n.autoScanLabel,
          subtitle: l10n.autoScanDesc(settings.scanIntervalSeconds),
          value: settings.autoScanEnabled,
          onChanged:
              (value) => onUpdate(settings.copyWith(autoScanEnabled: value)),
        ),
        _SliderRow(
          title: l10n.settingsMonitoringInterval,
          display: l10n.secondsCount(settings.scanIntervalSeconds),
          value: settings.scanIntervalSeconds,
          min: 2,
          max: 30,
          divisions: 14,
          onChanged:
              (value) =>
                  onUpdate(settings.copyWith(scanIntervalSeconds: value)),
        ),
        PlainSwitchRow(
          title: l10n.deepScanLabel,
          subtitle: l10n.deepScanDesc,
          value: settings.isDeepScanEnabled,
          onChanged: (value) async {
            if (value && !await _confirmDeepScan(context)) return;
            onUpdate(settings.copyWith(isDeepScanEnabled: value));
          },
        ),
        PlainSwitchRow(
          title: l10n.restrictDeepScanPublicLabel,
          subtitle: l10n.restrictDeepScanPublicDesc,
          value: settings.restrictDeepScanOnPublic,
          onChanged:
              (value) =>
                  onUpdate(settings.copyWith(restrictDeepScanOnPublic: value)),
        ),
        _SliderRow(
          title: l10n.settingsDefaultScanPasses,
          display: '${settings.defaultScanPasses}',
          value: settings.defaultScanPasses,
          min: 1,
          max: 6,
          divisions: 5,
          onChanged:
              (value) => onUpdate(settings.copyWith(defaultScanPasses: value)),
        ),
        _SliderRow(
          title: l10n.portScanTimeoutLabel,
          display: l10n.millisecondsCount(settings.portScanTimeoutMs),
          value: settings.portScanTimeoutMs,
          min: 200,
          max: 2000,
          divisions: 18,
          onChanged:
              (value) => onUpdate(settings.copyWith(portScanTimeoutMs: value)),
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
            title: Text(l10n.enableDeepScanTitle),
            content: Text(l10n.enableDeepScanBody),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(l10n.cancel),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(l10n.understandEnable),
              ),
            ],
          ),
    );
    return result ?? false;
  }
}
