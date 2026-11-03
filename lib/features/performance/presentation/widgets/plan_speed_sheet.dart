import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/extensions/context_extensions.dart';

/// Bottom sheet that asks for the plan's download speed (Mbps).
///
/// Shared by the Speed hub's comparison card and Settings, so the one number
/// the paying-vs-getting comparison rests on is entered the same way in both.
class PlanSpeedSheet extends StatefulWidget {
  final double? current;

  const PlanSpeedSheet({super.key, required this.current});

  /// Shows the sheet; resolves to the entered speed, or null if dismissed.
  static Future<double?> show(BuildContext context, {double? current}) =>
      showModalBottomSheet<double>(
        context: context,
        backgroundColor: Colors.transparent,
        isScrollControlled: true,
        builder: (_) => PlanSpeedSheet(current: current),
      );

  @override
  State<PlanSpeedSheet> createState() => _PlanSpeedSheetState();
}

class _PlanSpeedSheetState extends State<PlanSpeedSheet> {
  late final TextEditingController _controller = TextEditingController(
    text:
        widget.current == null
            ? ''
            : widget.current!.toStringAsFixed(widget.current! % 1 == 0 ? 0 : 1),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double? get _parsed {
    final value = double.tryParse(_controller.text.replaceAll(',', '.'));
    if (value == null || value <= 0 || value > 10000) return null;
    return value;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      padding: EdgeInsets.fromLTRB(20, 16, 20, 24 + bottomInset),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        border: Border(
          top: BorderSide(color: scheme.primary.withValues(alpha: 0.2)),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: scheme.onSurfaceVariant.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            l10n.planSpeedTitle,
            style: GoogleFonts.outfit(
              color: scheme.primary,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.planSpeedSheetHint,
            style: GoogleFonts.outfit(
              color: scheme.onSurfaceVariant,
              fontSize: 13,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            autofocus: true,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            style: GoogleFonts.outfit(
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
            decoration: InputDecoration(
              suffixText: 'Mbps',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onChanged: (_) => setState(() {}),
            onSubmitted: (_) => _save(),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  l10n.cancel,
                  style: GoogleFonts.outfit(
                    color: scheme.onSurfaceVariant,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              FilledButton(
                onPressed: _parsed == null ? null : _save,
                child: Text(
                  l10n.save,
                  style: GoogleFonts.outfit(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _save() {
    final value = _parsed;
    if (value == null) return;
    Navigator.pop(context, value);
  }
}
