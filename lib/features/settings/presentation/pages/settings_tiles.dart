part of 'settings_page.dart';

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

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

/// Opens something: a sheet, a page, a confirmation.
class _ValueRow extends StatelessWidget {
  const _ValueRow({required this.title, this.value, required this.onTap});

  final String title;
  final String? value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => PlainRow(
    title: title,
    value: value,
    trailing: Icon(
      Icons.chevron_right_rounded,
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    ),
    onTap: onTap,
  );
}

/// One of a few answers in a sheet; the current one is ticked.
class _ChoiceRow extends StatelessWidget {
  const _ChoiceRow({
    required this.title,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    selected: selected,
    child: PlainRow(
      title: title,
      trailing: selected ? const Icon(Icons.check_rounded) : null,
      onTap: onTap,
    ),
  );
}

class _SliderRow extends StatelessWidget {
  const _SliderRow({
    required this.title,
    required this.display,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.onChanged,
  });

  final String title;
  final String display;
  final int value;
  final int min;
  final int max;
  final int divisions;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) => PlainRow(
    title: title,
    value: display,
    below: Slider(
      padding: const EdgeInsets.symmetric(vertical: 8),
      value: value.clamp(min, max).toDouble(),
      min: min.toDouble(),
      max: max.toDouble(),
      divisions: divisions,
      semanticFormatterCallback: (_) => display,
      onChanged: (v) => onChanged(v.round()),
    ),
  );
}
