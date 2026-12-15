// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:styled_widget/styled_widget.dart';

// Project imports:
import '../../../../common/widgets/action/glass_button.dart';
import '../../../../common/widgets/glass/glass_card.dart';
import '../../../../common/widgets/glass/glass_dialog.dart';
import '../../../../core/theme/theme_colors.dart';
import '../../../../data/models/ussd/ussd_code.dart';
import '../../../../l10n/l10n.dart';
import '../../cubit/ussd_codes_cubit.dart';
import '../sheets/code_form_sheet.dart';

// Saved code row with favorite, edit and delete controls
class CodeTile extends StatelessWidget {
  const CodeTile({super.key, required this.code, required this.onStart});

  final UssdCode code;
  final VoidCallback onStart;

  Future<void> _confirmDelete(BuildContext context) {
    final l10n = context.l10n;
    final bloc = context.read<UssdCodesCubit>();
    return showGlassDialog<void>(
      context,
      title: l10n.deleteCodeTitle,
      content: Text(l10n.deleteCodeMessage),
      actions: [
        Builder(
          builder: (dialogContext) => GlassButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
        ),
        Builder(
          builder: (dialogContext) => GlassButton(
            tint: Theme.of(dialogContext).colorScheme.error.withValues(alpha: 0.25),
            onPressed: () {
              bloc.delete(code);
              Navigator.pop(dialogContext);
            },
            child: Text(l10n.delete),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final description = code.description;

    return GlassCard(
      onTap: onStart,
      horizontalPadding: 22,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        code.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ),
                    if (code.isDefault)
                      Text('  ${l10n.defaultBadge}', style: textTheme.labelSmall),
                  ],
                ),
                Text(code.code, style: textTheme.bodyMedium),
                if (description != null)
                  Text(description, maxLines: 1, overflow: TextOverflow.ellipsis, style: textTheme.bodySmall),
              ],
            ),
          ),
          IconButton(
            tooltip: l10n.favoriteTooltip,
            icon: Icon(
              code.isFavorite ? Icons.star_rounded : Icons.star_outline_rounded,
              color: code.isFavorite ? context.colors.favorite : null,
            ),
            onPressed: () => context.read<UssdCodesCubit>().toggleFavorite(code),
          ),
          IconButton(
            tooltip: l10n.edit,
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => showCodeFormSheet(context, existing: code),
          ),
          if (!code.isDefault)
            IconButton(
              tooltip: l10n.delete,
              icon: const Icon(Icons.delete_outline_rounded),
              onPressed: () => _confirmDelete(context),
            ),
        ],
      ),
    ).padding(horizontal: 16, vertical: 5);
  }
}
