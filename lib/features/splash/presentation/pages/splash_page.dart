import 'dart:async';
import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';
import 'package:torcav/core/di/injection.dart';
import 'package:torcav/core/router/routes.dart';
import 'package:torcav/core/services/data_retention_service.dart';
import 'package:torcav/core/storage/hive_storage_service.dart';
import 'package:torcav/features/app_shell/presentation/pages/onboarding_page.dart';
import 'package:torcav/features/monitoring/domain/services/background_monitor.dart';
import 'package:torcav/features/monitoring/domain/services/background_findings_importer.dart';
import 'package:torcav/features/performance/domain/services/scheduled_probe_importer.dart';
import 'package:torcav/features/performance/domain/services/scheduled_speed_probe.dart';
import 'package:torcav/core/settings/app_settings_store.dart';
import 'package:torcav/features/wifi_scan/domain/services/scan_session_store.dart';
import 'package:torcav/core/theme/app_typography.dart';

/// Launch screen: the app's mark, its name and a quiet progress line while
/// the boot tasks run. Nothing here needs reading — the user is waiting to
/// see their network, not the vault's cipher suite.
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  /// Boot tasks that report completion to the progress line.
  static const _taskCount = 4;
  int _tasksDone = 0;

  @override
  void initState() {
    super.initState();
    _runInitSequence();
  }

  void _taskFinished() {
    if (mounted) setState(() => _tasksDone++);
  }

  Future<void> _runInitSequence() async {
    final stopwatch = Stopwatch()..start();

    // ── Run boot tasks in parallel ────────────────────────────────────────
    final store = getIt<ScanSessionStore>();
    final retentionService = getIt<DataRetentionService>();

    await Future.wait([
      store.restore().whenComplete(_taskFinished),
      retentionService.enforceRetention().whenComplete(_taskFinished),
      _resumeBackgroundMonitoring().whenComplete(_taskFinished),
      _importBackgroundResults().whenComplete(_taskFinished),
    ]);

    // Minimum visual duration — just enough to avoid a white-flash on fast devices
    // This is NOT artificial "loading theatre", it's anti-flicker.
    const minVisualMs = 800;
    final elapsed = stopwatch.elapsedMilliseconds;
    if (elapsed < minVisualMs) {
      await Future.delayed(Duration(milliseconds: minVisualMs - elapsed));
    }

    if (!mounted) return;

    // Route the user to onboarding the first time they launch the app; on
    // subsequent runs go straight to the shell. The flag is set by
    // [OnboardingPage._finish].
    final hasOnboarded =
        getIt<HiveStorageService>().get<bool>(OnboardingPage.completionKey) ??
        false;
    if (mounted) {
      context.go(hasOnboarded ? AppRoutes.dashboard : AppRoutes.onboarding);
    }
  }

  /// Re-arms the background monitoring schedule when the user has it
  /// enabled. WorkManager persists across reboots on its own, but this
  /// re-sync also refreshes the tick interval and pushes notification
  /// strings in the current in-app language after a locale change — and it
  /// heals the schedule if the OS or a "cleaner" app wiped it.
  Future<int> _resumeBackgroundMonitoring() async {
    try {
      final enabled =
          getIt<AppSettingsStore>().value.backgroundMonitoringEnabled;
      if (enabled) await getIt<BackgroundMonitor>().start();
    } catch (_) {
      // Best-effort: monitoring resume must never block app boot.
    }
    return 0;
  }

  /// Imports what the background workers collected while the app was
  /// closed — speed-probe results into the encrypted history, connection
  /// findings into the watch log — and heals the probe schedule (same
  /// reasoning as [_resumeBackgroundMonitoring]). The app shell repeats the
  /// import on every return to the foreground.
  Future<int> _importBackgroundResults() async {
    try {
      await Future.wait([
        getIt<ScheduledProbeImporter>().importPending(),
        getIt<BackgroundFindingsImporter>().importPending(),
      ]);
      if (getIt<AppSettingsStore>().value.scheduledSpeedTestEnabled) {
        await getIt<ScheduledSpeedProbe>().start();
      }
    } catch (_) {
      // Best-effort: imports must never block app boot.
    }
    return 0;
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final progress = _tasksDone / _taskCount;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Icon(Icons.wifi_rounded, size: 40, color: scheme.primary),
            ),
            const SizedBox(height: 20),
            Text(
              'Torcav',
              style: context.type.hero.copyWith(color: scheme.onSurface),
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: 140,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 4,
                  semanticsLabel: 'Torcav',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
