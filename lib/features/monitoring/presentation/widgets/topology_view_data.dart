import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../domain/entities/network_topology.dart';

enum TopologyNodeVisualKind {
  currentDevice,
  gateway,
  router,
  accessPoint,
  mobile,
  iot,
  device,
  unknown,
}

class TopologyViewData {
  const TopologyViewData._();

  static Map<String, Offset> calculatePositions(
    NetworkTopology topology,
    Size size,
  ) {
    final positions = <String, Offset>{};
    final center = Offset(size.width / 2, size.height / 2);
    final nodes = topology.nodes;

    if (nodes.isEmpty) return positions;

    // Find center node (Gateway or Current Device if no Gateway)
    TopologyNode? centerNode =
        nodes.where((n) => n.isGateway).firstOrNull ??
        nodes.where((n) => n.isCurrentDevice).firstOrNull;

    // If we have a center node, map it to the center
    if (centerNode != null) {
      positions[centerNode.id] = center;
    }

    // Identify inner ring nodes (Access Points, Routers) and outer ring nodes (Devices, IoT, Mobile)
    final innerRing =
        nodes
            .where(
              (n) =>
                  n.id != centerNode?.id &&
                  (n.type == TopologyNodeType.router ||
                      n.type == TopologyNodeType.accessPoint),
            )
            .toList();

    final outerRing =
        nodes
            .where((n) => n.id != centerNode?.id && !innerRing.contains(n))
            .toList();

    // If there is no center node, just put everyone in one big circle
    if (centerNode == null) {
      _placeRing(positions, nodes, center, _reach(size));
      return positions;
    }

    final reach = _reach(size);
    // Half a step off, so a router and a phone never line up behind each
    // other.
    _placeRing(
      positions,
      innerRing,
      center,
      reach * 0.62,
      start: math.pi / math.max(1, outerRing.length),
    );
    _placeRing(positions, outerRing, center, reach);

    return positions;
  }

  /// How far the outer ring may go and still leave room for a node and its
  /// name. An ellipse: a phone screen is much taller than it is wide.
  static Offset _reach(Size size) => Offset(
    math.max(60, size.width / 2 - 56),
    math.max(60, size.height / 2 - 72),
  );

  static void _placeRing(
    Map<String, Offset> positions,
    List<TopologyNode> ring,
    Offset center,
    Offset reach, {
    double start = 0,
  }) {
    for (final (i, node) in ring.indexed) {
      final angle = start - math.pi / 2 + i * 2 * math.pi / ring.length;
      positions[node.id] =
          center +
          Offset(reach.dx * math.cos(angle), reach.dy * math.sin(angle));
    }
  }

  static TopologyNodeVisualKind visualKindFor(TopologyNode node) {
    if (node.isCurrentDevice) return TopologyNodeVisualKind.currentDevice;
    if (node.isGateway) return TopologyNodeVisualKind.gateway;
    return switch (node.type) {
      TopologyNodeType.router => TopologyNodeVisualKind.router,
      TopologyNodeType.accessPoint => TopologyNodeVisualKind.accessPoint,
      TopologyNodeType.mobile => TopologyNodeVisualKind.mobile,
      TopologyNodeType.iot => TopologyNodeVisualKind.iot,
      TopologyNodeType.device => TopologyNodeVisualKind.device,
      TopologyNodeType.unknown => TopologyNodeVisualKind.unknown,
    };
  }

  static double nodeRadius(TopologyNode node) {
    final kind = visualKindFor(node);
    if (kind == TopologyNodeVisualKind.currentDevice ||
        kind == TopologyNodeVisualKind.gateway) {
      return 30;
    }
    return 22;
  }

  static IconData materialIcon(TopologyNode node) {
    return switch (visualKindFor(node)) {
      TopologyNodeVisualKind.currentDevice => Icons.smartphone,
      TopologyNodeVisualKind.gateway => Icons.router,
      TopologyNodeVisualKind.router => Icons.router_outlined,
      TopologyNodeVisualKind.accessPoint => Icons.settings_input_antenna,
      TopologyNodeVisualKind.mobile => Icons.smartphone,
      TopologyNodeVisualKind.iot => Icons.sensors_outlined,
      TopologyNodeVisualKind.device => Icons.device_hub,
      TopologyNodeVisualKind.unknown => Icons.help_outline,
    };
  }
}
