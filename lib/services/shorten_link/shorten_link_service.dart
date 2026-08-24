import 'package:shortlink/core/network/endpoints.dart';
import 'package:shortlink/core/network/http_client_interface.dart';
import 'package:shortlink/repositories/shorten_link/dtos/shorten_link_request_dto.dart';
import 'package:shortlink/repositories/shorten_link/dtos/shorten_link_response_dto.dart';
import 'package:shortlink/services/shorten_link/shorten_link_service_interface.dart';

/// Calls the shorten-link API endpoint over [IHttpClient].
class ShortenLinkService implements IShortenLinkService {
  final IHttpClient _client;

  ShortenLinkService(this._client);

  @override
  Future<ShortenLinkResult> shortenLink(
    ShortenLinkRequestDto shortenLinkRequestDto,
  ) async {
    try {
      final response = await _client.post<Map<String, dynamic>>(
        Endpoints.shortenLink,
        data: shortenLinkRequestDto.toJson(),
      );

      final data = response.data;
      if (data == null) {
        return (
          data: null,
          error: 'Failed to shorten the link: empty response received',
        );
      }

      return (data: ShortenLinkResponseDto.fromJson(data), error: null);
    } catch (e) {
      return (data: null, error: 'Failed to shorten the link: ${e.toString()}');
    }
  }
}
