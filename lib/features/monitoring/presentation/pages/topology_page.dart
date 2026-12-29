import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/extensions/notification_context_extensions.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/widgets/plain_row.dart';
import '../../../../core/theme/widgets/plain_sheet.dart';
import '../../../network_scan/presentation/widgets/port_scan_panel.dart';
import '../../domain/entities/network_topology.dart';
import '../bloc/topology_bloc.dart';
import '../widgets/topology_graph_painter.dart';
import '../widgets/topology_view_data.dart';

/// The scanned network drawn as a map; tapping a device opens what is known
/// about it.
class TopologyPage extends StatelessWidget {
  const TopologyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocConsumer<TopologyBloc, TopologyState>(
      listenWhen: (_, state) => state is TopologyLoaded,
      listener: (context, state) {
        final message = (state as TopologyLoaded).lastErrorMessage;
        if (message != null) context.showError(message);
      },
      builder:
          (context, state) => switch (state) {
            TopologyLoaded(:final topology) when topology.nodes.isNotEmpty =>
              _Map(topology: topology),
            TopologyLoading() => const Center(
              child: CircularProgressIndicator(),
            ),
            _ => Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  l10n.runScanFirst,
                  textAlign: TextAlign.center,
                  style: context.type.body.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          },
    );
  }
}

class _Map extends StatelessWidget {
  const _Map({required this.topology});

  final NetworkTopology topology;

  @override
  Widget build(BuildContext context) {
    final nodes = topology.nodes;
    final routers =
        nodes.where((n) => n.type == TopologyNodeType.accessPoint).length;
    return InteractiveViewer(
      boundaryMargin: const EdgeInsets.all(200),
      minScale: 0.6,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = constraints.biggest;
          final positions = TopologyViewData.calculatePositions(topology, size);
          return GestureDetector(
            onTapUp: (d) => _open(context, _nodeAt(d.localPosition, positions)),
            child: Semantics(
              // A drawn graph is unreadable aloud. The census is the honest
              // substitute; the list view beside it names every device.
              label: context.l10n.a11yTopologyGraph(
                nodes.length - routers,
                routers,
              ),
              child: CustomPaint(
                size: size,
                painter: TopologyGraphPainter(
                  labelOf: (n) => context.translateTopologyLabel(n.label),
                  topology: topology,
                  nodePositions: positions,
                  colorScheme: Theme.of(context).colorScheme,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  TopologyNode? _nodeAt(Offset tap, Map<String, Offset> positions) {
    TopologyNode? nearest;
    var distance = 55.0;
    for (final node in topology.nodes) {
      final at = positions[node.id];
      if (at == null || (tap - at).distance >= distance) continue;
      distance = (tap - at).distance;
      nearest = node;
    }
    return nearest;
  }

  void _open(BuildContext context, TopologyNode? node) {
    if (node == null) return;
    final bloc = context.read<TopologyBloc>();
    unawaited(
      showPlainSheet<void>(
        context,
        title: context.translateTopologyLabel(node.label),
        children:
            (_) => [
              BlocProvider.value(value: bloc, child: _NodeDetails(id: node.id)),
            ],
      ),
    );
  }
}

/// Follows the node through the bloc, so a ping answered while the sheet is
/// open shows up in it.
class _NodeDetails extends StatelessWidget {
  const _NodeDetails({required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<TopologyBloc, TopologyState>(
      builder: (context, state) {
        if (state is! TopologyLoaded) return const SizedBox.shrink();
        final node = state.topology.nodes.where((n) => n.id == id).firstOrNull;
        if (node == null) return const SizedBox.shrink();
        final bloc = context.read<TopologyBloc>();
        final ip = node.ip;
        final mac = node.mac;
        final latency = node.latencyMs;
        final hostname = state.lookingUpNodeId == id ? state.hostname : null;
        final os = state.detectingOsNodeId == id ? state.osHint : null;
        final vendor = _vendor(node);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (ip != null) PlainRow(title: l10n.ipAddrLabel, value: ip),
            if (mac != null)
              PlainRow(
                title: l10n.macValLabel,
                value: mac,
                subtitle: node.isMacRandomized ? l10n.macRandomizedLabel : null,
              ),
            if (vendor != null)
              PlainRow(title: l10n.mnfrLabel, value: vendor)
            else if (Platform.isAndroid && !node.isCurrentDevice)
              PlainRow(
                title: l10n.mnfrLabel,
                subtitle: l10n.vendorUnavailableAndroid,
              ),
            if (latency != null)
              PlainRow(title: l10n.latencyLabel, value: '$latency ms'),
            if (hostname != null)
              PlainRow(title: l10n.hostnameLabel, value: hostname),
            if (os != null)
              PlainRow(
                title: l10n.osDetectedLabel,
                subtitle: context.translateOsHint(os),
              ),
            if (ip != null && !node.isCurrentDevice) ...[
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _Action(
                    label: l10n.pingAction,
                    busy: state.pingingNodeId == id,
                    onTap: () => bloc.add(PingNodeEvent(nodeId: id, ip: ip)),
                  ),
                  _Action(
                    label: l10n.hostnameLookupAction,
                    busy:
                        state.isLookingUpHostname &&
                        state.lookingUpNodeId == id,
                    onTap:
                        () => bloc.add(LookupHostnameEvent(nodeId: id, ip: ip)),
                  ),
                  _Action(
                    label: l10n.osDetectAction,
                    busy: state.isDetectingOs && state.detectingOsNodeId == id,
                    onTap: () => bloc.add(DetectOsEvent(nodeId: id, ip: ip)),
                  ),
                ],
              ),
              PlainHeading(l10n.devicePortsTitle),
              PortScanPanel(key: ValueKey(id), ip: ip),
            ],
          ],
        );
      },
    );
  }

  /// Null for the placeholders scans write when Android hides the answer.
  static String? _vendor(TopologyNode node) {
    final vendor = node.vendor?.trim();
    if (vendor == null || vendor.isEmpty) return null;
    return const {
          'unknown',
          'android device (mac restricted)',
        }.contains(vendor.toLowerCase())
        ? null
        : vendor;
  }
}

class _Action extends StatelessWidget {
  const _Action({required this.label, required this.busy, required this.onTap});

  final String label;
  final bool busy;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) =>
      OutlinedButton(onPressed: busy ? null : onTap, child: Text(label));
}
