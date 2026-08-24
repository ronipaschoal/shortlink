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
  Future<List<ShortcutEntry>> getHistory() async {
    final raw = _prefs.getString(_historyKey);
    if (raw == null || raw.isEmpty) return [];

    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => ShortcutEntry.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> saveEntry(ShortcutEntry entry) async {
    final current = await getHistory();

    final updated = [
      entry,
      ...current.where((e) => e.alias != entry.alias),
    ];

    await _prefs.setString(
      _historyKey,
      jsonEncode(updated.map((e) => e.toJson()).toList()),
    );
  }

  @override
  Future<void> clearHistory() async {
    await _prefs.remove(_historyKey);
  }
}
