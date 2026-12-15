// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';

// Project imports:
import '../../../../common/widgets/state/indicators/empty_state.dart';
import '../../../../common/widgets/state/indicators/skeletons.dart';
import '../../../../l10n/l10n.dart';
import '../../../ussd_codes/cubit/ussd_codes_cubit.dart';
import 'favorite_tile.dart';

// Horizontally scrolling favorites with loading and empty states
class FavoritesSection extends StatelessWidget {
  const FavoritesSection({super.key, required this.onStart, required this.onAdd});

  final void Function(String code, String name) onStart;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<UssdCodesCubit, UssdCodesState>(
      builder: (context, state) {
        if (state.status == CodesStatus.loading) return const SkeletonRow();
        final favorites = state.favorites;
        if (favorites.isEmpty) {
          return EmptyState(
            icon: Icons.star_outline_rounded,
            title: l10n.noFavoritesTitle,
            message: l10n.noFavoritesMessage,
            actionLabel: l10n.addFavorite,
            onAction: onAdd,
          );
        }
        return SizedBox(
          height: 92,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            itemCount: favorites.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final code = favorites[index];
              return FavoriteTile(code: code, onTap: () => onStart(code.code, code.name));
            },
          ),
        );
      },
    );
  }
}
