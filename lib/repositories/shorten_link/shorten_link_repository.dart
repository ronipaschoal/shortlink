import 'package:shortlink/repositories/shorten_link/dtos/shorten_link_request_dto.dart';
import 'package:shortlink/repositories/shorten_link/dtos/shorten_link_response_dto.dart';
import 'package:shortlink/repositories/shorten_link/shorten_link_repository_interface.dart';
import 'package:shortlink/services/shorten_link/shorten_link_service_interface.dart';

class ShortenLinkRepository implements IShortenLinkRepository {
  final IShortenLinkService _service;

  ShortenLinkRepository(this._service);

  @override
  Future<ShortenLinkResponseDto> shortenLink(
    ShortenLinkRequestDto shortenLinkRequestDto,
  ) {
    return _service.shortenLink(shortenLinkRequestDto);
  }
}
