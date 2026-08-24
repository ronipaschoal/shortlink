import 'package:shortlink/repositories/shorten_link/dtos/shorten_link_request_dto.dart';
import 'package:shortlink/repositories/shorten_link/dtos/shorten_link_response_dto.dart';

abstract interface class IShortenLinkRepository {
  Future<ShortenLinkResponseDto> shortenLink(
    ShortenLinkRequestDto shortenLinkRequestDto,
  );
}
