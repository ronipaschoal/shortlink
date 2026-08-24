import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shortlink/core/di/dependencies.dart';
import 'package:shortlink/core/utils/shortcut_entry_lookup.dart';
import 'package:shortlink/core/utils/url_validator.dart';
import 'package:shortlink/models/shortcut_entry.dart';
import 'package:shortlink/repositories/shorten_link/dtos/shorten_link_request_dto.dart';
import 'package:shortlink/repositories/shorten_link/shorten_link_repository_interface.dart';
import 'package:shortlink/services/shortcut_history/shortcut_history_service_interface.dart';

part 'shorten_link_state.dart';

class ShortenLinkViewModel extends Cubit<ShortenLinkState> {
  final IShortenLinkRepository _repository;
  final IShortcutHistoryService _historyService;

  ShortenLinkViewModel({
    IShortenLinkRepository? repository,
    IShortcutHistoryService? historyService,
  }) : _repository =
           repository ?? Dependencies.resolve<IShortenLinkRepository>(),
       _historyService =
           historyService ?? Dependencies.resolve<IShortcutHistoryService>(),
       super(ShortenLinkInitialState());

  Future<void> loadHistory() async {
    final (:data, :error) = await _historyService.getHistory();

    if (error != null) {
      emit(ShortenLinkErrorState(error, data ?? const []));
      return;
    }

    emit(ShortenLinkSuccessState(null, data ?? const []));
  }

  Future<void> clearHistory() async {
    final error = await _historyService.clearHistory();

    if (error != null) {
      final history = await _historyService.getHistory();
      emit(ShortenLinkErrorState(error, history.data ?? const []));
      return;
    }

    await loadHistory();
  }

  Future<void> shortenLink(String url) async {
    emit(ShortenLinkLoadingState());

    if (!isValidUrl(url)) {
      final history = await _historyService.getHistory();
      emit(
        ShortenLinkErrorState(
          'Enter a valid URL, including the http:// or https:// scheme.',
          history.data ?? const [],
        ),
      );
      return;
    }

    final history = await _historyService.getHistory();

    if (history.error != null) {
      emit(ShortenLinkErrorState(history.error!, const []));
      return;
    }

    final currentHistory = history.data ?? const <ShortcutEntry>[];
    final existingEntry = findEntryForUrl(currentHistory, url);

    if (existingEntry != null) {
      emit(ShortenLinkSuccessState(existingEntry.shortUrl, currentHistory));
      return;
    }

    final request = ShortenLinkRequestDto(url: url);
    final (:data, :error) = await _repository.shortenLink(request);

    if (error != null || data == null) {
      emit(
        ShortenLinkErrorState(
          error ?? 'Failed to shorten the link: unknown error',
          currentHistory,
        ),
      );
      return;
    }

    final saveError = await _historyService.saveEntry(
      ShortcutEntry(
        alias: data.alias,
        shortUrl: data.links.short,
        originalUrl: url,
      ),
    );

    final updatedHistory = await _historyService.getHistory();

    if (saveError != null || updatedHistory.error != null) {
      emit(
        ShortenLinkErrorState(
          saveError ?? updatedHistory.error!,
          updatedHistory.data ?? const [],
        ),
      );
      return;
    }

    emit(
      ShortenLinkSuccessState(
        data.links.short,
        updatedHistory.data ?? const [],
      ),
    );
  }
}
