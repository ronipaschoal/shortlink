import 'package:shortlink/models/shortcut_entry.dart';

/// Returns the entry in [history] whose [ShortcutEntry.originalUrl] matches
/// [url], or null if none does.
ShortcutEntry? findEntryForUrl(List<ShortcutEntry> history, String url) {
  for (final entry in history) {
    if (entry.originalUrl == url) return entry;
  }
  return null;
}
