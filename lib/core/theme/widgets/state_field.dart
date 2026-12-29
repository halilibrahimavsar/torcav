import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../motion/motion.dart';
import '../state_field_palette.dart';

/// The full-bleed ground at the top of a screen whose colour is the verdict.
///
/// Reaches under the status bar and sets the bar's icons to whatever reads
/// on it. When [tone] changes the whole field crossfades to the new one.
class StateField extends StatelessWidget {
  const StateField({
    super.key,
    required this.tone,
    required this.builder,
    this.padding = const EdgeInsets.fromLTRB(24, 8, 24, 24),
  });

  final FieldTone tone;
  final Widget Function(BuildContext context, FieldColors colors) builder;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final target = context.fields.of(tone);
    return TweenAnimationBuilder<FieldColors>(
      tween: FieldColorsTween(end: target),
      duration: Motion.of(context, Motion.pageEnter),
      curve: Motion.standard,
      builder: (context, colors, _) {
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: colors.statusBarIcons,
            // iOS reads the bar's own brightness, not the icons'.
            statusBarBrightness: ThemeData.estimateBrightnessForColor(
              colors.ground,
            ),
          ),
          child: Material(
            color: colors.ground,
            textStyle: DefaultTextStyle.of(
              context,
            ).style.copyWith(color: colors.ink),
            child: IconTheme.merge(
              data: IconThemeData(color: colors.ink),
              child: Padding(
                padding: padding.copyWith(
                  top: padding.top + MediaQuery.viewPaddingOf(context).top,
                ),
                child: builder(context, colors),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// The field's one filled button.
class FieldButton extends StatelessWidget {
  const FieldButton({
    super.key,
    required this.label,
    required this.colors,
    required this.onTap,
    this.trailing = Icons.chevron_right_rounded,
  });

  final String label;
  final FieldColors colors;
  final VoidCallback onTap;
  final IconData? trailing;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: Material(
        color: colors.button,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      label,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: colors.onButton,
                      ),
                    ),
                  ),
                  if (trailing != null)
                    Icon(trailing, size: 24, color: colors.onButton),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A quieter control on the field: translucent, in the field's own ink.
class FieldChip extends StatelessWidget {
  const FieldChip({
    super.key,
    required this.colors,
    required this.child,
    this.onTap,
    this.radius = 14,
    this.minHeight = 58,
    this.padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
    this.tooltip,
  });

  final FieldColors colors;
  final Widget child;
  final VoidCallback? onTap;
  final double radius;
  final double minHeight;
  final EdgeInsets padding;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final chip = Material(
      color: colors.chip,
      borderRadius: BorderRadius.circular(radius),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: minHeight),
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
    final hint = tooltip;
    return hint == null ? chip : Tooltip(message: hint, child: chip);
  }
}
