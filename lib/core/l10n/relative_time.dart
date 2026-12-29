import 'app_localizations.dart';

/// "12 min ago" / "5 h ago" / "3 d ago" for a past timestamp.
///
/// Shared so every surface that answers "when was this?" — the last diagnosis,
/// the operations rows — words it the same way and needs one set of strings
/// rather than a set each.
class RelativeTime {
  const RelativeTime._();

  static String format(AppLocalizations l10n, DateTime at, {DateTime? now}) {
    final elapsed = (now ?? DateTime.now()).difference(at);
    // Under a minute — or a slightly-future clock — is "just now", never
    // "0 min ago".
    if (elapsed.inMinutes < 1) return l10n.justNow;
    if (elapsed.inHours < 1) return l10n.timeAgoMinutes(elapsed.inMinutes);
    if (elapsed.inDays < 1) return l10n.timeAgoHours(elapsed.inHours);
    return l10n.timeAgoDays(elapsed.inDays);
  }
}
