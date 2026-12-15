// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';

// Project imports:
import '../../../../common/widgets/state/indicators/empty_state.dart';
import '../../../../common/widgets/state/indicators/skeletons.dart';
import '../../../../l10n/l10n.dart';
import '../../cubit/history_cubit.dart';
import 'history_tile.dart';

// Recent sessions list with loading and empty states
class HistorySection extends StatelessWidget {
  const HistorySection({super.key, required this.onReplay});

  final ValueChanged<String> onReplay;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<HistoryCubit, HistoryState>(
      builder: (context, state) {
        if (state.loading) return const SkeletonColumn();
        if (state.entries.isEmpty) {
          return EmptyState(
            icon: Icons.history_rounded,
            title: l10n.noHistoryTitle,
            message: l10n.noHistoryMessage,
          );
        }
        return Column(
          children: [
            for (final entry in state.entries)
              HistoryTile(entry: entry, onTap: () => onReplay(entry.ussdCode)),
          ],
        );
      },
    );
  }
}
