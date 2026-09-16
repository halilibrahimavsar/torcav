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
                            style: GoogleFonts.rajdhani(
                              color: scheme.onSurface,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            _getLanguageName(locale.languageCode, l10n),
                            style: GoogleFonts.rajdhani(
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
                            style: GoogleFonts.rajdhani(
                              color: scheme.onSurface,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            _getThemeName(mode, l10n),
                            style: GoogleFonts.rajdhani(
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
        const SizedBox(height: 8),

        // Background Style
        StaggeredEntry(
          delay: const Duration(milliseconds: 250),
          child: NeonCard(
            glowColor: scheme.tertiary,
            glowIntensity: 0.04,
            onTap: () => _showBackgroundStyleDialog(context),
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                _NeonIconCircle(
                  icon: Icons.wallpaper_rounded,
                  color: scheme.tertiary,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.settingsBackgroundStyle,
                        style: GoogleFonts.rajdhani(
                          color: scheme.onSurface,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        _getBackgroundTypeName(settings.backgroundType, l10n),
                        style: GoogleFonts.rajdhani(
                          color: scheme.onSurfaceVariant,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  color: scheme.tertiary.withValues(alpha: 0.4),
                  size: 20,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),

        // ── Pro Mode Toggle (Two-Persona UX) ──
        StaggeredEntry(
          delay: const Duration(milliseconds: 280),
          child: NeonCard(
            glowColor: scheme.primary,
            glowIntensity: settings.isProMode ? 0.12 : 0.04,
            padding: const EdgeInsets.all(14),
            child: SwitchListTile(
              contentPadding: EdgeInsets.zero,
              secondary: _NeonIconCircle(
                icon: Icons.insights_rounded,
                color: scheme.primary,
              ),
              title: Row(
                children: [
                  Text(
                    'PRO MODE',
                    style: GoogleFonts.orbitron(
                      color: scheme.onSurface,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(width: 8),
                  NeonChip(
                    label: settings.isProMode ? 'ACTIVE' : 'OFF',
                    color: settings.isProMode ? scheme.primary : scheme.outline,
                  ),
                ],
              ),
              subtitle: Text(
                'Show raw dBm RSSI, CIDR subnets, DFS channels, and deep telemetry',
                style: GoogleFonts.rajdhani(
                  color: scheme.onSurfaceVariant,
                  fontSize: 12,
                ),
              ),
              value: settings.isProMode,
              onChanged: (val) {
                onUpdate(settings.copyWith(isProMode: val));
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
            style: GoogleFonts.orbitron(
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

  void _showBackgroundStyleDialog(BuildContext context) {
    final l10n = context.l10n;
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: Theme.of(ctx).colorScheme.surfaceContainerHigh,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(
              color: Theme.of(ctx).colorScheme.tertiary.withValues(alpha: 0.15),
            ),
          ),
          title: NeonText(
            l10n.settingsBackgroundStyle,
            style: GoogleFonts.orbitron(
              fontSize: 14,
              color: Theme.of(ctx).colorScheme.tertiary,
            ),
            glowRadius: 4,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _BackgroundOption(
                label: l10n.backgroundAegisShield,
                type: AppBackgroundType.aegisShield,
                onSelected: (type) {
                  onUpdate(settings.copyWith(backgroundType: type));
                  Navigator.pop(ctx);
                },
              ),
              _BackgroundOption(
                label: l10n.backgroundQuantumMesh,
                type: AppBackgroundType.quantumMesh,
                onSelected: (type) {
                  onUpdate(settings.copyWith(backgroundType: type));
                  Navigator.pop(ctx);
                },
              ),
              _BackgroundOption(
                label: l10n.backgroundSignalTopography,
                type: AppBackgroundType.signalTopography,
                onSelected: (type) {
                  onUpdate(settings.copyWith(backgroundType: type));
                  Navigator.pop(ctx);
                },
              ),
              _BackgroundOption(
                label: l10n.backgroundNeomorphic,
                type: AppBackgroundType.neomorphic,
                onSelected: (type) {
                  onUpdate(settings.copyWith(backgroundType: type));
                  Navigator.pop(ctx);
                },
              ),
              _BackgroundOption(
                label: l10n.backgroundClassic,
                type: AppBackgroundType.classic,
                onSelected: (type) {
                  onUpdate(settings.copyWith(backgroundType: type));
                  Navigator.pop(ctx);
                },
              ),
              _BackgroundOption(
                label: l10n.backgroundAuroraMesh,
                type: AppBackgroundType.auroraMesh,
                onSelected: (type) {
                  onUpdate(settings.copyWith(backgroundType: type));
                  Navigator.pop(ctx);
                },
              ),
              _BackgroundOption(
                label: l10n.backgroundHoloSphere,
                type: AppBackgroundType.holoSphere,
                onSelected: (type) {
                  onUpdate(settings.copyWith(backgroundType: type));
                  Navigator.pop(ctx);
                },
              ),
              _BackgroundOption(
                label: l10n.backgroundNeuralPulse,
                type: AppBackgroundType.neuralPulse,
                onSelected: (type) {
                  onUpdate(settings.copyWith(backgroundType: type));
                  Navigator.pop(ctx);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  String _getBackgroundTypeName(AppBackgroundType type, AppLocalizations l10n) {
    return switch (type) {
      AppBackgroundType.neomorphic => l10n.backgroundNeomorphic,
      AppBackgroundType.classic => l10n.backgroundClassic,
      AppBackgroundType.auroraMesh => l10n.backgroundAuroraMesh,
      AppBackgroundType.holoSphere => l10n.backgroundHoloSphere,
      AppBackgroundType.neuralPulse => l10n.backgroundNeuralPulse,
      AppBackgroundType.aegisShield => l10n.backgroundAegisShield,
      AppBackgroundType.signalTopography => l10n.backgroundSignalTopography,
      AppBackgroundType.quantumMesh => l10n.backgroundQuantumMesh,
    };
  }
}
