// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'glass_button.dart';

// Round glass action button
class GlassFloatingActionButton extends StatelessWidget {
  const GlassFloatingActionButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: GlassButton(
        horizontalPadding: 18,
        verticalPadding: 18,
        tint: Theme.of(context).colorScheme.primary.withValues(alpha: 0.25),
        onPressed: onPressed,
        child: Icon(icon, size: 28),
      ),
    );
  }
}
