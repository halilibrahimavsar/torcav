import 'package:torcav/core/utils/local_number.dart';
import 'package:flutter/material.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/theme/widgets/plain_sheet.dart';

/// Bottom sheet that asks for the plan's download speed (Mbps).
///
/// Shared by the Speed hub's comparison card and Settings, so the one number
/// the paying-vs-getting comparison rests on is entered the same way in both.
class PlanSpeedSheet extends StatefulWidget {
  final double? current;

  const PlanSpeedSheet({super.key, required this.current});

  /// Shows the sheet; resolves to the entered speed, or null if dismissed.
  static Future<double?> show(BuildContext context, {double? current}) =>
      showPlainSheet<double>(
        context,
        title: context.l10n.settingsPlanSpeed,
        message: context.l10n.planSpeedSheetHint,
        children: (_) => [PlanSpeedSheet(current: current)],
      );

  @override
  State<PlanSpeedSheet> createState() => _PlanSpeedSheetState();
}

class _PlanSpeedSheetState extends State<PlanSpeedSheet> {
  late final TextEditingController _controller = TextEditingController(
    text:
        widget.current == null
            ? ''
            : widget.current!.fixed(widget.current! % 1 == 0 ? 0 : 1),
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _controller,
          autofocus: true,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          style: context.type.title,
          decoration: const InputDecoration(suffixText: 'Mbps'),
          onChanged: (_) => setState(() {}),
          onSubmitted: (_) => _save(),
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: _parsed == null ? null : _save,
          child: Text(context.l10n.save),
        ),
      ],
    );
  }

  void _save() {
    final mbps = _parsed;
    if (mbps != null) Navigator.pop(context, mbps);
  }
}
