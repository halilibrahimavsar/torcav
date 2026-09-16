part of 'settings_page.dart';

// ── Neon Icon Circle ────────────────────────────────────────────────

class _NeonIconCircle extends StatelessWidget {
  final IconData icon;
  final Color color;

  const _NeonIconCircle({required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withValues(alpha: 0.1),
        boxShadow: [
          BoxShadow(color: color.withValues(alpha: 0.12), blurRadius: 10),
        ],
      ),
      child: Icon(icon, color: color, size: 18),
    );
  }
}

// ── Neon Slider Tile ────────────────────────────────────────────────

class _NeonSliderTile extends StatelessWidget {
  final String label;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final String displayValue;
  final Color color;
  final ValueChanged<double> onChanged;

  const _NeonSliderTile({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.displayValue,
    required this.color,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.rajdhani(
                  color: Theme.of(context).colorScheme.onSurface,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            NeonChip(label: displayValue, color: color),
          ],
        ),
        SliderTheme(
          data: SliderThemeData(
            activeTrackColor: color,
            inactiveTrackColor: color.withValues(alpha: 0.15),
            thumbColor: color,
            overlayColor: color.withValues(alpha: 0.1),
          ),
          child: Slider(
            value: value,
            min: min,
            max: max,
            divisions: divisions,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

// ── System Language Option ───────────────────────────────────────────

class _SystemLanguageOption extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            context.read<LocaleCubit>().detectAndApplySystemLocale();
            Navigator.pop(context);
          },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            child: Row(
              children: [
                Text(
                  AppLocalizations.of(context)!.systemDefault,
                  style: GoogleFonts.rajdhani(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.phone_android_rounded,
                  size: 16,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Language Option ─────────────────────────────────────────────────

class _LanguageOption extends StatelessWidget {
  final String label;
  final Locale locale;

  const _LanguageOption({required this.label, required this.locale});

  @override
  Widget build(BuildContext context) {
    final currentLocale = context.watch<LocaleCubit>().state;
    final isSelected = currentLocale.languageCode == locale.languageCode;
    final secondary = Theme.of(context).colorScheme.secondary;

    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            context.read<LocaleCubit>().setLocale(locale);
            Navigator.pop(context);
          },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color:
                  isSelected
                      ? secondary.withValues(alpha: 0.1)
                      : Colors.transparent,
              border:
                  isSelected
                      ? Border.all(color: secondary.withValues(alpha: 0.3))
                      : null,
            ),
            child: Row(
              children: [
                Text(
                  label,
                  style: GoogleFonts.rajdhani(
                    color:
                        isSelected
                            ? secondary
                            : Theme.of(context).colorScheme.onSurface,
                    fontSize: 16,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                  ),
                ),
                const Spacer(),
                if (isSelected)
                  Icon(Icons.check_circle_rounded, color: secondary, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Background Option ────────────────────────────────────────────────

class _BackgroundOption extends StatelessWidget {
  final String label;
  final AppBackgroundType type;
  final ValueChanged<AppBackgroundType> onSelected;

  const _BackgroundOption({
    required this.label,
    required this.type,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final settingsStore = getIt<AppSettingsStore>();
    final isSelected = settingsStore.value.backgroundType == type;
    final tertiary = Theme.of(context).colorScheme.tertiary;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => onSelected(type),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color:
                  isSelected
                      ? tertiary.withValues(alpha: 0.1)
                      : Colors.transparent,
              border:
                  isSelected
                      ? Border.all(color: tertiary.withValues(alpha: 0.3))
                      : null,
            ),
            child: Row(
              children: [
                Text(
                  label,
                  style: GoogleFonts.rajdhani(
                    color:
                        isSelected
                            ? tertiary
                            : Theme.of(context).colorScheme.onSurface,
                    fontSize: 16,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                  ),
                ),
                const Spacer(),
                if (isSelected)
                  Icon(Icons.check_circle_rounded, color: tertiary, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
