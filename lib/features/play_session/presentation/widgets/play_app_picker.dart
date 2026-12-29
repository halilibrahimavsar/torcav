import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/entities/play_app.dart';

typedef PlayIconLoader = Future<Uint8List?> Function(String package);

/// The app's own launcher icon, with a quiet stand-in until it is read.
class PlayAppIcon extends StatelessWidget {
  const PlayAppIcon({
    super.key,
    required this.package,
    required this.load,
    this.size = 40,
  });

  final String package;
  final PlayIconLoader load;
  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: size,
        child: FutureBuilder<Uint8List?>(
          future: load(package),
          builder: (context, icon) {
            final bytes = icon.data;
            if (bytes != null) {
              return Image.memory(bytes, gaplessPlayback: true);
            }
            return DecoratedBox(
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(size * 0.24),
              ),
              child: Icon(
                Icons.apps_rounded,
                size: size * 0.55,
                color: scheme.onSurfaceVariant,
              ),
            );
          },
        ),
      ),
    );
  }
}

/// One app out of the installed ones: games first, then calls, then the rest.
Future<PlayApp?> pickPlayApp(
  BuildContext context, {
  required List<PlayApp> apps,
  required PlayIconLoader load,
  PlayApp? selected,
}) => _sheet<PlayApp>(
  context,
  title: context.l10n.playPickApp,
  builder:
      (context, scroll) => _AppList(
        apps: apps,
        scroll: scroll,
        row:
            (app) => ListTile(
              leading: PlayAppIcon(package: app.package, load: load),
              title: Text(app.label),
              selected: app == selected,
              trailing:
                  app == selected ? const Icon(Icons.check_rounded) : null,
              onTap: () => Navigator.of(context).pop(app),
            ),
      ),
);

/// Which other apps stay online. Calls and messages are not listed: they
/// always do.
Future<void> pickKeepOpen(
  BuildContext context, {
  required List<PlayApp> apps,
  required PlayIconLoader load,
  required Set<String> initial,
  required ValueChanged<Set<String>> onChanged,
}) {
  var chosen = initial;
  return _sheet<void>(
    context,
    title: context.l10n.playKeepOpen,
    subtitle: context.l10n.playKeepOpenHint,
    builder:
        (context, scroll) => StatefulBuilder(
          builder:
              (context, setState) => _AppList(
                apps: [
                  for (final app in apps)
                    if (app.kind != PlayAppKind.talk) app,
                ],
                scroll: scroll,
                row:
                    (app) => CheckboxListTile(
                      secondary: PlayAppIcon(package: app.package, load: load),
                      title: Text(app.label),
                      value: chosen.contains(app.package),
                      onChanged: (on) {
                        setState(
                          () =>
                              chosen =
                                  on == true
                                      ? {...chosen, app.package}
                                      : ({...chosen}..remove(app.package)),
                        );
                        onChanged(chosen);
                      },
                    ),
              ),
        ),
  );
}

Future<T?> _sheet<T>(
  BuildContext context, {
  required String title,
  String? subtitle,
  required Widget Function(BuildContext, ScrollController) builder,
}) => showModalBottomSheet<T>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  useSafeArea: true,
  builder:
      (context) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.7,
        maxChildSize: 0.95,
        builder:
            (context, scroll) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                  child: Text(title, style: context.type.title),
                ),
                if (subtitle != null)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                    child: Text(
                      subtitle,
                      style: context.type.bodySmall.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                Expanded(child: builder(context, scroll)),
              ],
            ),
      ),
);

class _AppList extends StatelessWidget {
  const _AppList({required this.apps, required this.scroll, required this.row});

  final List<PlayApp> apps;
  final ScrollController scroll;
  final Widget Function(PlayApp) row;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final entries = <Object>[
      for (final kind in PlayAppKind.values)
        if (apps.any((a) => a.kind == kind)) ...[
          kind,
          ...apps.where((a) => a.kind == kind),
        ],
    ];
    return ListView.builder(
      controller: scroll,
      padding: EdgeInsets.only(
        bottom: 16 + MediaQuery.viewPaddingOf(context).bottom,
      ),
      itemCount: entries.length,
      itemBuilder: (context, i) {
        final entry = entries[i];
        if (entry is PlayApp) return row(entry);
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
          child: Text(
            _kindLabel(l10n, entry as PlayAppKind),
            style: context.type.label.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        );
      },
    );
  }

  static String _kindLabel(AppLocalizations l10n, PlayAppKind kind) =>
      switch (kind) {
        PlayAppKind.game => l10n.playGames,
        PlayAppKind.talk => l10n.playTalk,
        PlayAppKind.other => l10n.playOther,
      };
}
