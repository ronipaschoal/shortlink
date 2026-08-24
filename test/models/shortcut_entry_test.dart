import 'package:flutter_test/flutter_test.dart';
import 'package:shortlink/models/shortcut_entry.dart';

void main() {
  test('fromJson parses alias, shortUrl and originalUrl', () {
    final entry = ShortcutEntry.fromJson({
      'alias': 'abc123',
      'shortUrl': 'https://short.io/abc123',
      'originalUrl': 'https://example.com',
    });

    expect(entry.alias, 'abc123');
    expect(entry.shortUrl, 'https://short.io/abc123');
    expect(entry.originalUrl, 'https://example.com');
  });

  test('fromJson defaults missing fields to an empty string', () {
    final entry = ShortcutEntry.fromJson({});

    expect(entry.alias, '');
    expect(entry.shortUrl, '');
    expect(entry.originalUrl, '');
  });

  test('toJson serializes alias, shortUrl and originalUrl', () {
    const entry = ShortcutEntry(
      alias: 'abc123',
      shortUrl: 'https://short.io/abc123',
      originalUrl: 'https://example.com',
    );

    expect(entry.toJson(), {
      'alias': 'abc123',
      'shortUrl': 'https://short.io/abc123',
      'originalUrl': 'https://example.com',
    });
  });
}
