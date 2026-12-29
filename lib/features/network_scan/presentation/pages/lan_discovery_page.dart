import 'package:torcav/features/network_scan/presentation/widgets/scan_profile_name.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/settings/app_settings_store.dart';
import '../../../monitoring/presentation/bloc/topology_bloc.dart';
import '../../../monitoring/presentation/pages/topology_page.dart';
import '../../domain/entities/network_scan_profile.dart';
import '../bloc/network_scan_bloc.dart';
import '../lan_target.dart';
import 'network_scan_page.dart';
import 'package:torcav/core/theme/app_typography.dart';
import '../widgets/lan_view_toggle.dart';

/// The network map tool: a LAN scan with every control on it.
///
/// The Devices tab answers "who is on my Wi-Fi" in plain words; this is the
/// same scan for people who want to pick the subnet and how deep to look.
///
/// Hosts a single [NetworkScanBloc] and exposes its results through two
/// interchangeable views — a device **List** and a network **Map** — so the
/// user scans once and switches presentation instead of running two
/// separate features.
///
/// The scan controls (target + profile) live in a shared bar above both
/// views, so a scan can be started — and watched live — from either one.
class LanDiscoveryPage extends StatefulWidget {
  const LanDiscoveryPage({super.key});

  @override
  State<LanDiscoveryPage> createState() => _LanDiscoveryPageState();
}

class _LanDiscoveryPageState extends State<LanDiscoveryPage> {
  /// false = list view, true = map view.
  bool _mapView = true;

  final TextEditingController _targetController = TextEditingController(
    text: LanTarget.fallback,
  );

  /// The target the page filled in itself. Anything else was typed by the
  /// user and is left alone.
  String _autoTarget = LanTarget.fallback;
  NetworkScanProfile _profile = NetworkScanProfile.fast;

  /// The subnet lookup has finished (or failed) — the target is final.
  bool _subnetReady = false;

  /// The page scans by itself once per visit when the user has already
  /// agreed to scanning.
  bool _autoScanRequested = false;

  final _settings = getIt<AppSettingsStore>();

  @override
  void initState() {
    super.initState();
    unawaited(
      _detectSubnet().whenComplete(() {
        if (mounted) setState(() => _subnetReady = true);
      }),
    );
  }

  Future<void> _detectSubnet() async {
    final subnet = await LanTarget.detect();
    if (subnet == null || !mounted) return;
    if (_targetController.text != _autoTarget) return;
    _autoTarget = subnet;
    if (_targetController.text != subnet) {
      setState(() => _targetController.text = subnet);
    }
  }

  @override
  void dispose() {
    _targetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<NetworkScanBloc>(create: (_) => getIt<NetworkScanBloc>()),
        BlocProvider<TopologyBloc>(
          create:
              (_) =>
                  getIt<TopologyBloc>()
                    ..add(const BuildTopologyFromScanEvent([])),
        ),
      ],
      child: Builder(
        builder: (context) {
          Future<void> startScan() async {
            final bloc = context.read<NetworkScanBloc>();
            // The phone may have changed networks since the page was built.
            await _detectSubnet();
            if (!mounted) return;
            bloc.add(
              StartNetworkScan(
                target: _targetController.text,
                profile: _profile,
              ),
            );
          }

          void cancelScan() {
            context.read<NetworkScanBloc>().add(const CancelNetworkScan());
          }

          if (!_autoScanRequested &&
              _subnetReady &&
              _settings.value.lanScanConsentGiven) {
            _autoScanRequested = true;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) startScan();
            });
          }

          // Keep the map graph in sync with whatever the shared scan finds.
          return BlocListener<NetworkScanBloc, NetworkScanState>(
            listenWhen: (_, next) => next is NetworkScanLoaded,
            listener: (context, state) {
              if (state is NetworkScanLoaded) {
                context.read<TopologyBloc>().add(
                  BuildTopologyFromScanEvent(state.devices),
                );
              }
            },
            child: Column(
              children: [
                _LanScanBar(
                  controller: _targetController,
                  profile: _profile,
                  onProfileChanged: (p) => setState(() => _profile = p),
                  onScan: startScan,
                  onCancel: cancelScan,
                  mapView: _mapView,
                  onViewChanged: (v) => setState(() => _mapView = v),
                ),
                Expanded(
                  child: IndexedStack(
                    index: _mapView ? 1 : 0,
                    children: [
                      NetworkScanPage(
                        targetController: _targetController,
                        onRescan: startScan,
                      ),
                      const TopologyPage(),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Shared scan controls: target subnet, how deep to look, list or map.
class _LanScanBar extends StatelessWidget {
  const _LanScanBar({
    required this.controller,
    required this.profile,
    required this.onProfileChanged,
    required this.onScan,
    required this.onCancel,
    required this.mapView,
    required this.onViewChanged,
  });

  final TextEditingController controller;
  final NetworkScanProfile profile;
  final ValueChanged<NetworkScanProfile> onProfileChanged;
  final VoidCallback onScan;
  final VoidCallback onCancel;
  final bool mapView;
  final ValueChanged<bool> onViewChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;

    return BlocBuilder<NetworkScanBloc, NetworkScanState>(
      builder: (context, state) {
        final scanning =
            state is NetworkScanLoading ||
            (state is NetworkScanLoaded && state.isScanning);

        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      enabled: !scanning,
                      style: context.type.data,
                      decoration: InputDecoration(
                        isDense: true,
                        labelText: l10n.scanTargetLabel,
                        hintText: '192.168.1.0/24',
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  FilledButton(
                    key: const ValueKey('lan-scan'),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(96, 52),
                    ),
                    onPressed: scanning ? onCancel : onScan,
                    child: Text(scanning ? l10n.cancelLabel : l10n.scanAllCaps),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: DropdownButton<NetworkScanProfile>(
                      value: profile,
                      isExpanded: true,
                      underline: const SizedBox.shrink(),
                      style: context.type.section.copyWith(
                        color: scheme.onSurface,
                      ),
                      items: [
                        for (final p in NetworkScanProfile.values)
                          DropdownMenuItem(
                            value: p,
                            child: Text(p.label(l10n)),
                          ),
                      ],
                      onChanged:
                          scanning
                              ? null
                              : (p) {
                                if (p != null) onProfileChanged(p);
                              },
                    ),
                  ),
                  const SizedBox(width: 12),
                  LanViewToggle(mapView: mapView, onChanged: onViewChanged),
                ],
              ),
              // Keeps its height, so results do not jump when a scan ends.
              SizedBox(
                height: 3,
                child: scanning ? const LinearProgressIndicator() : null,
              ),
            ],
          ),
        );
      },
    );
  }
}
