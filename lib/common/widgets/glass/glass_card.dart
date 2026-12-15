// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:styled_widget/styled_widget.dart';

// Project imports:
import '../../../core/theme/glass_tokens.dart';
import 'glass_surface.dart';

// Glass container for grouped content
class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.onTap,
    this.horizontalPadding = 24,
    this.verticalPadding = 16,
    this.radius = GlassTokens.pillRadius1,
  });

  final Widget child;
  final VoidCallback? onTap;
  final double horizontalPadding;
  final double verticalPadding;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      horizontalPadding: horizontalPadding,
      verticalPadding: verticalPadding,
      radius: radius,
      child: child,
    ).gestures(onTap: onTap);
  }
}
