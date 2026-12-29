import 'package:flutter/material.dart';

import '../../motion/motion.dart';
import '../app_typography.dart';

/// A row on the plain ground: what it is, its value, and a quiet line of
/// why — separated from the next by a hairline, not boxed in a card.
class PlainRow extends StatelessWidget {
  const PlainRow({
    super.key,
    required this.title,
    this.value,
    this.subtitle,
    this.below,
    this.icon,
    this.trailing,
    this.onTap,
    this.divider = true,
    this.emphasised = false,
  });

  final String title;

  /// The answer, at the end of the line.
  final String? value;
  final String? subtitle;

  /// Between the line and [subtitle], e.g. a bar.
  final Widget? below;
  final IconData? icon;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool divider;

  /// The row is itself the choice (a problem to pick) rather than a reading.
  final bool emphasised;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final answer = value;
    final why = subtitle;
    final extra = below;

    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Room in proportion to what each side has to say: an even split
            // broke long answers mid-word beside a short title.
            Flexible(
              flex: title.length + 2,
              child: Text(
                title,
                style: (emphasised ? context.type.title : context.type.section)
                    .copyWith(color: scheme.onSurface),
              ),
            ),
            if (answer != null) ...[
              const SizedBox(width: 12),
              Flexible(
                flex: answer.length + 2,
                child: Text(
                  answer,
                  textAlign: TextAlign.end,
                  // An address set as large as a reading broke mid-pair.
                  style: (answer.length > 14
                          ? context.type.section
                          : context.type.title)
                      .copyWith(
                        color: scheme.onSurface,
                        fontWeight: FontWeight.w800,
                      ),
                ),
              ),
            ],
          ],
        ),
        if (extra != null) ...[const SizedBox(height: 7), extra],
        if (why != null) ...[
          SizedBox(height: extra == null ? 2 : 6),
          Text(
            why,
            style: context.type.bodySmall.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );

    return Semantics(
      button: onTap != null,
      child: InkWell(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 56),
          padding: const EdgeInsets.symmetric(vertical: 13),
          decoration:
              divider
                  ? BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: scheme.outlineVariant),
                    ),
                  )
                  : null,
          child: Row(
            children: [
              if (icon != null) ...[
                Icon(icon, size: 26, color: scheme.onSurface),
                const SizedBox(width: 16),
              ],
              Expanded(child: text),
              if (trailing != null) ...[const SizedBox(width: 12), trailing!],
            ],
          ),
        ),
      ),
    );
  }
}

/// A yes/no answer; the whole row flips it.
class PlainSwitchRow extends StatelessWidget {
  const PlainSwitchRow({
    super.key,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
    this.divider = true,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool>? onChanged;
  final bool divider;

  @override
  Widget build(BuildContext context) {
    final change = onChanged;
    return MergeSemantics(
      child: PlainRow(
        title: title,
        subtitle: subtitle,
        divider: divider,
        trailing: Switch(value: value, onChanged: change),
        onTap: change == null ? null : () => change(!value),
      ),
    );
  }
}

/// Detail that waits behind its title until asked for.
class PlainFold extends StatefulWidget {
  const PlainFold({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  State<PlainFold> createState() => _PlainFoldState();
}

class _PlainFoldState extends State<PlainFold> {
  bool _open = false;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Semantics(
        expanded: _open,
        child: PlainRow(
          title: widget.title,
          emphasised: true,
          divider: !_open,
          trailing: AnimatedRotation(
            turns: _open ? 0.5 : 0,
            duration: Motion.of(context, Motion.short),
            child: const Icon(Icons.keyboard_arrow_down_rounded),
          ),
          onTap: () => setState(() => _open = !_open),
        ),
      ),
      if (_open) widget.child,
    ],
  );
}

/// Names a group of rows. [info] explains it to whoever asks.
class PlainHeading extends StatelessWidget {
  const PlainHeading(this.text, {super.key, this.info});

  final String text;
  final Widget? info;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 28, bottom: 4),
    child: Row(
      children: [
        Flexible(
          child: Semantics(
            header: true,
            child: Text(
              text,
              style: context.type.title.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
        ),
        if (info != null) info!,
      ],
    ),
  );
}
