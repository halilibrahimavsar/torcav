import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:torcav/core/theme/app_typography.dart';
import 'package:torcav/core/di/injection.dart';
import 'package:torcav/core/extensions/notification_context_extensions.dart';
import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/core/router/launch_routes.dart';
import 'package:torcav/core/router/routes.dart';
import 'package:torcav/core/storage/app_database.dart';
import 'package:torcav/core/storage/hive_storage_service.dart';

import '../../../dashboard/presentation/pages/dashboard_page.dart';
import '../../../monitoring/domain/services/background_findings_importer.dart';
import '../../../performance/domain/services/scheduled_probe_importer.dart';
import '../../../network_scan/presentation/pages/devices_page.dart';
import '../../../network_scan/presentation/pages/lan_discovery_page.dart';
import '../../../wifi_scan/presentation/pages/wifi_scan_page.dart';
import '../widgets/tab_branch_container.dart';
import 'solve_page.dart';
import 'tab_scroll_inset.dart';

/// Root shell: three tabs, each answering one question.
///
/// Tabs:  Status │ Devices │ Solve
/// "How am I doing?", "who is on my Wi-Fi?", "what happened?". Settings sit
/// behind the gear on the Status tab.
class AppShellPage extends StatefulWidget {
  final StatefulNavigationShell? navigationShell;

  const AppShellPage({super.key, this.navigationShell});

  @override
  State<AppShellPage> createState() => _AppShellPageState();
}

class _AppShellPageState extends State<AppShellPage> with RestorationMixin {
  final _index = RestorableInt(0);
  final PageController _pageController = PageController();
  AppLifecycleListener? _lifecycle;

  @override
  String get restorationId => 'app_shell';

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    registerForRestoration(_index, 'app_shell_tab');
  }

  @override
  void initState() {
    super.initState();
    // Workers keep measuring while the app sits in the background; import
    // their results whenever it comes back, not only at a cold start —
    // Android may keep the process alive for days.
    _lifecycle = AppLifecycleListener(onResume: _importBackgroundResults);
    // If the database had to be auto-healed on boot, surface a one-time
    // notice to the user. The flag is set by [AppDatabase._open].
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showHealNoticeIfAny();
      if (getIt.isRegistered<LaunchRoutes>()) {
        getIt<LaunchRoutes>().attach(_openLaunchRoute);
      }
    });
  }

  /// Launcher shortcut targets: shell tabs are switched to, everything else
  /// is pushed so Back returns to where the user was.
  void _openLaunchRoute(String route) {
    if (!mounted) return;
    final router = GoRouter.of(context);
    if (route.startsWith(AppRoutes.discovery)) {
      router.go(route);
    } else {
      router.push(route);
    }
  }

  void _importBackgroundResults() {
    if (getIt.isRegistered<ScheduledProbeImporter>()) {
      getIt<ScheduledProbeImporter>().importPending();
    }
    if (getIt.isRegistered<BackgroundFindingsImporter>()) {
      getIt<BackgroundFindingsImporter>().importPending();
    }
  }

  Future<void> _showHealNoticeIfAny() async {
    if (HiveStorageService.isEphemeral) {
      context.showWarning(AppLocalizations.of(context)!.storageEphemeralNotice);
      return;
    }
    final hive = getIt<HiveStorageService>();
    final healedAt = hive.get<String>(AppDatabase.healedFlagKey);
    if (healedAt == null || !mounted) return;
    await hive.delete(AppDatabase.healedFlagKey);
    if (!mounted) return;
    context.showWarning(AppLocalizations.of(context)!.dbHealedNotice);
  }

  @override
  void dispose() {
    _lifecycle?.dispose();
    if (getIt.isRegistered<LaunchRoutes>()) getIt<LaunchRoutes>().detach();
    _pageController.dispose();
    _index.dispose();
    super.dispose();
  }

  void _onTabSelected(int index) {
    final current = widget.navigationShell?.currentIndex ?? _index.value;
    if (index != current) HapticFeedback.selectionClick();
    if (widget.navigationShell != null) {
      widget.navigationShell!.goBranch(
        index,
        initialLocation: index == widget.navigationShell!.currentIndex,
      );
    } else {
      setState(() => _index.value = index);
      _pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final currentIndex = widget.navigationShell?.currentIndex ?? _index.value;

    return PopScope(
      // Back on Devices or Solve returns to Status; only Status leaves the
      // app. A back *gesture* is previewed by [TabBranchContainer].
      canPop: currentIndex == TabBranchContainer.homeIndex,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _onTabSelected(TabBranchContainer.homeIndex);
      },
      child: _scaffold(context, l10n, currentIndex),
    );
  }

  Widget _scaffold(
    BuildContext context,
    AppLocalizations l10n,
    int currentIndex,
  ) {
    return Scaffold(
      restorationId: 'app_shell_scaffold',
      backgroundColor: Colors.transparent,
      body:
          widget.navigationShell ??
          PageView(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              DashboardPage(onNavigate: _navigateTo),
              const DevicesPage(),
              const SolvePage(),
            ],
          ),
      extendBody: true,
      bottomNavigationBar: _BottomBar(
        currentIndex: currentIndex,
        onTap: _onTabSelected,
        items: [
          _BarItem(icon: Icons.wifi_rounded, label: l10n.navDashboard),
          _BarItem(icon: Icons.devices_rounded, label: l10n.navDiscovery),
          _BarItem(icon: Icons.build_outlined, label: l10n.navOperations),
        ],
      ),
    );
  }

  void _navigateTo(String destination) {
    switch (destination) {
      case 'dashboard':
        _onTabSelected(0);
      case 'wifi':
      case 'lan':
        _onTabSelected(1);
      case 'operations':
        _onTabSelected(2);
      case 'monitor/topology':
        _onTabSelected(1);
      case 'monitor/channels':
      case 'monitor/signal':
        context.push(AppRoutes.spectrum);
      case 'performance':
        context.push(AppRoutes.speedHub);
      case 'heatmap':
        context.push(AppRoutes.heatmap);
      case 'security':
        context.push(AppRoutes.security);
      case 'reports':
        context.push(AppRoutes.reports);
      case 'settings':
        context.push(AppRoutes.settings);
      case 'ping_stabilizer':
        context.push(AppRoutes.pingStabilizer);
      case 'router-hardening':
        context.push(AppRoutes.routerHardening);
      default:
        assert(false, 'Unhandled navigation destination: $destination');
    }
  }
}

