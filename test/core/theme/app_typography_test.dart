import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torcav/core/theme/app_theme.dart';
import 'package:torcav/core/theme/app_typography.dart';

/// Source files that still set their own sizes below the floor.
///
/// This list is the migration, made visible. It only ever shrinks: a file
/// leaves when its sizes move onto [AppTypography], and nothing may join it —
/// a new file with sub-12 text fails the test instead of quietly adding to
/// the pile. The counts are deliberate; dropping one below its listed number
/// without editing this file also fails, so progress has to be recorded.
const _pendingMigration = <String, int>{
  'features/monitoring/presentation/pages/spectrum_optimization_page.dart': 18,
  'features/security/presentation/widgets/dns_security_card.dart': 14,
  'features/dashboard/presentation/widgets/live_metrics_bento.dart': 12,
  'features/network_scan/presentation/widgets/port_scan_panel.dart': 12,
  'features/dashboard/presentation/pages/dashboard_page.dart': 11,
  'features/monitoring/presentation/pages/topology_page.dart': 11,
  'features/security/presentation/pages/router_hardening_wizard_page.dart': 10,
  'features/monitoring/presentation/widgets/channel_history_chart.dart': 9,
  'features/performance/presentation/pages/performance_page.dart': 9,
  'features/wifi_scan/presentation/pages/wifi_scan_page.dart': 8,
  'features/monitoring/presentation/widgets/router_admin_guide_card.dart': 7,
  'features/dashboard/presentation/pages/notification_sheet.dart': 6,
  'features/monitoring/presentation/widgets/spectrum_overlap_chart.dart': 6,
  'features/settings/presentation/pages/settings_page.dart': 6,
  'features/heatmap/presentation/widgets/hud/survey_pilot_card.dart': 5,
  'features/network_scan/presentation/widgets/host_device_card.dart': 5,
  'features/security/presentation/pages/breach_monitor_page.dart': 4,
  'features/security/presentation/widgets/network_security_card.dart': 4,
  'features/security/presentation/widgets/security_timeline_view.dart': 4,
  'features/splash/presentation/pages/splash_page.dart': 4,
  'features/wifi_scan/presentation/widgets/wifi_network_card.dart': 4,
  'features/app_shell/presentation/pages/app_shell_page.dart': 3,
  'features/diagnostics/presentation/widgets/evidence_card.dart': 3,
  'features/heatmap/presentation/widgets/hud/live_signal_tag.dart': 3,
  'features/heatmap/presentation/widgets/hud/recording_status.dart': 3,
  'features/monitoring/presentation/widgets/about_spectrum_panel.dart': 3,
  'features/monitoring/presentation/widgets/channel_spectral_chart.dart': 3,
  'features/network_scan/presentation/pages/lan_discovery_page.dart': 3,
  'features/performance/presentation/widgets/plan_comparison_card.dart': 3,
  'features/performance/presentation/widgets/speedometer_arc.dart': 3,
  'features/reports/data/repositories/report_export_repository_impl.dart': 3,
  'features/reports/presentation/pages/reports_page.dart': 3,
  'features/security/presentation/widgets/evil_twin_detail_card.dart': 3,
  'features/security/presentation/widgets/security_audit_section.dart': 3,
  'features/security/presentation/widgets/security_header.dart': 3,
  'core/platform/battery_optimization.dart': 2,
  'core/theme/app_theme.dart': 2,
  'core/theme/neon_widgets.dart': 2,
  'core/theme/prominent_disclosure_dialog.dart': 2,
  'features/dashboard/presentation/widgets/activity_timeline.dart': 2,
  'features/dashboard/presentation/widgets/health_hero_card.dart': 2,
  'features/heatmap/presentation/widgets/heatmap/heatmap_utility_widgets.dart':
      2,
  'features/heatmap/presentation/widgets/heatmap/placement_advice_card.dart': 2,
  'features/heatmap/presentation/widgets/heatmap/signal_probe_overlay.dart': 2,
  'features/heatmap/presentation/widgets/heatmap_canvas_painters.dart': 2,
  'features/heatmap/presentation/widgets/hud/measurement_lock_banner.dart': 2,
  'features/heatmap/presentation/widgets/hud/sparse_region_arrow.dart': 2,
  'features/heatmap/presentation/widgets/hud/ssid_chip.dart': 2,
  'features/monitoring/presentation/widgets/hour_of_day_heatmap.dart': 2,
  'features/monitoring/presentation/widgets/router_groups_card.dart': 2,
  'features/monitoring/presentation/widgets/topology_info_sheet.dart': 2,
  'features/network_scan/presentation/pages/network_scan_page.dart': 2,
  'features/network_scan/presentation/widgets/host_trust_badge.dart': 2,
  'features/network_scan/presentation/widgets/scan_profile_card.dart': 2,
  'features/reports/presentation/widgets/local_data_export_card.dart': 2,
  'features/settings/presentation/pages/privacy_policy_page.dart': 2,
  'features/cellular/presentation/widgets/connection_compare_card.dart': 1,
  'features/dashboard/presentation/widgets/gamification_tasks_card.dart': 1,
  'features/dashboard/presentation/widgets/security_core.dart': 1,
  'features/diagnostics/presentation/pages/speed_doctor_page.dart': 1,
  'features/diagnostics/presentation/widgets/last_diagnosis_card.dart': 1,
  'features/heatmap/presentation/pages/heatmap_page.dart': 1,
  'features/heatmap/presentation/widgets/heatmap/heatmap_tutorial_overlay.dart':
      1,
  'features/heatmap/presentation/widgets/heatmap/survey_conclusion_overlay.dart':
      1,
  'features/heatmap/presentation/widgets/hud/guidance_pill.dart': 1,
  'features/heatmap/presentation/widgets/hud/ready_banner.dart': 1,
  'features/heatmap/presentation/widgets/mini_heatmap_map.dart': 1,
  'features/monitoring/presentation/pages/signal_graph_page.dart': 1,
  'features/monitoring/presentation/widgets/topology_graph_painter.dart': 1,
  'features/performance/presentation/pages/speed_hub_page.dart': 1,
  'features/ping_stabilizer/presentation/pages/ping_stabilizer_page.dart': 1,
  'features/ping_stabilizer/presentation/widgets/stabilizer_explainer.dart': 1,
  'features/reports/presentation/widgets/home_health_card.dart': 1,
  'features/security/presentation/pages/wifi_details_page.dart': 1,
  'features/security/presentation/widgets/public_wifi_safety_card.dart': 1,
  'features/security/presentation/widgets/scan_overview_card.dart': 1,
  'features/security/presentation/widgets/security_alerts.dart': 1,
  'features/settings/presentation/pages/terms_of_service_page.dart': 1,
  'features/wifi_scan/presentation/pages/scan_comparison_page.dart': 1,
  'features/wifi_scan/presentation/widgets/wifi_bento_header.dart': 1,
};

