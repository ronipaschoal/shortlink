import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:shortlink/core/di/dependencies.dart';
import 'package:shortlink/core/network/http_client_interface.dart';
import 'package:shortlink/repositories/shorten_link/shorten_link_repository_interface.dart';
import 'package:shortlink/services/shortcut_history/shortcut_history_service_interface.dart';
import 'package:shortlink/services/shorten_link/shorten_link_service_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final getIt = GetIt.instance;

  setUp(() async {
    await getIt.reset();

    SharedPreferences.setMockInitialValues({});
  });

  tearDown(() async {
    await getIt.reset();
  });

  group('Dependencies.registerInstances', () {
    test('should register all dependencies', () async {
      await Dependencies.registerInstances();

      expect(getIt.isRegistered<Dio>(), isTrue);
      expect(getIt.isRegistered<IHttpClient>(), isTrue);
      expect(getIt.isRegistered<IShortenLinkService>(), isTrue);
      expect(getIt.isRegistered<IShortenLinkRepository>(), isTrue);
      expect(getIt.isRegistered<IShortcutHistoryService>(), isTrue);
    });

    test('should resolve Dio instance', () async {
      await Dependencies.registerInstances();

      final dio = Dependencies.resolve<Dio>();

      expect(dio, isA<Dio>());
    });

    test('should resolve IHttpClient instance', () async {
      await Dependencies.registerInstances();

      final httpClient = Dependencies.resolve<IHttpClient>();

      expect(httpClient, isA<IHttpClient>());
    });

    test('should resolve IShortenLinkService instance', () async {
      await Dependencies.registerInstances();

      final service = Dependencies.resolve<IShortenLinkService>();

      expect(service, isA<IShortenLinkService>());
    });

    test('should resolve IShortenLinkRepository instance', () async {
      await Dependencies.registerInstances();

      final repository = Dependencies.resolve<IShortenLinkRepository>();

      expect(repository, isA<IShortenLinkRepository>());
    });

    test('should resolve IShortcutHistoryService instance', () async {
      await Dependencies.registerInstances();

      final service = Dependencies.resolve<IShortcutHistoryService>();

      expect(service, isA<IShortcutHistoryService>());
    });
  });

  test('should configure Dio correctly', () async {
    await Dependencies.registerInstances();

    final dio = Dependencies.resolve<Dio>();

    expect(
      dio.options.baseUrl,
      'https://url-shortener-server.onrender.com/api/alias',
    );

    expect(dio.options.connectTimeout, const Duration(seconds: 15));

    expect(dio.options.receiveTimeout, const Duration(seconds: 15));

    expect(dio.options.headers['Content-Type'], 'application/json');

    expect(dio.options.headers['Accept'], 'application/json');
  });

  test('should return the same Dio instance', () async {
    await Dependencies.registerInstances();

    final first = Dependencies.resolve<Dio>();
    final second = Dependencies.resolve<Dio>();

    expect(identical(first, second), isTrue);
  });
}
