import 'package:flutter/material.dart';

import '../../motion/motion.dart';
import 'neon_section_header.dart';

// ── Foldable Neon Section ────────────────────────────────────────────

/// A collapsible section wrapped in neon-styled header and smooth transition.
class FoldableNeonSection extends StatefulWidget {
  final String label;
  final IconData? icon;
  final Color? color;
  final Widget? infoBadge;
  final Widget child;
  final bool initiallyExpanded;

  const FoldableNeonSection({
    super.key,
    required this.label,
    required this.child,
    this.icon,
    this.color,
    this.infoBadge,
    this.initiallyExpanded = false,
  });

  @override
  State<FoldableNeonSection> createState() => _FoldableNeonSectionState();
}

class _FoldableNeonSectionState extends State<FoldableNeonSection> {
  late bool _isExpanded;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.initiallyExpanded;
  }

  void _toggleExpand() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          button: true,
          expanded: _isExpanded,
          child: InkWell(
            onTap: _toggleExpand,
            borderRadius: BorderRadius.circular(12),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: NeonSectionHeader(
                label: widget.label,
                icon: widget.icon,
                color: widget.color,
                leading: widget.infoBadge,
                trailing: Icon(
                  _isExpanded
                      ? Icons.expand_less_rounded
                      : Icons.expand_more_rounded,
                  color: widget.color,
                  size: 20,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        AnimatedCrossFade(
          firstChild: const SizedBox(width: double.infinity, height: 0),
          secondChild: widget.child,
          crossFadeState:
              _isExpanded
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
          duration: Motion.of(context, Motion.medium),
        ),
      ],
    );
  }
}
