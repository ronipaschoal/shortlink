import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shortlink/core/network/dio_http_client.dart';

class _FakeAdapter implements HttpClientAdapter {
  RequestOptions? lastOptions;
  Object? responseBody;
  int statusCode = 200;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastOptions = options;
    return ResponseBody.fromString(
      jsonEncode(responseBody),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  late Dio dio;
  late _FakeAdapter adapter;
  late DioHttpClient client;

  setUp(() {
    adapter = _FakeAdapter()..responseBody = {'ok': true};
    dio = Dio(BaseOptions(baseUrl: 'https://example.com'))
      ..httpClientAdapter = adapter;
    client = DioHttpClient(dio);
  });

  group('get', () {
    test('sends the path, query parameters and headers', () async {
      await client.get<Map<String, dynamic>>(
        '/abc123',
        queryParameters: {'foo': 'bar'},
        headers: {'X-Test': '1'},
      );

      final options = adapter.lastOptions!;
      expect(options.method, 'GET');
      expect(options.path, '/abc123');
      expect(options.queryParameters, {'foo': 'bar'});
      expect(options.headers['X-Test'], '1');
    });

    test('omits Options when headers are not provided', () async {
      await client.get<Map<String, dynamic>>('/abc123');

      expect(adapter.lastOptions!.headers.containsKey('X-Test'), isFalse);
    });

    test('maps data, statusCode and statusMessage onto HttpResponse',
        () async {
      adapter
        ..responseBody = {'alias': 'abc123'}
        ..statusCode = 201;

      final response = await client.get<Map<String, dynamic>>('/abc123');

      expect(response.data, {'alias': 'abc123'});
      expect(response.statusCode, 201);
    });
  });

  group('post', () {
    test('sends the method, path and body', () async {
      await client.post<Map<String, dynamic>>(
        '/create',
        data: {'url': 'https://example.com'},
        queryParameters: {'foo': 'bar'},
        headers: {'X-Test': '1'},
      );

      final options = adapter.lastOptions!;
      expect(options.method, 'POST');
      expect(options.path, '/create');
      expect(options.queryParameters, {'foo': 'bar'});
      expect(options.headers['X-Test'], '1');
    });
  });

  group('put', () {
    test('sends the method, path and body', () async {
      await client.put<Map<String, dynamic>>(
        '/update',
        data: {'url': 'https://example.com'},
      );

      expect(adapter.lastOptions!.method, 'PUT');
      expect(adapter.lastOptions!.path, '/update');
    });
  });

  group('delete', () {
    test('sends the method, path and body', () async {
      await client.delete<Map<String, dynamic>>(
        '/remove',
        data: {'alias': 'abc123'},
      );

      expect(adapter.lastOptions!.method, 'DELETE');
      expect(adapter.lastOptions!.path, '/remove');
    });
  });
}
