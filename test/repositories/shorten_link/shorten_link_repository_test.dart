import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shortlink/repositories/shorten_link/dtos/shorten_link_request_dto.dart';
import 'package:shortlink/repositories/shorten_link/dtos/shorten_link_response_dto.dart';
import 'package:shortlink/repositories/shorten_link/shorten_link_repository.dart';
import 'package:shortlink/services/shorten_link/shorten_link_service_interface.dart';

class _MockShortenLinkService extends Mock implements IShortenLinkService {}

void main() {
  late _MockShortenLinkService service;
  late ShortenLinkRepository repository;

  setUpAll(() {
    registerFallbackValue(const ShortenLinkRequestDto(url: ''));
  });

  setUp(() {
    service = _MockShortenLinkService();
    repository = ShortenLinkRepository(service);
  });

  test('shortenLink delegates to the service and returns its result',
      () async {
    const request = ShortenLinkRequestDto(url: 'https://example.com');
    const response = ShortenLinkResponseDto(
      alias: 'abc123',
      links: ShortenLinkLinksDto(
        self: 'https://example.com',
        short: 'https://short.io/abc123',
      ),
    );
    when(() => service.shortenLink(request)).thenAnswer(
      (_) async => (data: response, error: null),
    );

    final result = await repository.shortenLink(request);

    expect(result.data, response);
    expect(result.error, isNull);
    verify(() => service.shortenLink(request)).called(1);
  });
}
