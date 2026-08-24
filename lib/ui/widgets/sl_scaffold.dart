import 'package:flutter/material.dart';
import 'package:shortlink/ui/tokens/sl_color.dart';
import 'package:shortlink/ui/tokens/sl_spacing.dart';

/// A custom [Scaffold] to standardize the layout across application screens.
///
/// Automatically applies default padding ([Padding] of 16.0) to the [body]
/// and configures the [AppBar] based on the provided parameters.
///
/// ### Usage example:
/// ```dart
/// SlScaffold(
///   title: 'My page',
///   body: Center(
///     child: Text('Content'),
///   ),
///   actions: [
///     IconButton(
///       icon: const Icon(Icons.settings),
///       onPressed: () {},
///     ),
///   ],
/// )
/// ```
class SlScaffold extends StatelessWidget {
  /// The primary content widget displayed in the screen body (wrapped in a default 16.0 padding).
  final Widget body;

  /// The title displayed in the [AppBar]. If null, no title is rendered.
  final String? title;

  /// Whether the [title] should be centered in the [AppBar]. Defaults to `false`.
  final bool centerTitle;

  /// Widgets displayed after the [title] in the [AppBar]. If null, no actions are rendered.
  final List<Widget>? actions;

  const SlScaffold({
    super.key,
    required this.body,
    this.title,
    this.centerTitle = false,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: title != null ? Text(title!) : null,
        centerTitle: centerTitle,
        backgroundColor: SlColors.brand.darkest,
        actions: actions,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(SlSpacing.sm),
          child: body,
        ),
      ),
    );
  }
}
