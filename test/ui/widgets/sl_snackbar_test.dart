import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shortlink/ui/tokens/sl_color.dart';
import 'package:shortlink/ui/widgets/sl_snackbar.dart';

void main() {
  Future<BuildContext> pumpContext(WidgetTester tester) async {
    late BuildContext capturedContext;

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) {
            capturedContext = context;
            return const Scaffold(body: SizedBox());
          },
        ),
      ),
    );

    return capturedContext;
  }

  testWidgets('shows the message text', (tester) async {
    final context = await pumpContext(tester);

    SlSnackBar.show(context, 'Copied to clipboard');
    await tester.pump();

    expect(find.text('Copied to clipboard'), findsOneWidget);
  });

  testWidgets('uses the info background color by default', (tester) async {
    final context = await pumpContext(tester);

    SlSnackBar.show(context, 'info message');
    await tester.pump();

    final snackBar = tester.widget<SnackBar>(find.byType(SnackBar));
    expect(snackBar.backgroundColor, SlColors.info);
  });

  testWidgets('uses the negative background color for the error type',
      (tester) async {
    final context = await pumpContext(tester);

    SlSnackBar.show(context, 'error message', type: SlSnackBarType.error);
    await tester.pump();

    final snackBar = tester.widget<SnackBar>(find.byType(SnackBar));
    expect(snackBar.backgroundColor, SlColors.negative);
  });

  testWidgets('uses the positive background color for the success type',
      (tester) async {
    final context = await pumpContext(tester);

    SlSnackBar.show(context, 'success message', type: SlSnackBarType.success);
    await tester.pump();

    final snackBar = tester.widget<SnackBar>(find.byType(SnackBar));
    expect(snackBar.backgroundColor, SlColors.positive);
  });

  testWidgets('replaces the currently visible snack bar', (tester) async {
    final context = await pumpContext(tester);

    SlSnackBar.show(context, 'first');
    await tester.pump();
    SlSnackBar.show(context, 'second');
    await tester.pump();

    expect(find.text('first'), findsNothing);
    expect(find.text('second'), findsOneWidget);
  });
}
