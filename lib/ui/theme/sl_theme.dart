import 'package:flutter/material.dart';
import 'package:shortlink/ui/tokens/sl_color.dart';

/// App-wide [ThemeData] definitions.
sealed class SlTheme {
  /// Dark theme seeded from the brand palette.
  static final dark = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: SlColors.brand.darkest,
      brightness: Brightness.dark,
    ),
    textTheme: TextTheme(
      titleMedium: TextStyle(color: SlColors.neutral.n05),
      bodyMedium: TextStyle(color: SlColors.neutral.n20),
    ),
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: TextStyle(color: SlColors.neutral.n40),
    ),
  );
}
