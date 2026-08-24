import 'package:flutter_test/flutter_test.dart';
import 'package:shortlink/ui/tokens/sl_spacing.dart';

void main() {
  test('exposes the documented spacing scale', () {
    expect(SlSpacing.xs2, 4.0);
    expect(SlSpacing.xs, 8.0);
    expect(SlSpacing.sm, 16.0);
    expect(SlSpacing.md, 24.0);
    expect(SlSpacing.lg, 32.0);
    expect(SlSpacing.xl, 40.0);
    expect(SlSpacing.xl2, 48.0);
    expect(SlSpacing.xl3, 56.0);
    expect(SlSpacing.xl4, 64.0);
  });

  test('the scale is strictly increasing', () {
    const scale = [
      SlSpacing.xs2,
      SlSpacing.xs,
      SlSpacing.sm,
      SlSpacing.md,
      SlSpacing.lg,
      SlSpacing.xl,
      SlSpacing.xl2,
      SlSpacing.xl3,
      SlSpacing.xl4,
    ];

    for (var i = 1; i < scale.length; i++) {
      expect(scale[i], greaterThan(scale[i - 1]));
    }
  });
}
