import 'package:shortlink/repositories/shorten_link/dtos/shorten_link_request_dto.dart';
import 'package:shortlink/services/shorten_link/shorten_link_service_interface.dart';

abstract interface class IShortenLinkRepository {
  Future<ShortenLinkResult> shortenLink(
    ShortenLinkRequestDto shortenLinkRequestDto,
  );
}
