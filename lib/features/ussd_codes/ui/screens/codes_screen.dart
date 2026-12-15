// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';

// Project imports:
import '../../../../common/utils/context_utils.dart';
import '../../../../common/widgets/label/section_header.dart';
import '../../../../common/widgets/state/indicators/empty_state.dart';
import '../../../../common/widgets/state/indicators/skeletons.dart';
import '../../../../l10n/l10n.dart';
import '../../cubit/ussd_codes_cubit.dart';
import '../sheets/code_form_sheet.dart';
import '../widgets/code_tile.dart';

// Lists every saved code, favorited or not
class CodesScreen extends StatelessWidget {
  const CodesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<UssdCodesCubit, UssdCodesState>(
      builder: (context, state) {
        final Widget content;
        if (state.status == CodesStatus.loading) {
          content = const SkeletonColumn(itemCount: 5);
        } else if (state.codes.isEmpty) {
          content = EmptyState(
            icon: Icons.dialpad_rounded,
            title: l10n.noCodesTitle,
            message: l10n.noCodesMessage,
            actionLabel: l10n.addCode,
            onAction: () => showCodeFormSheet(context),
          );
        } else {
          content = Column(
            children: [
              for (final code in state.codes)
                CodeTile(code: code, onStart: () => context.openSession(code: code.code, name: code.name)),
            ],
          );
        }
        return ListView(
          padding: const EdgeInsets.only(bottom: 140),
          children: [SectionHeader(title: l10n.savedCodes), content],
        );
      },
    );
  }
}
