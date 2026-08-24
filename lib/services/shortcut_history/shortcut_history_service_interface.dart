import 'package:shortlink/core/utils/service_result.dart';
import 'package:shortlink/models/shortcut_entry.dart';

/// Outcome of a [IShortcutHistoryService.getHistory] call.
typedef ShortcutHistoryResult = ServiceResult<List<ShortcutEntry>>;

/// Persists the user's shortened-link history locally.
abstract interface class IShortcutHistoryService {
  /// Returns all saved shortcut entries, most recent first.
  ///
  /// Never throws: read and parsing failures are reported through the
  /// returned [ShortcutHistoryResult.error] instead.
  Future<ShortcutHistoryResult> getHistory();

  /// Saves a new entry, replacing any existing entry with the same alias.
  ///
  /// Never throws: returns a display-ready error message on failure, or
  /// null on success.
  Future<String?> saveEntry(ShortcutEntry entry);

  /// Clears all saved shortcut entries.
  ///
  /// Never throws: returns a display-ready error message on failure, or
  /// null on success.
  Future<String?> clearHistory();
}
