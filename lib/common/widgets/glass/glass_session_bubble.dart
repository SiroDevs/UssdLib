// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:styled_widget/styled_widget.dart';

// Project imports:
import 'glass_surface.dart';

// Chat-style bubble for USSD prompts and replies
class GlassSessionBubble extends StatelessWidget {
  const GlassSessionBubble({super.key, required this.text, required this.fromUser});

  final String text;
  final bool fromUser;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Align(
      alignment: fromUser ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.82),
        child: GlassSurface(
          radius: 26,
          blurEnabled: false,
          tint: fromUser ? primary.withValues(alpha: 0.22) : null,
          child: Text(text),
        ),
      ),
    ).padding(vertical: 5);
  }
}
