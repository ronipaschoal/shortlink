import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shortlink/models/shortcut_entry.dart';
import 'package:shortlink/ui/widgets/sl_shortcut_history_card.dart';

void main() {
  const entry = ShortcutEntry(
    alias: 'abc123',
    shortUrl: 'https://short.io/abc123',
    originalUrl: 'https://example.com',
  );

  testWidgets('renders the original url and short url', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: ShortcutHistoryCard(entry: entry)),
      ),
    );

    expect(find.text('https://example.com'), findsOneWidget);
    expect(find.text('https://short.io/abc123'), findsOneWidget);
  });

  testWidgets(
      'tapping the copy button copies the short url and shows a snackbar',
      (tester) async {
    final copiedData = <ClipboardData?>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copiedData.add(
            ClipboardData(text: (call.arguments as Map)['text'] as String),
          );
        }
        return null;
      },
    );
    addTearDown(() {
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      );
    });

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: ShortcutHistoryCard(entry: entry)),
      ),
    );

    await tester.tap(find.byIcon(Icons.copy));
    await tester.pump();

    expect(copiedData.single?.text, 'https://short.io/abc123');
    expect(find.text('Copied to clipboard'), findsOneWidget);
  });
}
