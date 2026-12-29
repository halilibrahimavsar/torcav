import 'package:torcav/core/utils/local_number.dart';
import 'dart:async';
import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/l10n/locale_cubit.dart';
import '../../../../core/l10n/relative_time.dart';
import '../../../../core/notifications/app_notifier.dart';
import '../../../../core/router/routes.dart';
import '../../../../core/services/data_retention_service.dart';
import '../../../../core/settings/app_settings.dart';
import '../../../../core/settings/app_settings_store.dart';
import '../../../../core/storage/hive_storage_service.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/prominent_disclosure_dialog.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../../../../core/theme/widgets/plain_row.dart';
import '../../../../core/theme/widgets/plain_sheet.dart';
import '../../../app_shell/presentation/pages/onboarding_page.dart';
import '../../../monitoring/domain/entities/background_finding.dart';
import '../../../monitoring/domain/services/background_monitor.dart';
import '../../../monitoring/presentation/background_watch_enabler.dart';
import '../../../performance/domain/services/scheduled_speed_probe.dart';
import '../../../wifi_scan/domain/entities/scan_request.dart';
import '../../../performance/presentation/widgets/plan_speed_sheet.dart';

part 'settings_tiles.dart';
part 'settings_essentials_section.dart';
part 'settings_appearance_section.dart';
part 'settings_scan_behavior_section.dart';
part 'settings_privacy_section.dart';

/// Settings page offering appearance, scanning parameters,
/// privacy retention rules, and application legal details.
///
/// Follows the store rather than its own taps: the closed-app watch is turned
/// on (and undone) by [BackgroundWatchEnabler], which writes there directly.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final store = getIt<AppSettingsStore>();
    return StreamBuilder<AppSettings>(
      stream: store.changes,
      builder: (context, _) => _buildPage(context, store),
    );
  }

  Widget _buildPage(BuildContext context, AppSettingsStore store) {
    final settings = store.value;
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          24,
          0,
          24,
          32 + MediaQuery.viewPaddingOf(context).bottom,
        ),
        children: [
          _SettingsEssentialsSection(
            settings: settings,
            onUpdate: store.update,
          ),
          const _SettingsAppearanceSection(),
          const SizedBox(height: 28),
          _SettingsPrivacySection(settings: settings, onUpdate: store.update),
          const SizedBox(height: 28),
          // Scan parameters, deep scan, port timeouts: real settings, but
          // ones a newcomer should never have to read past.
          PlainFold(
            title: l10n.settingsAdvanced,
            child: _SettingsScanBehaviorSection(
              settings: settings,
              onUpdate: store.update,
            ),
          ),
        ],
      ),
    );
  }
}
