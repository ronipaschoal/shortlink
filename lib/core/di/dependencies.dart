import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shortlink/core/network/dio_http_client.dart';
import 'package:shortlink/core/network/http_client_interface.dart';
import 'package:shortlink/repositories/shorten_link/shorten_link_repository.dart';
import 'package:shortlink/repositories/shorten_link/shorten_link_repository_interface.dart';
import 'package:shortlink/services/shortcut_history/shortcut_history_service.dart';
import 'package:shortlink/services/shortcut_history/shortcut_history_service_interface.dart';
import 'package:shortlink/services/shorten_link/shorten_link_service.dart';
import 'package:shortlink/services/shorten_link/shorten_link_service_interface.dart';

sealed class Dependencies {
  static final _getIt = GetIt.instance;

  static T resolve<T extends Object>({String? instanceName}) =>
      _getIt.get<T>(instanceName: instanceName);

  static Future<void> registerInstances() async {
    // 1. Dio Driver
    _getIt.registerLazySingleton<Dio>(
      () => Dio(
        BaseOptions(
          baseUrl: 'https://url-shortener-server.onrender.com/api/alias',
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      ),
    );

    // 2. HTTP Client Adapter
    _getIt.registerLazySingleton<IHttpClient>(
      () => DioHttpClient(_getIt<Dio>()),
    );

    // 3. Services
    _getIt.registerLazySingleton<IShortenLinkService>(
      () => ShortenLinkService(_getIt<IHttpClient>()),
    );

    // 4. Repositories
    _getIt.registerLazySingleton<IShortenLinkRepository>(
      () => ShortenLinkRepository(_getIt<IShortenLinkService>()),
    );

    // 5. Local storage — shortcut history
    final prefs = await SharedPreferences.getInstance();
    _getIt.registerLazySingleton<IShortcutHistoryService>(
      () => ShortcutHistoryService(prefs),
    );
  }
}
