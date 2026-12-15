// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:styled_widget/styled_widget.dart';

// Soft gradient canvas that the glass surfaces blur against
class GlassBackground extends StatelessWidget {
  const GlassBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final baseColors = isDark
        ? const [Color(0xFF0B1020), Color(0xFF1B1038)]
        : const [Color(0xFFE8F0FF), Color(0xFFF3E8FF)];
    final blobColors = isDark
        ? const [Color(0xFFF57C00), Color(0xFFE30000)]
        : const [Color(0xFFFFB74D), Color(0xFFEEDAC4)];

    return Stack(
      children: [
        Positioned.fill(
          child: const SizedBox.expand().decorated(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: baseColors,
            ),
          ),
        ),
        Positioned(top: -80, left: -60, child: _Blob(color: blobColors.first, size: 280)),
        Positioned(bottom: 120, right: -90, child: _Blob(color: blobColors.last, size: 320)),
        child,
      ],
    );
  }
}

class _Blob extends StatelessWidget {
  const _Blob({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: size, height: size).decorated(
      shape: BoxShape.circle,
      gradient: RadialGradient(
        colors: [color.withValues(alpha: 0.55), color.withValues(alpha: 0)],
      ),
    );
  }
}
