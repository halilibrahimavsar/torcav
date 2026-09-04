import 'package:flutter/material.dart';

import '../../extensions/context_extensions.dart';
import '../../theme/app_typography.dart';
import '../../theme/neon_widgets.dart';
import '../../theme/semantic_colors.dart';

/// How much room the panel takes and how loudly it speaks.
enum StatusPanelShape {
  /// Fills the space it is given and centres itself — the whole view had
  /// nothing to show.
  page,

  /// A block in a column alongside other content — one section failed while
  /// the rest of the screen is fine.
  inline,
}

/// "There is nothing to show, and here is why."
///
/// Three separate versions of this existed and they had drifted apart in ways
/// a user would notice: two different retry strings (`retry` / `retryLabel`),
/// icons at 48 and 32 px, an `ElevatedButton` next to an `OutlinedButton`, and
/// one of them painted in a hard-coded `Colors.redAccent` — which is
/// unreadable on the light theme. Empty states had no shared version at all.
///
/// One component, two shapes. The tone decides the colour, so it comes from
/// [SemanticColors] and is legible on either ground.
class StatusPanel extends StatelessWidget {
  const StatusPanel({
    super.key,
    required this.icon,
    required this.message,
    this.title,
    this.tone = SemanticTone.neutral,
    this.shape = StatusPanelShape.page,
    this.actionLabel,
    this.onAction,
  });

  /// Something went wrong and the user can try again.
  StatusPanel.error({
    Key? key,
    required BuildContext context,
    required String message,
    String? title,
    StatusPanelShape shape = StatusPanelShape.page,
    VoidCallback? onRetry,
  }) : this(
         key: key,
         icon: Icons.error_outline_rounded,
         message: message,
         title: title,
         tone: SemanticTone.critical,
         shape: shape,
         actionLabel: onRetry == null ? null : context.l10n.retry,
         onAction: onRetry,
       );

  /// Nothing to show yet — no records, no results, nothing measured.
  const StatusPanel.empty({
    super.key,
    required this.icon,
    required this.message,
    this.title,
    this.shape = StatusPanelShape.page,
    this.actionLabel,
    this.onAction,
  }) : tone = SemanticTone.neutral;

  final IconData icon;
  final String message;

  /// Short line above the message. Omitted when the message says it all.
  final String? title;

  final SemanticTone tone;
  final StatusPanelShape shape;
  final String? actionLabel;
  final VoidCallback? onAction;

  bool get _isInline => shape == StatusPanelShape.inline;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final accent = context.semantic.of(tone);
    final action = onAction;
    final label = actionLabel;

    final body = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment:
          _isInline ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        Container(
          width: _isInline ? 40 : 64,
          height: _isInline ? 40 : 64,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: accent.withValues(alpha: 0.12),
            border: Border.all(color: accent.withValues(alpha: 0.28)),
          ),
          child: Icon(icon, color: accent, size: _isInline ? 20 : 32),
        ),
        const SizedBox(height: 14),
        if (title != null) ...[
          Text(
            title!,
            textAlign: _isInline ? TextAlign.start : TextAlign.center,
            style: context.type.title.copyWith(color: accent, fontSize: 15),
          ),
          const SizedBox(height: 6),
        ],
        Text(
          message,
          textAlign: _isInline ? TextAlign.start : TextAlign.center,
          style: context.type.body.copyWith(color: scheme.onSurfaceVariant),
        ),
        if (label != null && action != null) ...[
          const SizedBox(height: 18),
          SizedBox(
            height: 44,
            child: NeonButton(
              onPressed: action,
              label: label,
              icon: Icons.refresh_rounded,
            ),
          ),
        ],
      ],
    );

    if (_isInline) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: accent.withValues(alpha: 0.08),
          border: Border.all(color: accent.withValues(alpha: 0.35)),
        ),
        child: body,
      );
    }

    return Center(
      child: Padding(padding: const EdgeInsets.all(24), child: body),
    );
  }
}
