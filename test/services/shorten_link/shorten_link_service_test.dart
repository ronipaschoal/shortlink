import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shortlink/core/network/http_client_interface.dart';
import 'package:shortlink/core/network/http_response.dart';
import 'package:shortlink/repositories/shorten_link/dtos/shorten_link_request_dto.dart';
import 'package:shortlink/services/shorten_link/shorten_link_service.dart';

class _MockHttpClient extends Mock implements IHttpClient {}

void main() {
  late _MockHttpClient client;
  late ShortenLinkService service;

  setUp(() {
    client = _MockHttpClient();
    service = ShortenLinkService(client);
  });

  group('shortenLink', () {
    test('posts to the base path with the request body and parses the DTO',
        () async {
      when(() => client.post<Map<String, dynamic>>(
            '',
            data: {'url': 'https://example.com'},
          )).thenAnswer(
        (_) async => const HttpResponse(
          data: {
            'alias': 'abc123',
            '_links': {
              'self': 'https://example.com',
              'short': 'https://short.io/abc123',
            },
          },
        ),
      );

      final result = await service.shortenLink(
        const ShortenLinkRequestDto(url: 'https://example.com'),
      );

      expect(result.alias, 'abc123');
      expect(result.links.short, 'https://short.io/abc123');
    });

    test('throws when the response body is empty', () async {
      when(() => client.post<Map<String, dynamic>>(
            '',
            data: any(named: 'data'),
          )).thenAnswer((_) async => const HttpResponse(data: null));

      expect(
        () => service.shortenLink(
          const ShortenLinkRequestDto(url: 'https://example.com'),
        ),
        throwsException,
      );
    });
  });
}
