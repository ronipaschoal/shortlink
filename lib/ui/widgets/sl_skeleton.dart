import 'package:flutter/material.dart';
import 'package:shortlink/ui/tokens/sl_color.dart';

/// A pulsing placeholder box used to indicate loading content.
///
/// Example, standing in for a two-line card while data loads:
/// ```dart
/// Column(
///   crossAxisAlignment: CrossAxisAlignment.start,
///   spacing: SlSpacing.xs2,
///   children: const [
///     SlSkeleton(height: 12, width: 160),
///     SlSkeleton(height: 16, width: 200),
///   ],
/// )
/// ```
class SlSkeleton extends StatefulWidget {
  /// Box width. Defaults to filling the available width.
  final double width;

  /// Box height.
  final double height;

  /// Corner radius of the placeholder box. Defaults to a 4px radius.
  final BorderRadius borderRadius;

  const SlSkeleton({
    super.key,
    this.width = double.infinity,
    required this.height,
    this.borderRadius = const BorderRadius.all(Radius.circular(4)),
  });

  @override
  State<SlSkeleton> createState() => _SlSkeletonState();
}

class _SlSkeletonState extends State<SlSkeleton>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat(reverse: true);

  late final _opacity = Tween<double>(
    begin: 0.4,
    end: 1,
  ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: SlColors.neutral.n70,
          borderRadius: widget.borderRadius,
        ),
      ),
    );
  }
}
