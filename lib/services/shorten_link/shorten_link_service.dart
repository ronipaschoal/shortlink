import 'package:shortlink/core/network/http_client_interface.dart';
import 'package:shortlink/repositories/shorten_link/dtos/shorten_link_request_dto.dart';
import 'package:shortlink/repositories/shorten_link/dtos/shorten_link_response_dto.dart';
import 'package:shortlink/services/shorten_link/shorten_link_service_interface.dart';

class ShortenLinkService implements IShortenLinkService {
  final IHttpClient _client;

  ShortenLinkService(this._client);

  @override
  Future<ShortenLinkResponseDto> shortenLink(
    ShortenLinkRequestDto shortenLinkRequestDto,
  ) async {
    final response = await _client.post<Map<String, dynamic>>(
      '',
      data: shortenLinkRequestDto.toJson(),
    );

    final data = response.data;
    if (data == null) {
      throw Exception('Empty response received from shorten link service');
    }

    return ShortenLinkResponseDto.fromJson(data);
  }
}
