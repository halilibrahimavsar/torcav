import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'glassmorphic_container.dart';

// ── Info Icon Button ─────────────────────────────────────────────────
//
// A small ℹ️ icon that opens a bottom sheet explaining a technical term
// in plain language. Use it next to any technical label so beginners
// can understand what it means without cluttering the main UI.

class InfoIconButton extends StatelessWidget {
  final String title;
  final String body;
  final Color? color;

  const InfoIconButton({
    super.key,
    required this.title,
    required this.body,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? Theme.of(context).colorScheme.primary;
    return Semantics(
      button: true,
      label: title,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _showInfoSheet(context, effectiveColor),
        child: Container(
          constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
          child: Icon(
            Icons.info_outline_rounded,
            size: 18,
            color: effectiveColor.withValues(alpha: 0.8),
          ),
        ),
      ),
    );
  }

  void _showInfoSheet(BuildContext context, Color color) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => _InfoSheet(title: title, body: body, color: color),
    );
  }
}

class _InfoSheet extends StatelessWidget {
  final String title;
  final String body;
  final Color color;

  const _InfoSheet({
    required this.title,
    required this.body,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GlassmorphicContainer(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      borderColor: color,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Icon(Icons.info_outline_rounded, color: color, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.orbitron(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: color,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            body,
            style: GoogleFonts.rajdhani(
              fontSize: 15,
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.85),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