// ── Tools that reuse a tab-sized view ────────────────────────────────

/// Nearby Wi-Fi networks as a page of its own (Solve → instruments).
class NearbyNetworksPage extends StatelessWidget {
  const NearbyNetworksPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.toolsNearbyNetworks)),
      body: const WifiScanPage(),
    );
  }
}

/// The LAN scan with every control on it (Solve → instruments).
class NetworkMapPage extends StatelessWidget {
  const NetworkMapPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: Text(l10n.toolNetworkMap)),
      body: const LanDiscoveryPage(),
    );
  }
}

// ── Bottom Bar ───────────────────────────────────────────────────────
//
// Docked, full width, on the page's own ground with a hairline above it.
// The chosen tab is simply darker and bolder: no pill, no glow.

class _BarItem {
  final IconData icon;
  final String label;

  const _BarItem({required this.icon, required this.label});
}

class _BottomBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<_BarItem> items;

  const _BottomBar({
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;
    return Container(
      decoration: BoxDecoration(
        color: scheme.surface,
        border: Border(top: BorderSide(color: scheme.outlineVariant)),
      ),
      padding: EdgeInsets.only(top: 8, bottom: 8 + bottomInset),
      child: SizedBox(
        height:
            TabScrollInset.barHeight - 16 + TabScrollInset.textGrowth(context),
        child: Row(
          children: [
            for (var i = 0; i < items.length; i++)
              Expanded(
                child: _BarButton(
                  item: items[i],
                  isSelected: currentIndex == i,
                  onTap: () => onTap(i),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _BarButton extends StatelessWidget {
  final _BarItem item;
  final bool isSelected;
  final VoidCallback onTap;

  const _BarButton({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = isSelected ? scheme.onSurface : scheme.onSurfaceVariant;

    return Semantics(
      label: item.label,
      selected: isSelected,
      button: true,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(item.icon, color: color, size: 24),
            const SizedBox(height: 4),
            Text(
              item.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textScaler: MediaQuery.textScalerOf(
                context,
              ).clamp(maxScaleFactor: TabScrollInset.maxLabelScale),
              style: context.type.label.copyWith(
                fontSize: 14,
                color: color,
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
