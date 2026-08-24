import 'package:shortlink/models/shortcut_entry.dart';

/// Persists the user's shortened-link history locally.
abstract interface class IShortcutHistoryService {
  /// Returns all saved shortcut entries, most recent first.
  Future<List<ShortcutEntry>> getHistory();

  /// Saves a new entry, replacing any existing entry with the same alias.
  Future<void> saveEntry(ShortcutEntry entry);

  /// Clears all saved shortcut entries.
  Future<void> clearHistory();
}