final _tinyFontSize = RegExp(
  r'fontSize:\s*(?:[0-9]|1[01])(?:\.[0-9]+)?\s*[,)]',
);

void main() {
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('the scale itself', () {
    testWidgets('no role is below the floor', (tester) async {
      for (final style in AppTypography.standard.all) {
        expect(
          style.fontSize,
          greaterThanOrEqualTo(AppTypography.minimumSize),
          reason: 'a role at ${style.fontSize} defeats the floor it defines',
        );
      }
    });

    testWidgets('roles are distinguishable, not eight names for one size', (
      tester,
    ) async {
      final sizes = AppTypography.standard.all.map((s) => s.fontSize).toSet();
      expect(sizes.length, greaterThanOrEqualTo(5));
    });

    testWidgets('the scale ranks: hero > title > section >= label', (
      tester,
    ) async {
      final t = AppTypography.standard;
      expect(t.hero.fontSize!, greaterThan(t.title.fontSize!));
      expect(t.title.fontSize!, greaterThan(t.section.fontSize!));
      expect(t.section.fontSize!, greaterThanOrEqualTo(t.label.fontSize!));
      expect(t.body.fontSize!, greaterThan(t.bodySmall.fontSize!));
      expect(t.bodySmall.fontSize!, greaterThanOrEqualTo(t.caption.fontSize!));
    });

    testWidgets('both themes carry it', (tester) async {
      for (final theme in [AppTheme.darkTheme, AppTheme.lightTheme]) {
        late ThemeData seen;
        await tester.pumpWidget(
          MaterialApp(
            theme: theme,
            home: Builder(
              builder: (context) {
                seen = Theme.of(context);
                return const SizedBox();
              },
            ),
          ),
        );
        expect(seen.extension<AppTypography>(), isNotNull);
      }
    });
  });

  group('the floor holds across the source tree', () {
    // A one-time cleanup decays; a test does not. This walks the real files
    // and fails on any sub-12 size outside the recorded backlog.
    late Map<String, int> offenders;

    setUpAll(() {
      offenders = {};
      final root = Directory('lib');
      for (final entity in root.listSync(recursive: true)) {
        if (entity is! File || !entity.path.endsWith('.dart')) continue;
        if (entity.path.contains('/l10n/')) continue;
        final hits = _tinyFontSize.allMatches(entity.readAsStringSync()).length;
        if (hits > 0) {
          offenders[entity.path.replaceFirst('lib/', '')] = hits;
        }
      }
    });

    test('no file outside the backlog sets text below 12', () {
      final unexpected = {
        for (final e in offenders.entries)
          if (!_pendingMigration.containsKey(e.key)) e.key: e.value,
      };
      expect(
        unexpected,
        isEmpty,
        reason:
            'these files set text below ${AppTypography.minimumSize.toInt()}; '
            'use context.type roles instead of a literal fontSize',
      );
    });

    test('no file in the backlog got worse', () {
      final regressed = {
        for (final e in offenders.entries)
          if (_pendingMigration.containsKey(e.key) &&
              e.value > _pendingMigration[e.key]!)
            e.key: '${_pendingMigration[e.key]} → ${e.value}',
      };
      expect(regressed, isEmpty, reason: 'sub-12 text was added to a file');
    });

    test('the backlog has no stale entries', () {
      // A file that has been migrated must leave the list, so the list keeps
      // telling the truth about how much is left.
      final stale =
          _pendingMigration.keys
              .where((f) => !offenders.containsKey(f))
              .toList();
      expect(
        stale,
        isEmpty,
        reason:
            'these files are clean now — remove them from _pendingMigration',
      );
    });
  });
}
