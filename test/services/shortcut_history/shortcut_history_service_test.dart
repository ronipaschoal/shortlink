import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shortlink/models/shortcut_entry.dart';
import 'package:shortlink/services/shortcut_history/shortcut_history_service.dart';

void main() {
  late ShortcutHistoryService service;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    service = ShortcutHistoryService(await SharedPreferences.getInstance());
  });

  test('getHistory returns an empty list when nothing was saved', () async {
    expect(await service.getHistory(), isEmpty);
  });

  test('saveEntry persists an entry retrievable via getHistory', () async {
    const entry = ShortcutEntry(
      alias: 'abc123',
      shortUrl: 'https://short.io/abc123',
      originalUrl: 'https://example.com',
    );

    await service.saveEntry(entry);
    final history = await service.getHistory();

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
    final history = await service.getHistory();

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

    final history = await service.getHistory();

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

    final history = await service.getHistory();

    expect(history, hasLength(1));
    expect(history.first.originalUrl, 'https://example.com/updated');
  });

  test('clearHistory removes all persisted entries', () async {
    await service.saveEntry(
      const ShortcutEntry(
        alias: 'abc123',
        shortUrl: 'https://short.io/abc123',
        originalUrl: 'https://example.com',
      ),
    );

    await service.clearHistory();

    expect(await service.getHistory(), isEmpty);
  });
}
