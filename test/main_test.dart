import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shortlink/main.dart';
import 'package:shortlink/models/shortcut_entry.dart';
import 'package:shortlink/repositories/shorten_link/shorten_link_repository_interface.dart';
import 'package:shortlink/services/shortcut_history/shortcut_history_service_interface.dart';
import 'package:shortlink/ui/theme/sl_theme.dart';

class _MockShortenLinkRepository extends Mock
    implements IShortenLinkRepository {}

class _MockShortcutHistoryService extends Mock
    implements IShortcutHistoryService {}

void main() {
  final getIt = GetIt.instance;

  setUp(() async {
    await getIt.reset();

    final historyService = _MockShortcutHistoryService();
    when(
      () => historyService.getHistory(),
    ).thenAnswer((_) async => (data: <ShortcutEntry>[], error: null));

    getIt.registerLazySingleton<IShortenLinkRepository>(
      () => _MockShortenLinkRepository(),
    );
    getIt.registerLazySingleton<IShortcutHistoryService>(() => historyService);
  });

  tearDown(() async {
    await getIt.reset();
  });

  testWidgets('MyApp applies SlTheme.dark and shows the shorten link page',
      (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.title, 'Shorten Link');
    expect(app.theme, SlTheme.dark);
    expect(find.text('Enter a URL to shorten'), findsOneWidget);
  });
}
