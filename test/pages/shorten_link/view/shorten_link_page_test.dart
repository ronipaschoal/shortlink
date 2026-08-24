import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shortlink/models/shortcut_entry.dart';
import 'package:shortlink/pages/shorten_link/view/shorten_link_page.dart';
import 'package:shortlink/repositories/shorten_link/dtos/shorten_link_request_dto.dart';
import 'package:shortlink/repositories/shorten_link/dtos/shorten_link_response_dto.dart';
import 'package:shortlink/repositories/shorten_link/shorten_link_repository_interface.dart';
import 'package:shortlink/services/shortcut_history/shortcut_history_service_interface.dart';
import 'package:shortlink/services/shorten_link/shorten_link_service_interface.dart';
import 'package:shortlink/ui/widgets/sl_skeleton.dart';

class _MockShortenLinkRepository extends Mock
    implements IShortenLinkRepository {}

class _MockShortcutHistoryService extends Mock
    implements IShortcutHistoryService {}

void main() {
  final getIt = GetIt.instance;
  late _MockShortenLinkRepository repository;
  late _MockShortcutHistoryService historyService;

  setUpAll(() {
    registerFallbackValue(const ShortenLinkRequestDto(url: ''));
    registerFallbackValue(
      const ShortcutEntry(alias: '', shortUrl: '', originalUrl: ''),
    );
  });

  setUp(() async {
    await getIt.reset();

    repository = _MockShortenLinkRepository();
    historyService = _MockShortcutHistoryService();
    when(
      () => historyService.getHistory(),
    ).thenAnswer((_) async => (data: <ShortcutEntry>[], error: null));
    when(() => historyService.saveEntry(any())).thenAnswer((_) async => null);

    getIt.registerLazySingleton<IShortenLinkRepository>(() => repository);
    getIt.registerLazySingleton<IShortcutHistoryService>(
      () => historyService,
    );
  });

  tearDown(() async {
    await getIt.reset();
  });

  testWidgets('renders the empty state with no history', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: ShortenLinkPage()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Enter a URL to shorten'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.byType(Card), findsNothing);
  });

  testWidgets('shortening a url shows a success snackbar and the history',
      (tester) async {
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
    when(() => historyService.saveEntry(any())).thenAnswer((_) async {
      when(() => historyService.getHistory()).thenAnswer(
        (_) async => (
          data: [
            const ShortcutEntry(
              alias: 'abc123',
              shortUrl: 'https://short.io/abc123',
              originalUrl: 'https://example.com',
            ),
          ],
          error: null,
        ),
      );
      return null;
    });

    await tester.pumpWidget(
      const MaterialApp(home: ShortenLinkPage()),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'https://example.com');
    await tester.tap(find.byIcon(Icons.arrow_forward));
    await tester.pumpAndSettle();

    expect(
      find.textContaining('Shortened Link: https://short.io/abc123'),
      findsOneWidget,
    );
    expect(find.text('History'), findsOneWidget);
    expect(find.text('https://short.io/abc123'), findsOneWidget);
    verify(() => repository.shortenLink(any())).called(1);
  });

  testWidgets('a failed shorten shows an error snackbar', (tester) async {
    when(() => repository.shortenLink(any())).thenAnswer(
      (_) async => (
        data: null,
        error: 'Failed to shorten the link: network down',
      ),
    );

    await tester.pumpWidget(
      const MaterialApp(home: ShortenLinkPage()),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'https://example.com');
    await tester.tap(find.byIcon(Icons.arrow_forward));
    await tester.pumpAndSettle();

    expect(find.textContaining('Failed to shorten the link'), findsOneWidget);
  });

  testWidgets('submitting the url field via the keyboard also shortens it',
      (tester) async {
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

    await tester.pumpWidget(
      const MaterialApp(home: ShortenLinkPage()),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'https://example.com');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();

    expect(
      find.textContaining('Shortened Link: https://short.io/abc123'),
      findsOneWidget,
    );
  });

  testWidgets('shows a skeleton loading list while shortening', (tester) async {
    final completer = Completer<ShortenLinkResult>();
    when(() => repository.shortenLink(any()))
        .thenAnswer((_) => completer.future);

    await tester.pumpWidget(
      const MaterialApp(home: ShortenLinkPage()),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'https://example.com');
    await tester.tap(find.byIcon(Icons.arrow_forward));
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.byType(SlSkeleton), findsWidgets);
    expect(find.text('No history available.'), findsNothing);

    completer.complete((
      data: const ShortenLinkResponseDto(
        alias: 'abc123',
        links: ShortenLinkLinksDto(
          self: 'https://example.com',
          short: 'https://short.io/abc123',
        ),
      ),
      error: null,
    ));
    await tester.pumpAndSettle();
  });

  testWidgets(
      'the clear history button clears the history and becomes disabled',
      (tester) async {
    when(() => historyService.getHistory()).thenAnswer(
      (_) async => (
        data: [
          const ShortcutEntry(
            alias: 'abc123',
            shortUrl: 'https://short.io/abc123',
            originalUrl: 'https://example.com',
          ),
        ],
        error: null,
      ),
    );
    when(() => historyService.clearHistory()).thenAnswer((_) async {
      when(
        () => historyService.getHistory(),
      ).thenAnswer((_) async => (data: <ShortcutEntry>[], error: null));
      return null;
    });

    await tester.pumpWidget(
      const MaterialApp(home: ShortenLinkPage()),
    );
    await tester.pumpAndSettle();

    final clearButton = find.ancestor(
      of: find.byIcon(Icons.delete_outline),
      matching: find.byType(IconButton),
    );
    expect(tester.widget<IconButton>(clearButton).onPressed, isNotNull);

    await tester.tap(clearButton);
    await tester.pumpAndSettle();

    verify(() => historyService.clearHistory()).called(1);
    expect(find.text('No history available.'), findsOneWidget);
    expect(tester.widget<IconButton>(clearButton).onPressed, isNull);
  });

  testWidgets(
      'renders a separated card per history entry when there is more than one',
      (tester) async {
    when(() => historyService.getHistory()).thenAnswer(
      (_) async => (
        data: [
          const ShortcutEntry(
            alias: 'first',
            shortUrl: 'https://short.io/first',
            originalUrl: 'https://example.com/first',
          ),
          const ShortcutEntry(
            alias: 'second',
            shortUrl: 'https://short.io/second',
            originalUrl: 'https://example.com/second',
          ),
        ],
        error: null,
      ),
    );

    await tester.pumpWidget(
      const MaterialApp(home: ShortenLinkPage()),
    );
    await tester.pumpAndSettle();

    expect(find.byType(Card), findsNWidgets(2));
    expect(find.text('https://short.io/first'), findsOneWidget);
    expect(find.text('https://short.io/second'), findsOneWidget);
    expect(find.byKey(const ValueKey('first')), findsOneWidget);
    expect(find.byKey(const ValueKey('second')), findsOneWidget);
  });
}
