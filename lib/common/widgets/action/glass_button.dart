// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import '../../../core/theme/glass_tokens.dart';
import '../glass/glass_surface.dart';

// Pill-shaped glass button with ripple feedback
class GlassButton extends StatelessWidget {
  const GlassButton({
    super.key,
    required this.child,
    required this.onPressed,
    this.horizontalPadding = 24,
    this.verticalPadding = 14,
    this.blurEnabled = true,
    this.tint,
  });

  final Widget child;
  final VoidCallback? onPressed;
  final double horizontalPadding;
  final double verticalPadding;
  final bool blurEnabled;
  final Color? tint;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(GlassTokens.pillRadius);

    return Opacity(
      opacity: onPressed == null ? 0.5 : 1,
      child: Stack(
        children: [
          GlassSurface(
            horizontalPadding: horizontalPadding,
            verticalPadding: verticalPadding,
            blurEnabled: blurEnabled,
            tint: tint,
            child: DefaultTextStyle.merge(
              style: const TextStyle(fontWeight: FontWeight.w700),
              child: child,
            ),
          ),
          Positioned.fill(
            child: Material(
              type: MaterialType.transparency,
              borderRadius: radius,
              child: InkWell(borderRadius: radius, onTap: onPressed),
            ),
          ),
        ],
      ),
    );
  }
}
