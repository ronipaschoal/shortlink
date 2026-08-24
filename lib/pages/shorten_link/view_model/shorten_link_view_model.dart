import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shortlink/core/di/dependencies.dart';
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
    final history = await _historyService.getHistory();
    emit(ShortenLinkSuccessState(null, history));
  }

  Future<void> clearHistory() async {
    await _historyService.clearHistory();
    await loadHistory();
  }

  Future<void> shortenLink(String url) async {
    emit(ShortenLinkLoadingState());

    try {
      final request = ShortenLinkRequestDto(url: url);
      final (:data, :error) = await _repository.shortenLink(request);

      if (error != null || data == null) {
        emit(
          ShortenLinkErrorState(
            error ?? 'Failed to shorten the link: unknown error',
            await _historyService.getHistory(),
          ),
        );
        return;
      }

      await _historyService.saveEntry(
        ShortcutEntry(
          alias: data.alias,
          shortUrl: data.links.short,
          originalUrl: url,
        ),
      );

      emit(
        ShortenLinkSuccessState(
          data.links.short,
          await _historyService.getHistory(),
        ),
      );
    } catch (e) {
      emit(
        ShortenLinkErrorState(
          'Failed to shorten the link: ${e.toString()}',
          await _historyService.getHistory(),
        ),
      );
    }
  }
}
