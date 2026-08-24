import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shortlink/ui/widgets/sl_skeleton.dart';

void main() {
  testWidgets('renders a box with the given width and height',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SlSkeleton(width: 160, height: 12),
        ),
      ),
    );

    final container = tester.widget<Container>(find.byType(Container));
    expect(container.constraints?.maxWidth, 160);
    expect(container.constraints?.maxHeight, 12);
  });

  testWidgets('defaults to an infinite width', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SlSkeleton(height: 12),
        ),
      ),
    );

    final container = tester.widget<Container>(find.byType(Container));
    expect(container.constraints?.maxWidth, double.infinity);
  });

  testWidgets('pulses opacity over time via a FadeTransition', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SlSkeleton(height: 12),
        ),
      ),
    );

    final fadeTransition = find.descendant(
      of: find.byType(SlSkeleton),
      matching: find.byType(FadeTransition),
    );

    final initialOpacity =
        tester.widget<FadeTransition>(fadeTransition).opacity.value;

    await tester.pump(const Duration(milliseconds: 450));

    final laterOpacity =
        tester.widget<FadeTransition>(fadeTransition).opacity.value;

    expect(laterOpacity, isNot(initialOpacity));
  });
}
