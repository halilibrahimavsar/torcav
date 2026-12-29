part of 'settings_page.dart';

// ── Language and theme ──────────────────────────────────────────────

class _SettingsAppearanceSection extends StatelessWidget {
  const _SettingsAppearanceSection();

  static String _languageName(AppLocalizations l10n, String code) =>
      switch (code) {
        'tr' => l10n.languageTurkish,
        'ku' => l10n.languageKurdish,
        'de' => l10n.languageGerman,
        _ => l10n.languageEnglish,
      };

  static String _themeName(AppLocalizations l10n, ThemeMode mode) =>
      switch (mode) {
        ThemeMode.dark => l10n.darkTheme,
        ThemeMode.light => l10n.lightTheme,
        ThemeMode.system => l10n.systemDefault,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BlocBuilder<LocaleCubit, Locale>(
          builder:
              (context, locale) => _ValueRow(
                title: l10n.settingsLanguage,
                value: _languageName(l10n, locale.languageCode),
                onTap: () => _pickLanguage(context),
              ),
        ),
        BlocBuilder<ThemeCubit, ThemeMode>(
          bloc: getIt<ThemeCubit>(),
          builder:
              (context, mode) => _ValueRow(
                title: l10n.theme,
                value: _themeName(l10n, mode),
                onTap: () => _pickTheme(context, mode),
              ),
        ),
      ],
    );
  }

  void _pickTheme(BuildContext context, ThemeMode current) {
    final l10n = context.l10n;
    unawaited(
      showPlainSheet<void>(
        context,
        title: l10n.theme,
        children:
            (sheet) => [
              for (final mode in const [
                ThemeMode.system,
                ThemeMode.light,
                ThemeMode.dark,
              ])
                _ChoiceRow(
                  title: _themeName(l10n, mode),
                  selected: mode == current,
                  onTap: () {
                    getIt<ThemeCubit>().setTheme(mode);
                    Navigator.pop(sheet);
                  },
                ),
            ],
      ),
    );
  }

  void _pickLanguage(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<LocaleCubit>();
    unawaited(
      showPlainSheet<void>(
        context,
        title: l10n.settingsLanguage,
        children:
            (sheet) => [
              _ChoiceRow(
                title: l10n.systemDefault,
                selected: cubit.followsSystem,
                onTap: () {
                  cubit.followSystemLocale();
                  Navigator.pop(sheet);
                },
              ),
              for (final code in const ['tr', 'en', 'de', 'ku'])
                _ChoiceRow(
                  title: _languageName(l10n, code),
                  selected:
                      !cubit.followsSystem && cubit.state.languageCode == code,
                  onTap: () {
                    cubit.setLocale(Locale(code));
                    Navigator.pop(sheet);
                  },
                ),
            ],
      ),
    );
  }
}
