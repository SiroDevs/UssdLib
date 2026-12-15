// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import '../../../../common/utils/context_utils.dart';
import '../../../../common/widgets/label/section_header.dart';
import '../../../../l10n/l10n.dart';
import '../../../favorites/ui/widgets/favorites_section.dart';
import '../../../history/ui/widgets/history_section.dart';
import '../../../ussd_codes/ui/sheets/code_form_sheet.dart';

// Favorites row followed by recent history
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListView(
      padding: const EdgeInsets.only(bottom: 140),
      children: [
        SectionHeader(
          title: l10n.favorites,
          trailing: IconButton(
            tooltip: l10n.addFavorite,
            icon: const Icon(Icons.add_rounded),
            onPressed: () => showCodeFormSheet(context, startAsFavorite: true),
          ),
        ),
        FavoritesSection(
          onStart: (code, name) => context.openSession(code: code, name: name),
          onAdd: () => showCodeFormSheet(context, startAsFavorite: true),
        ),
        SectionHeader(title: l10n.history),
        HistorySection(onReplay: (code) => context.openSession(code: code)),
      ],
    );
  }
}
