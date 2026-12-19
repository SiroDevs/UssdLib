// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:styled_widget/styled_widget.dart';

// Project imports:
import '../../../../common/widgets/glass/glass_bottom_sheet.dart';
import '../../../../common/widgets/action/glass_button.dart';
import '../../../../data/models/platform/sim_info.dart';
import '../../../../l10n/l10n.dart';

// Lets the user pick which SIM runs the session. Returns null when dismissed.
Future<SimInfo?> showSimChooser(BuildContext context, List<SimInfo> sims) {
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
          for (final sim in sims)
            GlassButton(
              onPressed: () => Navigator.pop(sheetContext, sim),
              child: Text('${l10n.simSlot(sim.slotIndex + 1)} · ${sim.carrierName}'),
            ).padding(vertical: 5),
        ],
      );
    },
  );
}
