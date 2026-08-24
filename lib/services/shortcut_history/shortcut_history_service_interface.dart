import 'package:shortlink/models/shortcut_entry.dart';

abstract interface class IShortcutHistoryService {
  /// Returns the last saved shortcut entries (up to 3), most recent first.
  Future<List<ShortcutEntry>> getHistory();

  /// Saves a new entry, keeping only the 3 most recent.
  Future<void> saveEntry(ShortcutEntry entry);

  /// Clears all saved shortcut entries.
  Future<void> clearHistory();
}
