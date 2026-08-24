import 'package:flutter_test/flutter_test.dart';
import 'package:shortlink/core/utils/url_validator.dart';

void main() {
  group('isValidUrl', () {
    test('accepts http and https URLs with a host', () {
      expect(isValidUrl('https://example.com'), isTrue);
      expect(isValidUrl('http://example.com'), isTrue);
    });

    test('rejects a URL without a scheme', () {
      expect(isValidUrl('example.com'), isFalse);
    });

    test('rejects an unsupported scheme', () {
      expect(isValidUrl('ftp://example.com'), isFalse);
    });

    test('rejects a URL without a host', () {
      expect(isValidUrl('https://'), isFalse);
    });

    test('rejects an empty or unparsable string', () {
      expect(isValidUrl(''), isFalse);
      expect(isValidUrl('not a url'), isFalse);
    });
  });
}
