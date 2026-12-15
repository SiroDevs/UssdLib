// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:styled_widget/styled_widget.dart';

// Project imports:
import '../../action/glass_button.dart';
import '../../glass/glass_card.dart';

// Glass card shown when a list has nothing to display
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return GlassCard(
      verticalPadding: 24,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 36, color: Theme.of(context).colorScheme.primary),
          const SizedBox(height: 10),
          Text(title, style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(message, textAlign: TextAlign.center, style: textTheme.bodyMedium),
          if (actionLabel != null) ...[
            const SizedBox(height: 14),
            GlassButton(onPressed: onAction, child: Text(actionLabel!)),
          ],
        ],
      ).alignment(Alignment.center),
    ).padding(horizontal: 16, vertical: 4);
  }
}
