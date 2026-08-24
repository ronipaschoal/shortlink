import 'package:flutter/material.dart';
import 'package:shortlink/ui/tokens/sl_color.dart';

/// Semantic variants supported by [SlSnackBar].
enum SlSnackBarType { info, error, success }

/// A [SnackBar] helper with consistent styling for info/error/success messages.
///
/// ### Usage example:
/// ```dart
/// SlSnackBar.show(context, 'Copied to clipboard');
/// SlSnackBar.show(context, 'Something went wrong', type: SlSnackBarType.error);
/// ```
sealed class SlSnackBar {
  static Color _backgroundColor(SlSnackBarType type) {
    return switch (type) {
      SlSnackBarType.info => SlColors.info,
      SlSnackBarType.error => SlColors.negative,
      SlSnackBarType.success => SlColors.positive,
    };
  }

  /// Shows a [SnackBar] with [message], replacing any currently visible one.
  static void show(
    BuildContext context,
    String message, {
    SlSnackBarType type = SlSnackBarType.info,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: _backgroundColor(type),
          content: Text(
            message,
            style: TextStyle(
              color: SlColors.neutral.n20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
  }
}
