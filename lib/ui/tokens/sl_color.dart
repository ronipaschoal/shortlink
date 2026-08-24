import 'package:flutter/painting.dart';

/// Group of brand colors with direct [Color] constants for IDE color preview.
class SlBrandColors {
  const SlBrandColors();

  /// * [lightest] (`0xFFF5EAFF`), the lightest brand tint for subtle backgrounds.
  final Color lightest = const Color(0xFFF5EAFF);

  /// * [lighter] (`0xFFDCB7FF`), the second lightest shade for badges and soft accents.
  final Color lighter = const Color(0xFFDCB7FF);

  /// * [light] (`0xFFB85DF8`), the third lightest shade for secondary highlights and borders.
  final Color light = const Color(0xFFB85DF8);

  /// * [base] (`0xFF9000F4`), the primary brand default color.
  final Color base = const Color(0xFF9000F4);

  /// * [dark] (`0xFF7800CD`), the shade used for hover states and emphasis.
  final Color dark = const Color(0xFF7800CD);

  /// * [darker] (`0xFF590099`), the shade used for pressed and active states.
  final Color darker = const Color(0xFF590099);

  /// * [darkest] (`0xFF340057`), the deepest shade for focus rings and high-contrast accents.
  final Color darkest = const Color(0xFF340057);

  Color operator [](String key) {
    return switch (key) {
      'lightest' => lightest,
      'lighter' => lighter,
      'light' => light,
      'base' => base,
      'dark' => dark,
      'darker' => darker,
      'darkest' => darkest,
      _ => base,
    };
  }
}

/// Group of interactive action colors with direct [Color] constants for IDE color preview.
class SlActionColors {
  const SlActionColors();

  /// * [base] (`0xFF9000F4`), default actionable button/link color.
  final Color base = const Color(0xFF9000F4);

  /// * [hover] (`0xFF7800CD`), pointer hover state color.
  final Color hover = const Color(0xFF7800CD);

  /// * [pressed] (`0xFF590099`), active/pressed state color.
  final Color pressed = const Color(0xFF590099);

  /// * [disabled] (`0xFFB4B4C0`), inactive/disabled state color.
  final Color disabled = const Color(0xFFB4B4C0);

  /// * [focus] (`0xFF340057`), accessibility/keyboard focus state color.
  final Color focus = const Color(0xFF340057);

  Color operator [](String key) {
    return switch (key) {
      'base' => base,
      'hover' => hover,
      'pressed' => pressed,
      'disabled' => disabled,
      'focus' => focus,
      _ => base,
    };
  }
}

/// Group of neutral colors with direct [Color] constants for IDE color preview.
class SlNeutralColors {
  const SlNeutralColors();

  /// * [n00] (`0xFFFFFFFF`), pure white for surfaces and light card backgrounds.
  final Color n00 = const Color(0xFFFFFFFF);

  /// * [n05] (`0xFFF9F9FA`), off-white for secondary backgrounds.
  final Color n05 = const Color(0xFFF9F9FA);

  /// * [n10] (`0xFFECECEE`), light gray for dividers and subtle borders.
  final Color n10 = const Color(0xFFECECEE);

  /// * [n20] (`0xFFD0D0D7`), border color for input fields and outlines.
  final Color n20 = const Color(0xFFD0D0D7);

  /// * [n30] (`0xFFB4B4C0`), placeholder text and disabled states.
  final Color n30 = const Color(0xFFB4B4C0);

  /// * [n40] (`0xFF9191A1`), secondary captions and icons.
  final Color n40 = const Color(0xFF9191A1);

  /// * [n60] (`0xFF69697C`), muted typography and dark mode subtitles.
  final Color n60 = const Color(0xFF69697C);

  /// * [n70] (`0xFF515162`), secondary body copy and dark borders.
  final Color n70 = const Color(0xFF515162);

  /// * [n80] (`0xFF36364A`), primary body typography for high legibility.
  final Color n80 = const Color(0xFF36364A);

  /// * [n90] (`0xFF1D1D30`), headings and dark surface containers.
  final Color n90 = const Color(0xFF1D1D30);

  /// * [n95] (`0xFF060613`), deepest dark tone for dark theme backgrounds.
  final Color n95 = const Color(0xFF060613);

  Color operator [](int index) {
    return switch (index) {
      00 => n00,
      05 => n05,
      10 => n10,
      20 => n20,
      30 => n30,
      40 => n40,
      60 => n60,
      70 => n70,
      80 => n80,
      90 => n90,
      95 => n95,
      _ => n95,
    };
  }
}

/// Standard design tokens for colors across the application.
///
/// Provides harmonic palettes for brand identity, interactive actions,
/// and neutral shades for surfaces, borders, and typography.
///
/// ### Usage Examples:
/// ```dart
/// // Primary brand color with direct dot-notation
/// Container(
///   color: SlColors.brand.base,
/// );
///
/// // App bar with darkest shade
/// AppBar(
///   backgroundColor: SlColors.brand.darkest,
/// );
///
/// // Action button with interactive states
/// Material(
///   color: SlColors.action.base,
/// );
///
/// // Neutral border and text
/// Container(
///   decoration: BoxDecoration(
///     color: SlColors.neutral.n00,
///     border: Border.all(color: SlColors.neutral.n20),
///   ),
///   child: Text(
///     'Shorten Link',
///     style: TextStyle(color: SlColors.neutral.n80),
///   ),
/// );
/// ```
sealed class SlColors {
  /// [transparent], a fully-transparent color (0x00000000).
  static const transparent = Color(0x00000000);

  /// Brand colors palette (`lightest`, `lighter`, `light`, `base`, `dark`, `darker`, `darkest`).
  static const brand = SlBrandColors();

  /// Interactive state colors (`base`, `hover`, `pressed`, `disabled`, `focus`).
  static const action = SlActionColors();

  /// Neutral grayscale/slate colors (`n00` through `n95`).
  static const neutral = SlNeutralColors();

  /// Positive semantic color.
  static const positive = Color(0xFF197700);

  /// Negative semantic color.
  static const negative = Color(0xFFD32F2F);

  /// Warning semantic color.
  static const warning = Color(0xFFF57C00);

  /// Info semantic color.
  static const info = Color(0xFF0288D1);
}
