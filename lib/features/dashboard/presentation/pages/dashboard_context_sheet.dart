// Ağ bağlamı rozeti ve seçim sayfası.
//
// `part of` ile bölündü: sınıflar private kalsın diye — spektrum ve
// heatmap_canvas ile aynı kalıp.
part of 'dashboard_page.dart';

class _ContextSheetResult {
  final NetworkContextType? context;
  final bool reset;
  const _ContextSheetResult({this.context, this.reset = false});
}

Color _contextColor(NetworkContextType ctx, ColorScheme scheme) =>
    switch (ctx) {
      NetworkContextType.home => scheme.primary,
      NetworkContextType.public => scheme.error,
      NetworkContextType.guest => scheme.tertiary,
      NetworkContextType.unknown => scheme.onSurfaceVariant,
    };

IconData _contextIcon(NetworkContextType ctx) => switch (ctx) {
  NetworkContextType.home => Icons.home_rounded,
  NetworkContextType.public => Icons.public_rounded,
  NetworkContextType.guest => Icons.group_rounded,
  NetworkContextType.unknown => Icons.help_outline_rounded,
};

class _NetworkContextBadge extends StatelessWidget {
  final NetworkContextType context;
  final VoidCallback onTap;

  const _NetworkContextBadge({required this.context, required this.onTap});

  @override
  Widget build(BuildContext buildContext) {
    final scheme = Theme.of(buildContext).colorScheme;
    final color = _contextColor(context, scheme);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withValues(alpha: 0.4)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(_contextIcon(context), size: 14, color: color),
            const SizedBox(width: 8),
            Text(
              _getNetworkContextLabel(buildContext, context).toUpperCase(),
              style: buildContext.type.label.copyWith(color: color),
            ),
            const SizedBox(width: 6),
            Icon(
              Icons.tune_rounded,
              size: 12,
              color: color.withValues(alpha: 0.6),
            ),
          ],
        ),
      ),
    );
  }
}

class _NetworkContextSheet extends StatelessWidget {
  final NetworkContextType current;
  final String ssid;

  const _NetworkContextSheet({required this.current, required this.ssid});

  List<(NetworkContextType, String)> _options(AppLocalizations l10n) => [
    (NetworkContextType.home, l10n.networkContextHomeDesc),
    (NetworkContextType.public, l10n.networkContextPublicDesc),
    (NetworkContextType.guest, l10n.networkContextGuestDesc),
    (NetworkContextType.unknown, l10n.networkContextUnknownDesc),
  ];

  @override
  Widget build(BuildContext buildContext) {
    final l10n = AppLocalizations.of(buildContext)!;
    final scheme = Theme.of(buildContext).colorScheme;
    return DraggableScrollableSheet(
      initialChildSize: 0.55,
      minChildSize: 0.35,
      maxChildSize: 0.85,
      builder: (_, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            border: Border(
              top: BorderSide(color: scheme.primary.withValues(alpha: 0.2)),
            ),
          ),
          child: ListView(
            controller: scrollController,
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: scheme.onSurfaceVariant.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              NeonText(
                l10n.networkContextTitle,
                style: GoogleFonts.orbitron(
                  color: scheme.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
                glowRadius: 6,
              ),
              const SizedBox(height: 4),
              Text(
                ssid,
                style: GoogleFonts.rajdhani(
                  color: scheme.onSurfaceVariant,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 16),
              for (final option in _options(l10n))
                _ContextOption(
                  type: option.$1,
                  description: option.$2,
                  selected: option.$1 == current,
                  onTap: () {
                    Navigator.pop(
                      buildContext,
                      _ContextSheetResult(context: option.$1),
                    );
                  },
                ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () {
                  Navigator.pop(
                    buildContext,
                    const _ContextSheetResult(reset: true),
                  );
                },
                child: Text(
                  l10n.resetToInferred,
                  style: GoogleFonts.rajdhani(
                    color: scheme.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ContextOption extends StatelessWidget {
  final NetworkContextType type;
  final String description;
  final bool selected;
  final VoidCallback onTap;

  const _ContextOption({
    required this.type,
    required this.description,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = _contextColor(type, scheme);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color:
                  selected
                      ? color.withValues(alpha: 0.6)
                      : scheme.outlineVariant.withValues(alpha: 0.3),
              width: selected ? 2 : 1,
            ),
            color: selected ? color.withValues(alpha: 0.06) : null,
          ),
          child: Row(
            children: [
              Icon(_contextIcon(type), color: color, size: 22),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _getNetworkContextLabel(context, type).toUpperCase(),
                      style: GoogleFonts.orbitron(
                        color: color,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: GoogleFonts.rajdhani(
                        color: scheme.onSurface,
                        fontSize: 13,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
              if (selected)
                Icon(Icons.check_circle_rounded, color: color, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

String _getNetworkContextLabel(BuildContext context, NetworkContextType type) {
  final l10n = context.l10n;
  return switch (type.labelKey) {
    'networkContextHomeLabel' => l10n.networkContextHomeLabel,
    'networkContextPublicLabel' => l10n.networkContextPublicLabel,
    'networkContextGuestLabel' => l10n.networkContextGuestLabel,
    'networkContextUnknownLabel' => l10n.networkContextUnknownLabel,
    _ => type.labelKey,
  };
}
