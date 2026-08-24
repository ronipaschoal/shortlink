import 'package:flutter_test/flutter_test.dart';
import 'package:shortlink/repositories/shorten_link/dtos/shorten_link_request_dto.dart';

void main() {
  test('toJson serializes the url', () {
    const dto = ShortenLinkRequestDto(url: 'https://example.com');

    expect(dto.toJson(), {'url': 'https://example.com'});
  });

  test('fromJson parses the url', () {
    final dto = ShortenLinkRequestDto.fromJson({'url': 'https://example.com'});

    expect(dto.url, 'https://example.com');
  });
}
