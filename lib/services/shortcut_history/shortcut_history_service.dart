import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:shortlink/models/shortcut_entry.dart';
import 'package:shortlink/services/shortcut_history/shortcut_history_service_interface.dart';

/// [IShortcutHistoryService] backed by [SharedPreferences].
///
/// Entries are stored as a JSON array under a single preferences key,
/// newest first. Saving replaces any existing entry with the same
/// [ShortcutEntry.alias] instead of duplicating it.
class ShortcutHistoryService implements IShortcutHistoryService {
  static const _historyKey = 'shortcut_history';

  final SharedPreferences _prefs;

  ShortcutHistoryService(this._prefs);

  @override
  Future<ShortcutHistoryResult> getHistory() async {
    try {
      final raw = _prefs.getString(_historyKey);
      if (raw == null || raw.isEmpty) {
        return (data: <ShortcutEntry>[], error: null);
      }

      final list = jsonDecode(raw) as List<dynamic>;
      final entries = list
          .map((e) => ShortcutEntry.fromJson(e as Map<String, dynamic>))
          .toList();

      return (data: entries, error: null);
    } catch (e) {
      return (data: null, error: 'Failed to load history: ${e.toString()}');
    }
  }

  @override
  Future<String?> saveEntry(ShortcutEntry entry) async {
    try {
      final current = await getHistory();
      final existing = current.data ?? <ShortcutEntry>[];

      final updated = [
        entry,
        ...existing.where((e) => e.alias != entry.alias),
      ];

      await _prefs.setString(
        _historyKey,
        jsonEncode(updated.map((e) => e.toJson()).toList()),
      );

      return null;
    } catch (e) {
      return 'Failed to save history: ${e.toString()}';
    }
  }

  @override
  Future<String?> clearHistory() async {
    try {
      await _prefs.remove(_historyKey);
      return null;
    } catch (e) {
      return 'Failed to clear history: ${e.toString()}';
    }
  }
}
