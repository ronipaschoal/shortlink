import 'package:flutter_test/flutter_test.dart';
import 'package:shortlink/repositories/shorten_link/dtos/shorten_link_response_dto.dart';

void main() {
  group('ShortenLinkLinksDto', () {
    test('fromJson parses self and short', () {
      final dto = ShortenLinkLinksDto.fromJson({
        'self': 'https://example.com',
        'short': 'https://short.io/abc123',
      });

      expect(dto.self, 'https://example.com');
      expect(dto.short, 'https://short.io/abc123');
    });

    test('fromJson defaults missing fields to an empty string', () {
      final dto = ShortenLinkLinksDto.fromJson({});

      expect(dto.self, '');
      expect(dto.short, '');
    });

    test('toJson serializes self and short', () {
      const dto = ShortenLinkLinksDto(
        self: 'https://example.com',
        short: 'https://short.io/abc123',
      );

      expect(dto.toJson(), {
        'self': 'https://example.com',
        'short': 'https://short.io/abc123',
      });
    });
  });

  group('ShortenLinkResponseDto', () {
    test('fromJson reads links nested under "_links"', () {
      final dto = ShortenLinkResponseDto.fromJson({
        'alias': 'abc123',
        '_links': {
          'self': 'https://example.com',
          'short': 'https://short.io/abc123',
        },
      });

      expect(dto.alias, 'abc123');
      expect(dto.links.self, 'https://example.com');
      expect(dto.links.short, 'https://short.io/abc123');
    });

    test('fromJson falls back to links nested under "links"', () {
      final dto = ShortenLinkResponseDto.fromJson({
        'alias': 'abc123',
        'links': {
          'self': 'https://example.com',
          'short': 'https://short.io/abc123',
        },
      });

      expect(dto.links.self, 'https://example.com');
      expect(dto.links.short, 'https://short.io/abc123');
    });

    test('fromJson defaults to empty links when neither key is present', () {
      final dto = ShortenLinkResponseDto.fromJson({'alias': 'abc123'});

      expect(dto.links.self, '');
      expect(dto.links.short, '');
    });

    test('fromJson defaults alias to an empty string when missing', () {
      final dto = ShortenLinkResponseDto.fromJson({});

      expect(dto.alias, '');
    });

    test('toJson serializes alias and links under "_links"', () {
      const dto = ShortenLinkResponseDto(
        alias: 'abc123',
        links: ShortenLinkLinksDto(
          self: 'https://example.com',
          short: 'https://short.io/abc123',
        ),
      );

      expect(dto.toJson(), {
        'alias': 'abc123',
        '_links': {
          'self': 'https://example.com',
          'short': 'https://short.io/abc123',
        },
      });
    });
  });
}
