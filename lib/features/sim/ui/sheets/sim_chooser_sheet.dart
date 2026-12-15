// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:styled_widget/styled_widget.dart';

// Project imports:
import '../../../../common/widgets/glass/glass_bottom_sheet.dart';
import '../../../../common/widgets/action/glass_button.dart';
import '../../../../data/models/platform/sim_info.dart';
import '../../../../l10n/l10n.dart';
import '../../cubit/sim_cubit.dart';

// Lets the user pick which SIM runs the session
Future<SimInfo?> showSimChooser(BuildContext context) {
  final cubit = context.read<SimCubit>();
  return showGlassBottomSheet<SimInfo>(
    context,
    builder: (sheetContext) {
      final l10n = sheetContext.l10n;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.selectSim,
            style: Theme.of(sheetContext).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ).padding(bottom: 12),
          for (final sim in cubit.state.sims)
            GlassButton(
              onPressed: () {
                cubit.select(sim.subscriptionId);
                Navigator.pop(sheetContext, sim);
              },
              child: Text('${l10n.simSlot(sim.slotIndex + 1)} · ${sim.carrierName}'),
            ).padding(vertical: 5),
        ],
      );
    },
  );
}
