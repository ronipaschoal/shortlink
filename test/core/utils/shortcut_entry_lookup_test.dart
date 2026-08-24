import 'package:flutter_test/flutter_test.dart';
import 'package:shortlink/core/utils/shortcut_entry_lookup.dart';
import 'package:shortlink/models/shortcut_entry.dart';

void main() {
  group('findEntryForUrl', () {
    test('returns the entry whose originalUrl matches', () {
      const match = ShortcutEntry(
        alias: 'abc123',
        shortUrl: 'https://short.io/abc123',
        originalUrl: 'https://example.com',
      );
      const other = ShortcutEntry(
        alias: 'other',
        shortUrl: 'https://short.io/other',
        originalUrl: 'https://other.com',
      );

      final result = findEntryForUrl(
        [other, match],
        'https://example.com',
      );

      expect(result, same(match));
    });

    test('returns null when no entry matches', () {
      const entry = ShortcutEntry(
        alias: 'abc123',
        shortUrl: 'https://short.io/abc123',
        originalUrl: 'https://example.com',
      );

      final result = findEntryForUrl([entry], 'https://other.com');

      expect(result, isNull);
    });

    test('returns null for an empty history', () {
      expect(findEntryForUrl(const [], 'https://example.com'), isNull);
    });
  });
}
