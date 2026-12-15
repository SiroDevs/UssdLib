// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import '../../../core/theme/glass_tokens.dart';
import 'glass_surface.dart';

// Shows a glass dialog with a title, content and action buttons
Future<T?> showGlassDialog<T>(
  BuildContext context, {
  required String title,
  required Widget content,
  required List<Widget> actions,
}) {
  return showDialog<T>(
    context: context,
    builder: (dialogContext) => Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: GlassSurface(
        radius: GlassTokens.panelRadius,
        horizontalPadding: 24,
        verticalPadding: 24,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(dialogContext).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            content,
            const SizedBox(height: 20),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: 8,
              children: actions,
            ),
          ],
        ),
      ),
    ),
  );
}
