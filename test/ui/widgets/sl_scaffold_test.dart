import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shortlink/ui/tokens/sl_color.dart';
import 'package:shortlink/ui/widgets/sl_scaffold.dart';

void main() {
  testWidgets('renders the body', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: SlScaffold(body: Text('content')),
      ),
    );

    expect(find.text('content'), findsOneWidget);
  });

  testWidgets('renders no title when title is null', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: SlScaffold(body: SizedBox()),
      ),
    );

    final appBar = tester.widget<AppBar>(find.byType(AppBar));
    expect(appBar.title, isNull);
  });

  testWidgets('renders the title when provided', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: SlScaffold(title: 'Shorten Link', body: SizedBox()),
      ),
    );

    expect(find.text('Shorten Link'), findsOneWidget);
  });

  testWidgets('renders the actions in the app bar', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: SlScaffold(
          title: 'Shorten Link',
          actions: const [Icon(Icons.settings)],
          body: const SizedBox(),
        ),
      ),
    );

    expect(find.byIcon(Icons.settings), findsOneWidget);
  });

  testWidgets('uses the darkest brand color for the app bar background',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: SlScaffold(body: SizedBox()),
      ),
    );

    final appBar = tester.widget<AppBar>(find.byType(AppBar));
    expect(appBar.backgroundColor, SlColors.brand.darkest);
  });

  testWidgets('does not center the title by default', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: SlScaffold(title: 'Shorten Link', body: SizedBox()),
      ),
    );

    final appBar = tester.widget<AppBar>(find.byType(AppBar));
    expect(appBar.centerTitle, isFalse);
  });
}
