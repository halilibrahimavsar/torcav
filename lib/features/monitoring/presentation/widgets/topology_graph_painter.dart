import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/app_typography.dart';
import '../../domain/entities/network_topology.dart';
import 'topology_view_data.dart';

/// Who is connected to what, drawn still.
///
/// The phone cannot see other devices' traffic, so nothing here moves:
/// dots running along the lines would claim a measurement nobody made.
/// Icon and name say what a node is; colour only marks this phone.
class TopologyGraphPainter extends CustomPainter {
  /// The node's name as the user reads it (this device and the router are
  /// stored as keys).
  final String Function(TopologyNode) labelOf;
  final NetworkTopology topology;
  final Map<String, Offset> nodePositions;
  final ColorScheme colorScheme;

  TopologyGraphPainter({
    required this.labelOf,
    required this.topology,
    required this.nodePositions,
    required this.colorScheme,
  });

  @override
  void paint(Canvas canvas, Size size) {
    for (final edge in topology.edges) {
      final a = nodePositions[edge.sourceId];
      final b = nodePositions[edge.targetId];
      if (a != null && b != null) _drawEdge(canvas, a, b);
    }
    final taken = <Rect>[];
    for (final node in topology.nodes) {
      final at = nodePositions[node.id];
      if (at != null) _drawNode(canvas, at, node);
    }
    for (final node in topology.nodes) {
      final at = nodePositions[node.id];
      if (at != null) _drawLabel(canvas, size, at, node, taken);
    }
  }

  /// One line for every link: a scan cannot tell a cable from Wi-Fi, so the
  /// map does not pretend to.
  void _drawEdge(Canvas canvas, Offset a, Offset b) => canvas.drawLine(
    a,
    b,
    Paint()
      ..color = colorScheme.outline
      ..strokeWidth = 2,
  );

  void _drawNode(Canvas canvas, Offset at, TopologyNode node) {
    final radius = TopologyViewData.nodeRadius(node);
    final own = node.isCurrentDevice;
    canvas.drawCircle(at, radius + 3, Paint()..color = colorScheme.surface);
    canvas.drawCircle(
      at,
      radius,
      Paint()
        ..color = own ? colorScheme.primary : colorScheme.surfaceContainerHigh,
    );
    final icon = TopologyViewData.materialIcon(node);
    final glyph = TextPainter(
      text: TextSpan(
        text: String.fromCharCode(icon.codePoint),
        style: TextStyle(
          fontSize: radius,
          fontFamily: icon.fontFamily,
          package: icon.fontPackage,
          color: own ? colorScheme.onPrimary : colorScheme.onSurface,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    glyph.paint(canvas, at - Offset(glyph.width / 2, glyph.height / 2));
  }

  /// Below the node, or above it when the space is taken; never cut off by
  /// the edge of the map.
  void _drawLabel(
    Canvas canvas,
    Size size,
    Offset at,
    TopologyNode node,
    List<Rect> taken,
  ) {
    final text = TextPainter(
      text: TextSpan(
        text: labelOf(node),
        style: AppTypography.standard.label.copyWith(
          color: colorScheme.onSurface,
        ),
      ),
      maxLines: 1,
      ellipsis: '…',
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: 130);
    final gap = TopologyViewData.nodeRadius(node) + 6;
    final left =
        (at.dx - text.width / 2)
            .clamp(4.0, math.max(4.0, size.width - text.width - 4))
            .toDouble();
    final below = Rect.fromLTWH(left, at.dy + gap, text.width, text.height);
    final above = Rect.fromLTWH(
      left,
      at.dy - gap - text.height,
      text.width,
      text.height,
    );
    final spot =
        taken.any(below.overlaps) && !taken.any(above.overlaps) ? above : below;
    taken.add(spot);
    canvas.drawRRect(
      RRect.fromRectAndRadius(spot.inflate(2), const Radius.circular(4)),
      Paint()..color = colorScheme.surface.withValues(alpha: 0.85),
    );
    text.paint(canvas, spot.topLeft);
  }

  @override
  bool shouldRepaint(covariant TopologyGraphPainter old) =>
      old.topology != topology ||
      old.nodePositions != nodePositions ||
      old.colorScheme != colorScheme;
}
