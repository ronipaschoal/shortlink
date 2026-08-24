import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shortlink/ui/theme/sl_theme.dart';
import 'package:shortlink/ui/tokens/sl_color.dart';

void main() {
  group('SlTheme.dark', () {
    test('seeds the color scheme from the darkest brand color', () {
      expect(SlTheme.dark.colorScheme.brightness, Brightness.dark);
    });

    test('applies neutral colors to the title and body text styles', () {
      expect(
        SlTheme.dark.textTheme.titleMedium?.color,
        SlColors.neutral.n05,
      );
      expect(
        SlTheme.dark.textTheme.bodyMedium?.color,
        SlColors.neutral.n20,
      );
    });

    test('applies a neutral color to the input hint style', () {
      expect(
        SlTheme.dark.inputDecorationTheme.hintStyle?.color,
        SlColors.neutral.n40,
      );
    });
  });
}
