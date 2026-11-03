part of 'settings_page.dart';

// ── Appearance Section ───────────────────────────────────────────────

class _SettingsAppearanceSection extends StatelessWidget {
  final AppSettings settings;
  final ValueChanged<AppSettings> onUpdate;

  const _SettingsAppearanceSection({
    required this.settings,
    required this.onUpdate,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final themeCubit = getIt<ThemeCubit>();
    final scheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Section Header ──
        StaggeredEntry(
          delay: const Duration(milliseconds: 100),
          child: NeonSectionHeader(
            label: l10n.appearance,
            icon: Icons.palette_rounded,
            color: scheme.secondary,
          ),
        ),
        const SizedBox(height: 12),

        // Language
        StaggeredEntry(
          delay: const Duration(milliseconds: 150),
          child: BlocBuilder<LocaleCubit, Locale>(
            builder: (context, locale) {
              return NeonCard(
                glowColor: scheme.secondary,
                glowIntensity: 0.04,
                onTap: () => _showLanguageDialog(context),
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    _NeonIconCircle(
                      icon: Icons.language_rounded,
                      color: scheme.secondary,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.settingsLanguage,
                            style: GoogleFonts.outfit(
                              color: scheme.onSurface,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            _getLanguageName(locale.languageCode, l10n),
                            style: GoogleFonts.outfit(
                              color: scheme.onSurfaceVariant,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: scheme.secondary.withValues(alpha: 0.4),
                      size: 20,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),

        // Theme
        StaggeredEntry(
          delay: const Duration(milliseconds: 200),
          child: NeonCard(
            glowColor: scheme.primary,
            glowIntensity: 0.04,
            padding: const EdgeInsets.all(14),
            child: BlocBuilder<ThemeCubit, ThemeMode>(
              builder: (context, mode) {
                return Row(
                  children: [
                    _NeonIconCircle(
                      icon:
                          mode == ThemeMode.dark
                              ? Icons.dark_mode_rounded
                              : Icons.light_mode_rounded,
                      color: scheme.primary,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.theme,
                            style: GoogleFonts.outfit(
                              color: scheme.onSurface,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            _getThemeName(mode, l10n),
                            style: GoogleFonts.outfit(
                              color: scheme.onSurfaceVariant,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    _buildThemeToggle(context, themeCubit),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildThemeToggle(BuildContext context, ThemeCubit themeCubit) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _themeButton(
            context,
            icon: Icons.dark_mode_rounded,
            isSelected: themeCubit.state == ThemeMode.dark,
            onTap: () => themeCubit.setTheme(ThemeMode.dark),
          ),
          _themeButton(
            context,
            icon: Icons.light_mode_rounded,
            isSelected: themeCubit.state == ThemeMode.light,
            onTap: () => themeCubit.setTheme(ThemeMode.light),
          ),
          _themeButton(
            context,
            icon: Icons.brightness_auto_rounded,
            isSelected: themeCubit.state == ThemeMode.system,
            onTap: () => themeCubit.setTheme(ThemeMode.system),
          ),
        ],
      ),
    );
  }

  Widget _themeButton(
    BuildContext context, {
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color:
              isSelected
                  ? Theme.of(context).colorScheme.primary
                  : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          boxShadow:
              isSelected
                  ? [
                    BoxShadow(
                      color: Theme.of(
                        context,
                      ).colorScheme.primary.withValues(alpha: 0.3),
                      blurRadius: 8,
                    ),
                  ]
                  : [],
        ),
        child: Icon(
          icon,
          size: 18,
          color:
              isSelected
                  ? Theme.of(context).colorScheme.onPrimary
                  : Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }

  String _getThemeName(ThemeMode mode, AppLocalizations l10n) {
    return switch (mode) {
      ThemeMode.dark => l10n.darkTheme,
      ThemeMode.light => l10n.lightTheme,
      ThemeMode.system => l10n.systemTheme,
    };
  }

  String _getLanguageName(String code, AppLocalizations l10n) {
    switch (code) {
      case 'tr':
        return l10n.languageTurkish;
      case 'ku':
        return l10n.languageKurdish;
      case 'de':
        return l10n.languageGerman;
      case 'en':
      default:
        return l10n.languageEnglish;
    }
  }

  void _showLanguageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) {
        final l10n = AppLocalizations.of(ctx)!;
        return AlertDialog(
          backgroundColor: Theme.of(ctx).colorScheme.surfaceContainerHigh,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(
              color: Theme.of(
                ctx,
              ).colorScheme.secondary.withValues(alpha: 0.15),
            ),
          ),
          title: NeonText(
            l10n.settingsLanguage,
            style: GoogleFonts.outfit(
              fontSize: 14,
              color: Theme.of(ctx).colorScheme.secondary,
            ),
            glowRadius: 4,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _LanguageOption(
                label: l10n.languageEnglish,
                locale: const Locale('en'),
              ),
              _LanguageOption(
                label: l10n.languageTurkish,
                locale: const Locale('tr'),
              ),
              _LanguageOption(
                label: l10n.languageKurdish,
                locale: const Locale('ku'),
              ),
              _LanguageOption(
                label: l10n.languageGerman,
                locale: const Locale('de'),
              ),
              const Divider(height: 16),
              _SystemLanguageOption(),
            ],
          ),
        );
      },
    );
  }
}
