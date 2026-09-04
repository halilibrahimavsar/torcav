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
    if (elapsed.inHours < 1) {
      // A future or just-now timestamp reads as "0 min ago" rather than a
      // negative figure.
      return l10n.timeAgoMinutes(elapsed.inMinutes.clamp(0, 59));
    }
    if (elapsed.inDays < 1) return l10n.timeAgoHours(elapsed.inHours);
    return l10n.timeAgoDays(elapsed.inDays);
  }
}
