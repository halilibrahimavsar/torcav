import 'package:flutter/material.dart';

import '../app_typography.dart';

/// Opens a [PlainSheet]: one title, one sentence, the content. Every sheet in
/// the app goes through here so they share a shape and clear the status bar.
Future<T?> showPlainSheet<T>(
  BuildContext context, {
  required String title,
  String? message,
  required List<Widget> Function(BuildContext sheetContext) children,
}) {
  return showModalBottomSheet<T>(
    context: context,
    // Over the tab bar, not squeezed above it.
    useRootNavigator: true,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder:
        (sheetContext) => PlainSheet(
          title: title,
          message: message,
          children: children(sheetContext),
        ),
  );
}

class PlainSheet extends StatelessWidget {
  const PlainSheet({
    super.key,
    required this.title,
    this.message,
    required this.children,
  });

  final String title;
  final String? message;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = message;
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        24,
        0,
        24,
        24 +
            MediaQuery.viewPaddingOf(context).bottom +
            MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            header: true,
            child: Text(
              title,
              style: context.type.hero.copyWith(
                fontSize: 24,
                color: scheme.onSurface,
              ),
            ),
          ),
          if (text != null) ...[
            const SizedBox(height: 6),
            Text(
              text,
              style: context.type.body.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }
}
