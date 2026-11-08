import 'dart:async';
import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/l10n/locale_cubit.dart';
import '../../../../core/l10n/relative_time.dart';
import '../../../../core/notifications/app_notifier.dart';
import '../../../../core/platform/battery_optimization.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/services/data_retention_service.dart';
import '../../../../core/services/notification_service.dart';
import '../../../../core/settings/app_settings.dart';
import '../../../../core/settings/app_settings_store.dart';
import '../../../../core/storage/hive_storage_service.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/neon_widgets.dart';
import '../../../../core/theme/prominent_disclosure_dialog.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../app_shell/presentation/pages/onboarding_page.dart';
import '../../../monitoring/domain/entities/background_finding.dart';
import '../../../monitoring/domain/services/background_monitor.dart';
import '../../../performance/domain/services/scheduled_speed_probe.dart';
import '../../../wifi_scan/domain/entities/scan_request.dart';
import '../../../performance/presentation/widgets/plan_speed_sheet.dart';

part 'settings_tiles.dart';
part 'settings_essentials_section.dart';
part 'settings_appearance_section.dart';
part 'settings_scan_behavior_section.dart';
part 'settings_privacy_section.dart';
part 'settings_about_section.dart';

/// Settings page offering appearance, scanning parameters,
/// privacy retention rules, and application legal details.
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final AppSettingsStore _store = getIt<AppSettingsStore>();

  void _update(AppSettings settings) {
    setState(() => _store.update(settings));
  }

  @override
  Widget build(BuildContext context) {
    final settings = _store.value;
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          _SettingsEssentialsSection(settings: settings, onUpdate: _update),
          const SizedBox(height: 24),
          _SettingsAppearanceSection(settings: settings, onUpdate: _update),
          const SizedBox(height: 24),
          _SettingsPrivacySection(settings: settings, onUpdate: _update),
          const SizedBox(height: 16),
          // Scan parameters, deep scan, port timeouts: real settings, but
          // ones a newcomer should never have to read past.
          Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: const EdgeInsets.symmetric(horizontal: 4),
              childrenPadding: const EdgeInsets.only(top: 8),
              leading: const Icon(Icons.tune_rounded),
              title: Text(l10n.settingsAdvanced),
              subtitle: Text(l10n.settingsAdvancedSubtitle),
              children: [
                _SettingsScanBehaviorSection(
                  settings: settings,
                  onUpdate: _update,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const _SettingsAboutSection(),
        ],
      ),
    );
  }
}
