/// Standard design tokens for spacing across the application.
///
/// Can be used for [Widget] margins, paddings, dimensions (width and height),
/// and gaps between elements.
///
/// ### Spacing Scale:
/// | Token | Value | Description / Use Case |
/// | :--- | :--- | :--- |
/// | [xs2] | `4.0` | Extra-small spacing, micro-adjustments, compact badges |
/// | [xs] | `8.0` | Small item gaps, compact paddings |
/// | [sm] | `16.0` | Standard screen edge padding, default spacing |
/// | [md] | `24.0` | Medium section spacing, container padding |
/// | [lg] | `32.0` | Large separation between distinct sections |
/// | [xl] | `40.0` | Extra-large section dividers |
/// | [xl2] | `48.0` | Large header/hero spacing |
/// | [xl3] | `56.0` | Major layout separation |
/// | [xl4] | `64.0` | Maximum page-level vertical spacing |
///
/// ### Usage Examples:
/// ```dart
/// // Padding
/// Padding(
///   padding: const EdgeInsets.all(SlSpacing.sm),
///   child: const Text('Content'),
/// )
///
/// // Row / Column spacing
/// Column(
///   spacing: SlSpacing.xs,
///   children: [ ... ],
/// )
///
/// // SizedBox gap
/// const SizedBox(height: SlSpacing.md)
/// ```
sealed class SlSpacing {
  /// Extra-small spacing (4.0) - used for micro-adjustments and compact elements.
  static const double xs2 = 4.0;

  /// Small spacing (8.0) - used for tight gaps between related elements.
  static const double xs = 8.0;

  /// Standard spacing (16.0) - default padding for screens and components.
  static const double sm = 16.0;

  /// Medium spacing (24.0) - used between distinct groups or sections.
  static const double md = 24.0;

  /// Large spacing (32.0) - used for generous breathing room between sections.
  static const double lg = 32.0;

  /// Extra-large spacing (40.0) - used for large section dividers.
  static const double xl = 40.0;

  /// 2x Extra-large spacing (48.0) - used for hero sections and headers.
  static const double xl2 = 48.0;

  /// 3x Extra-large spacing (56.0) - used for major layout separation.
  static const double xl3 = 56.0;

  /// 4x Extra-large spacing (64.0) - maximum page-level vertical spacing.
  static const double xl4 = 64.0;
}
