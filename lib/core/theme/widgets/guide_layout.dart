import 'package:flutter/material.dart';

import '../../motion/motion.dart';
import '../app_typography.dart';
import '../state_field_palette.dart';
import 'state_field.dart';

/// The shape every fix guide shares: the finding on its colour, the steps
/// under it, and "I did it, check again" always within reach.
class GuideLayout extends StatelessWidget {
  const GuideLayout({
    super.key,
    required this.tone,
    required this.title,
    required this.body,
    required this.children,
    this.fieldChild,
    this.footer,
    this.controller,
  });

  final FieldTone tone;

  /// What was found, as a statement rather than a page name.
  final String title;
  final String body;

  /// Evidence drawn on the field, under [body].
  final Widget Function(BuildContext context, FieldColors colors)? fieldChild;
  final List<Widget> children;

  /// Stays on screen while the steps scroll.
  final Widget? footer;
  final ScrollController? controller;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final extra = fieldChild;
    final bottom = footer;
    return Scaffold(
      body: Stack(
        children: [
          ListView(
            controller: controller,
            padding: EdgeInsets.zero,
            children: [
              StateField(
                tone: tone,
                builder:
                    (context, colors) => Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: Transform.translate(
                            offset: const Offset(-12, 0),
                            child: IconButton(
                              tooltip:
                                  MaterialLocalizations.of(
                                    context,
                                  ).backButtonTooltip,
                              color: colors.ink,
                              icon: const Icon(Icons.arrow_back_rounded),
                              onPressed: () => Navigator.of(context).maybePop(),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Semantics(
                          header: true,
                          child: Text(
                            title,
                            key: const ValueKey('guide-title'),
                            style: context.type.display.copyWith(
                              fontSize: 30,
                              color: colors.ink,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          body,
                          style: context.type.lead.copyWith(color: colors.ink),
                        ),
                        if (extra != null) ...[
                          const SizedBox(height: 20),
                          extra(context, colors),
                        ],
                      ],
                    ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: children,
                ),
              ),
            ],
          ),
          // Once the field has scrolled away, page text must not run under
          // the clock.
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: MediaQuery.viewPaddingOf(context).top,
            child: ColoredBox(color: context.fields.of(tone).ground),
          ),
        ],
      ),
      bottomNavigationBar:
          bottom == null
              ? null
              : DecoratedBox(
                decoration: BoxDecoration(
                  color: scheme.surface,
                  border: Border(top: BorderSide(color: scheme.outlineVariant)),
                ),
                child: SafeArea(
                  top: false,
                  // Above the tab bar when the guide opens inside a tab (it
                  // arrives as padding), and above the system's buttons even
                  // while a keyboard slides away (padding is 0 then).
                  minimum: EdgeInsets.only(
                    bottom: MediaQuery.viewPaddingOf(context).bottom,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 12, 24, 12),
                    child: bottom,
                  ),
                ),
              ),
    );
  }
}

/// One thing to try, ticked off with a tap anywhere on it.
class GuideStep extends StatelessWidget {
  const GuideStep({
    super.key,
    required this.text,
    required this.done,
    required this.onToggle,
    this.actionLabel,
    this.onAction,
  });

  final String text;
  final bool done;
  final VoidCallback onToggle;

  /// Set when Torcav can open the place where the step happens.
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final label = actionLabel;
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: scheme.outlineVariant)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            checked: done,
            child: InkWell(
              onTap: onToggle,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AnimatedContainer(
                      duration: Motion.of(context, Motion.short),
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: done ? scheme.onSurface : Colors.transparent,
                        border: Border.all(
                          color: done ? scheme.onSurface : scheme.outline,
                          width: 2,
                        ),
                      ),
                      child:
                          done
                              ? Icon(
                                Icons.check_rounded,
                                size: 18,
                                color: scheme.surface,
                              )
                              : null,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          text,
                          style: context.type.body.copyWith(
                            color:
                                done
                                    ? scheme.onSurfaceVariant
                                    : scheme.onSurface,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (label != null)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Padding(
                padding: const EdgeInsetsDirectional.only(
                  start: 42,
                  bottom: 14,
                ),
                child: TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: scheme.surfaceContainer,
                    foregroundColor: scheme.onSurface,
                    minimumSize: const Size(64, 48),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: onAction,
                  child: Text(label),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// The heading over the steps.
class GuideSectionTitle extends StatelessWidget {
  const GuideSectionTitle(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: Text(
      text,
      style: context.type.title.copyWith(
        color: Theme.of(context).colorScheme.onSurface,
      ),
    ),
  );
}

/// The one thing to do, with an optional quieter second choice and a note.
class GuideFooter extends StatelessWidget {
  const GuideFooter({
    super.key,
    required this.primary,
    required this.onPrimary,
    this.secondary,
    this.onSecondary,
    this.note,
  });

  final String primary;
  final VoidCallback onPrimary;
  final String? secondary;
  final VoidCallback? onSecondary;
  final String? note;

  @override
  Widget build(BuildContext context) {
    final second = secondary;
    final small = note;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton(onPressed: onPrimary, child: Text(primary)),
        if (second != null)
          TextButton(onPressed: onSecondary, child: Text(second)),
        if (small != null) ...[
          const SizedBox(height: 6),
          Text(
            small,
            textAlign: TextAlign.center,
            style: context.type.caption.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}
