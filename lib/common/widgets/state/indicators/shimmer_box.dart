// Flutter imports:
import 'package:flutter/material.dart';

// Animated placeholder block used by skeleton layouts
class ShimmerBox extends StatefulWidget {
  const ShimmerBox({super.key, this.width, required this.height, this.radius = 999});

  final double? width;
  final double height;
  final double radius;

  @override
  State<ShimmerBox> createState() => _ShimmerBoxState();
}

class _ShimmerBoxState extends State<ShimmerBox> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).colorScheme.onSurface;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final shift = 4 * _controller.value;
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.radius),
            gradient: LinearGradient(
              begin: Alignment(-2 + shift, 0),
              end: Alignment(-1 + shift, 0),
              colors: [
                base.withValues(alpha: 0.06),
                base.withValues(alpha: 0.18),
                base.withValues(alpha: 0.06),
              ],
            ),
          ),
        );
      },
    );
  }
}
