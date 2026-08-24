import 'package:shortlink/core/utils/service_result.dart';
import 'package:shortlink/repositories/shorten_link/dtos/shorten_link_request_dto.dart';
import 'package:shortlink/repositories/shorten_link/dtos/shorten_link_response_dto.dart';

/// Outcome of a [IShortenLinkService.shortenLink] call.
typedef ShortenLinkResult = ServiceResult<ShortenLinkResponseDto>;

abstract interface class IShortenLinkService {
  /// Requests a shortened link for [shortenLinkRequestDto]'s URL.
  ///
  /// Never throws: network, response and parsing failures are all reported
  /// through the returned [ShortenLinkResult.error] instead.
  Future<ShortenLinkResult> shortenLink(
    ShortenLinkRequestDto shortenLinkRequestDto,
  );
}
