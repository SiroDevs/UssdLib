// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import '../../../core/theme/glass_tokens.dart';
import 'glass_surface.dart';

// Shows content inside a floating glass bottom sheet
Future<T?> showGlassBottomSheet<T>(
  BuildContext context, {
  required WidgetBuilder builder,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    elevation: 0,
    builder: (sheetContext) => Padding(
      padding: EdgeInsets.fromLTRB(12, 0, 12, MediaQuery.viewInsetsOf(sheetContext).bottom + 12),
      child: GlassSurface(
        radius: GlassTokens.panelRadius,
        horizontalPadding: 20,
        verticalPadding: 16,
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(
                    color: Theme.of(sheetContext).colorScheme.onSurface.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                builder(sheetContext),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
