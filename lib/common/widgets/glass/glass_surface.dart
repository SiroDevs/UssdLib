// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:styled_widget/styled_widget.dart';

// Project imports:
import '../../../core/theme/glass_tokens.dart';

// Base translucent surface; every glass component builds on it
class GlassSurface extends StatelessWidget {
  const GlassSurface({
    super.key,
    required this.child,
    this.horizontalPadding = 20,
    this.verticalPadding = 14,
    this.radius = GlassTokens.pillRadius,
    this.blurEnabled = true,
    this.tint,
  });

  final Widget child;
  final double horizontalPadding;
  final double verticalPadding;
  final double radius;
  final bool blurEnabled;
  final Color? tint;

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).extension<GlassTokens>()!;
    final borderRadius = BorderRadius.circular(radius);

    final glass = child
        .padding(horizontal: horizontalPadding, vertical: verticalPadding)
        .decorated(
          color: tint,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [tokens.highlightColor, tokens.surfaceColor],
            stops: const [0, 0.6],
          ),
          border: Border.all(color: tokens.borderColor, width: 0.8),
          borderRadius: borderRadius,
        );

    final blurred = blurEnabled ? glass.backgroundBlur(tokens.blurSigma) : glass;

    return blurred.clipRRect(all: radius).decorated(
          borderRadius: borderRadius,
          boxShadow: [
            BoxShadow(
              color: tokens.shadowColor,
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        );
  }
}
