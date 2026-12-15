// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:styled_widget/styled_widget.dart';

// Project imports:
import '../../../../common/utils/date_labels.dart';
import '../../../../common/widgets/glass/glass_card.dart';
import '../../../../data/models/ussd/ussd_history.dart';
import '../../utils/status_presentation.dart';

// Glass card describing one past session
class HistoryTile extends StatelessWidget {
  const HistoryTile({super.key, required this.entry, required this.onTap});

  final UssdHistory entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final status = entry.statusValue;
    final color = statusColor(context, status);

    return GlassCard(
      onTap: onTap,
      child: Row(
        children: [
          Icon(statusIcon(status), color: color, size: 32),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.name ?? entry.ussdCode,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
                Text(formatTimestamp(context, entry.executedAt), style: textTheme.bodySmall),
              ],
            ),
          ),
          Text(
            statusLabel(context, status),
            style: textTheme.labelMedium?.copyWith(color: color, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    ).padding(horizontal: 16, vertical: 5);
  }
}
