import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shortlink/models/shortcut_entry.dart';
import 'package:shortlink/services/shortcut_history/shortcut_history_service.dart';

void main() {
  late SharedPreferences prefs;
  late ShortcutHistoryService service;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    service = ShortcutHistoryService(prefs);
  });

  test('getHistory returns an empty list when nothing was saved', () async {
    final result = await service.getHistory();

    expect(result.error, isNull);
    expect(result.data, isEmpty);
  });

  test('getHistory returns an error when the stored JSON is corrupted', () async {
    await prefs.setString('shortcut_history', 'not valid json');

    final result = await service.getHistory();

    expect(result.data, isNull);
    expect(result.error, contains('Failed to load history'));
  });

  test('saveEntry returns null and persists an entry retrievable via getHistory',
      () async {
    const entry = ShortcutEntry(
      alias: 'abc123',
      shortUrl: 'https://short.io/abc123',
      originalUrl: 'https://example.com',
    );

    expect(await service.saveEntry(entry), isNull);
    final history = (await service.getHistory()).data!;

    expect(history, hasLength(1));
    expect(history.first.alias, entry.alias);
    expect(history.first.shortUrl, entry.shortUrl);
    expect(history.first.originalUrl, entry.originalUrl);
  });

  test('saveEntry puts the newest entry first', () async {
    const first = ShortcutEntry(
      alias: 'first',
      shortUrl: 'https://short.io/first',
      originalUrl: 'https://example.com/first',
    );
    const second = ShortcutEntry(
      alias: 'second',
      shortUrl: 'https://short.io/second',
      originalUrl: 'https://example.com/second',
    );

    await service.saveEntry(first);
    await service.saveEntry(second);
    final history = (await service.getHistory()).data!;

    expect(history.map((e) => e.alias), [second.alias, first.alias]);
  });

  test('saveEntry keeps every entry, newest first', () async {
    for (var i = 0; i < 5; i++) {
      await service.saveEntry(
        ShortcutEntry(
          alias: 'alias$i',
          shortUrl: 'https://short.io/alias$i',
          originalUrl: 'https://example.com/$i',
        ),
      );
    }

    final history = (await service.getHistory()).data!;

    expect(history, hasLength(5));
    expect(history.map((e) => e.alias), [
      'alias4',
      'alias3',
      'alias2',
      'alias1',
      'alias0',
    ]);
  });

  test('saveEntry replaces an existing entry with the same alias', () async {
    await service.saveEntry(
      const ShortcutEntry(
        alias: 'abc123',
        shortUrl: 'https://short.io/abc123',
        originalUrl: 'https://example.com',
      ),
    );
    await service.saveEntry(
      const ShortcutEntry(
        alias: 'abc123',
        shortUrl: 'https://short.io/abc123',
        originalUrl: 'https://example.com/updated',
      ),
    );

    final history = (await service.getHistory()).data!;

    expect(history, hasLength(1));
    expect(history.first.originalUrl, 'https://example.com/updated');
  });

  test('clearHistory returns null and removes all persisted entries',
      () async {
    await service.saveEntry(
      const ShortcutEntry(
        alias: 'abc123',
        shortUrl: 'https://short.io/abc123',
        originalUrl: 'https://example.com',
      ),
    );

    expect(await service.clearHistory(), isNull);

    expect((await service.getHistory()).data, isEmpty);
  });
}
