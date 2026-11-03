import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:torcav/core/theme/app_typography.dart';
import 'package:torcav/core/di/injection.dart';
import 'package:torcav/core/extensions/notification_context_extensions.dart';
import 'package:torcav/core/l10n/app_localizations.dart';
import 'package:torcav/core/router/launch_routes.dart';
import 'package:torcav/core/router/routes.dart';
import 'package:torcav/core/storage/app_database.dart';
import 'package:torcav/core/storage/hive_storage_service.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/neon_widgets.dart';
import '../../../dashboard/presentation/pages/dashboard_page.dart';
import '../../../network_scan/presentation/pages/lan_discovery_page.dart';
import '../../../wifi_scan/presentation/pages/wifi_scan_page.dart';
import 'operations_hub_page.dart';
import 'tab_scroll_inset.dart';

/// Root shell: simplified 3-tab navigation with neon bottom bar.
///
/// Tabs:  Dashboard │ Discovery │ Operations
/// Secondary features (Security, Reports, Settings) are consolidated
/// into the Operations hub.
class AppShellPage extends StatefulWidget {
  final StatefulNavigationShell? navigationShell;

  const AppShellPage({super.key, this.navigationShell});

  @override
  State<AppShellPage> createState() => _AppShellPageState();
}

class _AppShellPageState extends State<AppShellPage> with RestorationMixin {
  final _index = RestorableInt(0);
  final PageController _pageController = PageController();

  @override
  String get restorationId => 'app_shell';

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    registerForRestoration(_index, 'app_shell_tab');
  }

  @override
  void initState() {
    super.initState();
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
    if (getIt.isRegistered<LaunchRoutes>()) getIt<LaunchRoutes>().detach();
    _pageController.dispose();
    _index.dispose();
    super.dispose();
  }

  void _onTabSelected(int index) {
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
              const DiscoveryTabPage(),
              const OperationsHubPage(),
            ],
          ),
      extendBody: true,
      bottomNavigationBar: _NeonBottomBar(
        currentIndex: currentIndex,
        onTap: _onTabSelected,
        items: [
          _NeonBarItem(
            icon: Icons.grid_view_outlined,
            selectedIcon: Icons.grid_view_rounded,
            label: l10n.navDashboard,
          ),
          _NeonBarItem(
            icon: Icons.radar_outlined,
            selectedIcon: Icons.radar_rounded,
            label: l10n.navDiscovery,
          ),
          _NeonBarItem(
            icon: Icons.hub_outlined,
            selectedIcon: Icons.hub_rounded,
            label: l10n.navOperations,
          ),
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
      case 'profile':
        context.push(AppRoutes.profile);
      case 'ping_stabilizer':
        context.push(AppRoutes.pingStabilizer);
      case 'router-hardening':
        context.push(AppRoutes.routerHardening);
      default:
        assert(false, 'Unhandled navigation destination: $destination');
    }
  }
}

// ── Discovery Tab (Wi-Fi + LAN combined) ──────────────────────────────

class DiscoveryTabPage extends StatefulWidget {
  const DiscoveryTabPage({super.key, this.showLan = false});

  /// Opens (or switches to) the LAN "who's connected" tab — used by the
  /// launcher shortcut.
  final bool showLan;

  @override
  State<DiscoveryTabPage> createState() => _DiscoveryTabPageState();
}

class _DiscoveryTabPageState extends State<DiscoveryTabPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 2,
      vsync: this,
      initialIndex: widget.showLan ? 1 : 0,
    );
  }

  @override
  void didUpdateWidget(DiscoveryTabPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    // The shell keeps this page alive, so a later shortcut arrives as an
    // update rather than a fresh page. Only the transition counts: any
    // other rebuild must not yank the user off the tab they chose.
    if (widget.showLan && !oldWidget.showLan) _tabController.animateTo(1);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: NeonText(
          l10n.navDiscovery,
          style: GoogleFonts.outfit(
            color: Theme.of(context).colorScheme.primary,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          glowRadius: 8,
        ),
        actions: const [],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            height: 40,
            decoration: BoxDecoration(
              color: Theme.of(
                context,
              ).colorScheme.surfaceContainer.withValues(alpha: 0.9),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.1),
              ),
            ),
            child: TabBar(
              controller: _tabController,
              indicatorSize: TabBarIndicatorSize.tab,
              indicatorPadding: const EdgeInsets.all(4),
              indicator: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.2),
                    Theme.of(
                      context,
                    ).colorScheme.primary.withValues(alpha: 0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: Theme.of(
                    context,
                  ).colorScheme.primary.withValues(alpha: 0.4),
                ),
              ),
              dividerColor: Colors.transparent,
              labelColor: Theme.of(context).colorScheme.primary,
              unselectedLabelColor:
                  Theme.of(context).colorScheme.onSurfaceVariant,
              labelStyle: context.type.label.copyWith(
                fontWeight: FontWeight.bold,
              ),
              unselectedLabelStyle: context.type.label,
              tabs: [
                Tab(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.wifi_rounded, size: 16),
                      const SizedBox(width: 6),
                      Text(l10n.navWifi),
                    ],
                  ),
                ),
                Tab(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.device_hub_rounded, size: 16),
                      const SizedBox(width: 6),
                      Text(l10n.navLan),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [WifiScanPage(), LanDiscoveryPage()],
      ),
    );
  }
}

// ── Bottom Bar ───────────────────────────────────────────────────────
//
// Docked, full width, on the card surface with a hairline above it. The
// selected tab gets a soft pill behind its icon — no glow, no floating
// glass, no sliding shuttle.

class _NeonBarItem {
  final IconData icon;
  final IconData selectedIcon;
  final String label;

  const _NeonBarItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
  });
}

class _NeonBottomBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<_NeonBarItem> items;

  const _NeonBottomBar({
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
        height: TabScrollInset.barHeight - 16,
        child: Row(
          children: List.generate(items.length, (index) {
            final item = items[index];
            final isSelected = currentIndex == index;
            return Expanded(
              child: _NeonBarButton(
                icon: isSelected ? item.selectedIcon : item.icon,
                label: item.label,
                isSelected: isSelected,
                onTap: () => onTap(index),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _NeonBarButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NeonBarButton({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = isSelected ? scheme.primary : scheme.onSurfaceVariant;

    return Semantics(
      label: label,
      selected: isSelected,
      button: true,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 56,
              height: 32,
              decoration: BoxDecoration(
                color: isSelected ? scheme.primaryContainer : null,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.type.label.copyWith(
                color: color,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
