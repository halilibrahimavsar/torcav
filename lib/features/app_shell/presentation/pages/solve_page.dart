import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:torcav/core/router/routes.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/extensions/notification_context_extensions.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/motion/motion.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/widgets/plain_row.dart';
import '../../../heatmap/domain/services/connected_signal_service.dart';
import '../../../monitoring/presentation/pages/signal_graph_page.dart';
import '../../../wifi_scan/domain/services/scan_session_store.dart';
import 'tab_scroll_inset.dart';

/// "What happened?" — the user picks their problem in their own words, not a
/// tool by its name. The instruments are folded away at the bottom for the
/// people who came looking for one.
class SolvePage extends StatefulWidget {
  const SolvePage({super.key});

  @override
  State<SolvePage> createState() => _SolvePageState();
}

class _SolvePageState extends State<SolvePage> {
  bool _toolsOpen = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;

    PlainRow problem(
      IconData icon,
      String title,
      String subtitle,
      VoidCallback onTap,
    ) => PlainRow(
      icon: icon,
      title: title,
      subtitle: subtitle,
      emphasised: true,
      trailing: Icon(
        Icons.chevron_right_rounded,
        color: scheme.onSurfaceVariant,
      ),
      onTap: onTap,
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.fromLTRB(24, 20, 24, TabScrollInset.of(context)),
          children: [
            Semantics(
              header: true,
              child: Text(
                l10n.solveTitle,
                style: context.type.display.copyWith(color: scheme.onSurface),
              ),
            ),
            const SizedBox(height: 20),
            _SlowInternet(onTap: () => context.push(AppRoutes.oneTapNow)),
            const SizedBox(height: 8),
            problem(
              Icons.bed_outlined,
              l10n.solveRoomTitle,
              l10n.solveRoomBody,
              () => context.push(AppRoutes.heatmap),
            ),
            problem(
              Icons.sports_esports_outlined,
              l10n.solveLagTitle,
              l10n.solveLagBody,
              () => context.push(AppRoutes.pingStabilizer),
            ),
            problem(
              Icons.person_search_outlined,
              l10n.solveStrangerTitle,
              l10n.solveStrangerBody,
              () => context.go(AppRoutes.discovery),
            ),
            problem(
              Icons.support_agent_rounded,
              l10n.solveProviderTitle,
              l10n.solveProviderBody,
              () => context.push(AppRoutes.providerReport),
            ),
            problem(
              Icons.qr_code_2_rounded,
              l10n.solveGuestTitle,
              l10n.solveGuestBody,
              () => context.push(AppRoutes.wifiShare),
            ),
            PlainRow(
              key: const ValueKey('solve-tools'),
              title: l10n.solveToolsTitle,
              divider: false,
              trailing: AnimatedRotation(
                turns: _toolsOpen ? 0.5 : 0,
                duration: Motion.of(context, Motion.short),
                child: const Icon(Icons.keyboard_arrow_down_rounded),
              ),
              onTap: () => setState(() => _toolsOpen = !_toolsOpen),
            ),
            AnimatedSize(
              duration: Motion.of(context, Motion.medium),
              curve: Motion.standard,
              alignment: Alignment.topCenter,
              child:
                  _toolsOpen
                      ? _Tools(onSignalGraph: _openSignalGraph)
                      : const SizedBox(width: double.infinity),
            ),
          ],
        ),
      ),
    );
  }

  /// The graph follows one access point; here that is the one the phone is
  /// on. Off Wi-Fi there is none, and saying so beats an empty chart.
  Future<void> _openSignalGraph() async {
    String? bssid;
    try {
      bssid =
          (await getIt<ConnectedSignalService>().getConnectedSignal())?.bssid;
    } catch (_) {
      // Handled below like "not connected".
    }
    if (!mounted) return;
    final networks = getIt<ScanSessionStore>().latest?.networks ?? const [];
    for (final n in networks) {
      if (bssid != null && n.bssid.toLowerCase() == bssid.toLowerCase()) {
        await Navigator.of(context, rootNavigator: true).push(
          MaterialPageRoute<void>(
            builder: (_) => SignalGraphPage(network: n.toWifiNetwork()),
          ),
        );
        return;
      }
    }
    context.showInfo(context.l10n.solveSignalGraphNeedsWifi);
  }
}

/// The complaint people actually open the app with, given the weight of it.
class _SlowInternet extends StatelessWidget {
  const _SlowInternet({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      child: Material(
        color: scheme.primary,
        borderRadius: BorderRadius.circular(22),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          key: const ValueKey('solve-slow'),
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 104),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.solveSlowTitle,
                          style: context.type.hero.copyWith(
                            fontSize: 23,
                            color: scheme.onPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n.solveSlowBody,
                          style: context.type.body.copyWith(
                            fontSize: 15,
                            color: scheme.onPrimary.withValues(alpha: 0.82),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 28,
                    color: scheme.onPrimary,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Tools extends StatelessWidget {
  const _Tools({required this.onSignalGraph});

  final Future<void> Function() onSignalGraph;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    void open(String route) => context.push(route);

    final tools = <(String, VoidCallback)>[
      (l10n.toolSpeedHistory, () => open(AppRoutes.speedHub)),
      (l10n.toolRawData, () => open(AppRoutes.rawData)),
      (l10n.toolChannels, () => open(AppRoutes.spectrum)),
      (l10n.toolsNearbyNetworks, () => open(AppRoutes.nearbyNetworks)),
      (l10n.toolSignalGraph, () => unawaited(onSignalGraph())),
      (l10n.toolDnsTest, () => open(AppRoutes.dnsTest)),
      (l10n.toolNetworkMap, () => open(AppRoutes.networkMap)),
      (l10n.reportsTitle, () => open(AppRoutes.reports)),
    ];

    return Column(
      children: [
        for (var i = 0; i < tools.length; i += 2)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: _ToolButton(tools[i])),
                  const SizedBox(width: 8),
                  Expanded(
                    child:
                        i + 1 < tools.length
                            ? _ToolButton(tools[i + 1])
                            : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _ToolButton extends StatelessWidget {
  const _ToolButton(this.tool);

  final (String, VoidCallback) tool;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      child: Material(
        color: scheme.surfaceContainer,
        borderRadius: BorderRadius.circular(14),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: tool.$2,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  tool.$1,
                  style: context.type.section.copyWith(color: scheme.onSurface),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
