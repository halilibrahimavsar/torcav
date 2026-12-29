import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'routes.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/app_shell/presentation/pages/onboarding_page.dart';
import '../../features/app_shell/presentation/pages/app_shell_page.dart';
import '../../features/app_shell/presentation/widgets/tab_branch_container.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/app_shell/presentation/pages/solve_page.dart';
import '../../features/dashboard/presentation/pages/raw_data_page.dart';
import '../../features/network_scan/presentation/pages/devices_page.dart';
import '../../features/security/presentation/pages/dns_test_page.dart';
import '../../features/security/presentation/pages/security_center_page.dart';
import '../../features/security/presentation/pages/router_hardening_wizard_page.dart';
import '../../features/security/presentation/pages/evil_twin_detail_page.dart';
import '../../features/security/presentation/pages/breach_monitor_page.dart';
import '../../features/diagnostics/presentation/pages/speed_doctor_page.dart';
import '../../features/performance/presentation/pages/performance_page.dart';
import '../../features/performance/presentation/pages/provider_report_page.dart';
import '../../features/ping_stabilizer/presentation/pages/ping_stabilizer_page.dart';
import '../../features/monitoring/presentation/pages/spectrum_optimization_page.dart';
import '../../features/heatmap/presentation/pages/heatmap_page.dart';
import '../../features/reports/presentation/pages/reports_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../features/settings/presentation/pages/privacy_policy_page.dart';
import '../../features/settings/presentation/pages/terms_of_service_page.dart';
import '../../features/wifi_share/presentation/pages/wifi_share_page.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);

final GoRouter appRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: AppRoutes.splash,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: AppRoutes.onboarding,
      builder: (context, state) => const OnboardingPage(),
    ),
    StatefulShellRoute(
      builder: (context, state, navigationShell) {
        return AppShellPage(navigationShell: navigationShell);
      },
      // Fades between tabs and turns Back on a tab into "go to Status".
      navigatorContainerBuilder:
          (context, navigationShell, children) => TabBranchContainer(
            navigationShell: navigationShell,
            children: children,
          ),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.dashboard,
              builder:
                  (context, state) => DashboardPage(
                    onNavigate: (dest) {
                      // Direct navigation via routes
                      switch (dest) {
                        case 'wifi':
                        case 'lan':
                        case 'monitor/topology':
                          context.go(AppRoutes.discovery);
                        case 'operations':
                          context.go(AppRoutes.operations);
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
                          break;
                      }
                    },
                  ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.discovery,
              builder: (context, state) => const DevicesPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.operations,
              builder: (context, state) => const SolvePage(),
            ),
          ],
        ),
      ],
    ),
    // Secondary full-screen routes (pushed on top of the shell)
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      path: AppRoutes.security,
      builder: (context, state) => const SecurityCenterPage(),
    ),
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      path: AppRoutes.routerHardening,
      builder: (context, state) => const RouterHardeningWizardPage(),
    ),
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      path: AppRoutes.evilTwinDetail,
      builder: (context, state) {
        final ssid = state.uri.queryParameters['ssid'] ?? '';
        return EvilTwinDetailPage(flaggedSsid: ssid);
      },
    ),
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      path: AppRoutes.breachMonitor,
      builder: (context, state) => const BreachMonitorPage(),
    ),
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      path: AppRoutes.speedHub,
      builder:
          (context, state) => PerformancePage(
            autoStart: state.uri.queryParameters['mode'] == 'test',
          ),
    ),
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      path: AppRoutes.providerReport,
      builder: (context, state) => const ProviderReportPage(),
    ),
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      path: AppRoutes.oneTap,
      builder:
          (context, state) => SpeedDoctorPage(
            autoStart: state.uri.queryParameters['start'] == '1',
          ),
    ),
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      path: AppRoutes.nearbyNetworks,
      builder: (context, state) => const NearbyNetworksPage(),
    ),
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      path: AppRoutes.pingStabilizer,
      builder:
          (context, state) => PingStabilizerPage(
            showDns: state.uri.queryParameters['section'] == 'dns',
          ),
    ),
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      path: AppRoutes.spectrum,
      builder: (context, state) => const SpectrumOptimizationPage(),
    ),
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      path: AppRoutes.heatmap,
      builder: (context, state) => const HeatmapPage(),
    ),
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      path: AppRoutes.reports,
      builder: (context, state) => const ReportsPage(),
    ),
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      path: AppRoutes.wifiShare,
      builder: (context, state) => const WifiSharePage(),
    ),
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      path: AppRoutes.settings,
      builder: (context, state) => const SettingsPage(),
    ),
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      path: AppRoutes.rawData,
      builder: (context, state) => const RawDataPage(),
    ),
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      path: AppRoutes.networkMap,
      builder: (context, state) => const NetworkMapPage(),
    ),
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      path: AppRoutes.dnsTest,
      builder: (context, state) => const DnsTestPage(),
    ),
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      path: AppRoutes.privacyPolicy,
      builder: (context, state) => const PrivacyPolicyPage(),
    ),
    GoRoute(
      parentNavigatorKey: rootNavigatorKey,
      path: AppRoutes.termsOfService,
      builder: (context, state) => const TermsOfServicePage(),
    ),
  ],
);
