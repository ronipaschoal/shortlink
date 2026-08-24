import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shortlink/models/shortcut_entry.dart';
import 'package:shortlink/pages/shorten_link/view_model/shorten_link_view_model.dart';
import 'package:shortlink/repositories/shorten_link/dtos/shorten_link_request_dto.dart';
import 'package:shortlink/repositories/shorten_link/dtos/shorten_link_response_dto.dart';
import 'package:shortlink/repositories/shorten_link/shorten_link_repository_interface.dart';
import 'package:shortlink/services/shortcut_history/shortcut_history_service_interface.dart';

class _MockShortenLinkRepository extends Mock
    implements IShortenLinkRepository {}

class _MockShortcutHistoryService extends Mock
    implements IShortcutHistoryService {}

void main() {
  late _MockShortenLinkRepository repository;
  late _MockShortcutHistoryService historyService;
  late ShortenLinkViewModel viewModel;

  setUpAll(() {
    registerFallbackValue(const ShortenLinkRequestDto(url: ''));
    registerFallbackValue(
      const ShortcutEntry(alias: '', shortUrl: '', originalUrl: ''),
    );
  });

  setUp(() {
    repository = _MockShortenLinkRepository();
    historyService = _MockShortcutHistoryService();
    viewModel = ShortenLinkViewModel(
      repository: repository,
      historyService: historyService,
    );
  });

  tearDown(() {
    viewModel.close();
  });

  test('initial state is ShortenLinkInitialState', () {
    expect(viewModel.state, isA<ShortenLinkInitialState>());
  });

  group('loadHistory', () {
    test('emits success state with the persisted history', () async {
      final history = [
        const ShortcutEntry(
          alias: 'abc123',
          shortUrl: 'https://short.io/abc123',
          originalUrl: 'https://example.com',
        ),
      ];
      when(
        () => historyService.getHistory(),
      ).thenAnswer((_) async => (data: history, error: null));

      await viewModel.loadHistory();

      final state = viewModel.state as ShortenLinkSuccessState;
      expect(state.shortenedLink, isNull);
      expect(state.history, history);
    });

    test('emits error state when getHistory fails', () async {
      when(() => historyService.getHistory()).thenAnswer(
        (_) async => (data: null, error: 'Failed to load history: bad data'),
      );

      await viewModel.loadHistory();

      final state = viewModel.state as ShortenLinkErrorState;
      expect(state.errorMessage, 'Failed to load history: bad data');
      expect(state.history, isEmpty);
    });
  });

  group('clearHistory', () {
    test('clears the history then reloads it as empty', () async {
      when(() => historyService.clearHistory()).thenAnswer((_) async => null);
      when(
        () => historyService.getHistory(),
      ).thenAnswer((_) async => (data: <ShortcutEntry>[], error: null));

      await viewModel.clearHistory();

      verify(() => historyService.clearHistory()).called(1);
      final state = viewModel.state as ShortenLinkSuccessState;
      expect(state.history, isEmpty);
    });

    test('emits error state when clearHistory fails', () async {
      when(
        () => historyService.clearHistory(),
      ).thenAnswer((_) async => 'Failed to clear history: disk full');
      when(
        () => historyService.getHistory(),
      ).thenAnswer((_) async => (data: <ShortcutEntry>[], error: null));

      await viewModel.clearHistory();

      final state = viewModel.state as ShortenLinkErrorState;
      expect(state.errorMessage, 'Failed to clear history: disk full');
    });
  });

  group('shortenLink', () {
    test('emits loading then success on a valid url', () async {
      when(
        () => historyService.getHistory(),
      ).thenAnswer((_) async => (data: <ShortcutEntry>[], error: null));
      when(() => repository.shortenLink(any())).thenAnswer(
        (_) async => (
          data: const ShortenLinkResponseDto(
            alias: 'abc123',
            links: ShortenLinkLinksDto(
              self: 'https://example.com',
              short: 'https://short.io/abc123',
            ),
          ),
          error: null,
        ),
      );
      when(
        () => historyService.saveEntry(any()),
      ).thenAnswer((_) async => null);

      final expectation = expectLater(
        viewModel.stream,
        emitsInOrder([
          isA<ShortenLinkLoadingState>(),
          isA<ShortenLinkSuccessState>().having(
            (s) => s.shortenedLink,
            'shortenedLink',
            'https://short.io/abc123',
          ),
        ]),
      );

      await viewModel.shortenLink('https://example.com');
      await expectation;

      final captured =
          verify(() => historyService.saveEntry(captureAny())).captured;
      final savedEntry = captured.single as ShortcutEntry;
      expect(savedEntry.alias, 'abc123');
      expect(savedEntry.shortUrl, 'https://short.io/abc123');
      expect(savedEntry.originalUrl, 'https://example.com');
    });

    test(
      'emits loading then error with the reloaded history when the repository returns an error',
      () async {
        final history = [
          const ShortcutEntry(
            alias: 'abc123',
            shortUrl: 'https://short.io/abc123',
            originalUrl: 'https://other.com',
          ),
        ];
        when(() => repository.shortenLink(any())).thenAnswer(
          (_) async => (
            data: null,
            error: 'Failed to shorten the link: network down',
          ),
        );
        when(
          () => historyService.getHistory(),
        ).thenAnswer((_) async => (data: history, error: null));

        final expectation = expectLater(
          viewModel.stream,
          emitsInOrder([
            isA<ShortenLinkLoadingState>(),
            isA<ShortenLinkErrorState>()
                .having(
                  (s) => s.errorMessage,
                  'errorMessage',
                  contains('Failed to shorten the link'),
                )
                .having((s) => s.history, 'history', history),
          ]),
        );

        await viewModel.shortenLink('https://example.com');
        await expectation;

        verifyNever(() => historyService.saveEntry(any()));
      },
    );

    test(
      'emits loading then error when saving the entry fails',
      () async {
        when(() => repository.shortenLink(any())).thenAnswer(
          (_) async => (
            data: const ShortenLinkResponseDto(
              alias: 'abc123',
              links: ShortenLinkLinksDto(
                self: 'https://example.com',
                short: 'https://short.io/abc123',
              ),
            ),
            error: null,
          ),
        );
        when(
          () => historyService.saveEntry(any()),
        ).thenAnswer((_) async => 'Failed to save history: disk full');
        when(
          () => historyService.getHistory(),
        ).thenAnswer((_) async => (data: <ShortcutEntry>[], error: null));

        final expectation = expectLater(
          viewModel.stream,
          emitsInOrder([
            isA<ShortenLinkLoadingState>(),
            isA<ShortenLinkErrorState>().having(
              (s) => s.errorMessage,
              'errorMessage',
              'Failed to save history: disk full',
            ),
          ]),
        );

        await viewModel.shortenLink('https://example.com');
        await expectation;
      },
    );

    test(
      'emits loading then error for an invalid url without calling the repository',
      () async {
        when(
          () => historyService.getHistory(),
        ).thenAnswer((_) async => (data: <ShortcutEntry>[], error: null));

        final expectation = expectLater(
          viewModel.stream,
          emitsInOrder([
            isA<ShortenLinkLoadingState>(),
            isA<ShortenLinkErrorState>().having(
              (s) => s.errorMessage,
              'errorMessage',
              contains('valid URL'),
            ),
          ]),
        );

        await viewModel.shortenLink('not a url');
        await expectation;

        verifyNever(() => repository.shortenLink(any()));
      },
    );

    test(
      'emits loading then error when getHistory fails during the duplicate check',
      () async {
        when(() => historyService.getHistory()).thenAnswer(
          (_) async =>
              (data: null, error: 'Failed to load history: bad data'),
        );

        final expectation = expectLater(
          viewModel.stream,
          emitsInOrder([
            isA<ShortenLinkLoadingState>(),
            isA<ShortenLinkErrorState>().having(
              (s) => s.errorMessage,
              'errorMessage',
              'Failed to load history: bad data',
            ),
          ]),
        );

        await viewModel.shortenLink('https://example.com');
        await expectation;

        verifyNever(() => repository.shortenLink(any()));
      },
    );

    test(
      'reuses the existing short url when it is already in the history, '
      'without calling the repository',
      () async {
        final history = [
          const ShortcutEntry(
            alias: 'abc123',
            shortUrl: 'https://short.io/abc123',
            originalUrl: 'https://example.com',
          ),
        ];
        when(
          () => historyService.getHistory(),
        ).thenAnswer((_) async => (data: history, error: null));

        final expectation = expectLater(
          viewModel.stream,
          emitsInOrder([
            isA<ShortenLinkLoadingState>(),
            isA<ShortenLinkSuccessState>().having(
              (s) => s.shortenedLink,
              'shortenedLink',
              'https://short.io/abc123',
            ),
          ]),
        );

        await viewModel.shortenLink('https://example.com');
        await expectation;

        verifyNever(() => repository.shortenLink(any()));
        verifyNever(() => historyService.saveEntry(any()));
      },
    );
  });
}
