// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:styled_widget/styled_widget.dart';

// Project imports:
import '../../../../common/widgets/action/glass_button.dart';
import '../../../../common/widgets/glass/glass_card.dart';
import '../../../../common/widgets/input/glass_input_field.dart';
import '../../../../common/widgets/state/indicators/skeletons.dart';
import '../../../../l10n/l10n.dart';
import '../../cubit/contacts_cubit.dart';

// Searchable contact list that returns the chosen number
class ContactsPickerSheet extends StatefulWidget {
  const ContactsPickerSheet({super.key});

  @override
  State<ContactsPickerSheet> createState() => _ContactsPickerSheetState();
}

class _ContactsPickerSheetState extends State<ContactsPickerSheet> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Widget _body(BuildContext context, ContactsState state) {
    final l10n = context.l10n;
    switch (state.status) {
      case ContactsStatus.loading:
        return const SkeletonColumn(itemCount: 3);
      case ContactsStatus.denied:
        return Column(
          children: [
            Text(l10n.contactsPermissionRequired, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            GlassButton(
              onPressed: context.read<ContactsCubit>().openPermissionSettings,
              child: Text(l10n.grantPermission),
            ),
          ],
        );
      case ContactsStatus.ready:
        final contacts = state.visible;
        if (contacts.isEmpty) return Text(l10n.noContacts).padding(vertical: 24);
        return ListView.builder(
          itemCount: contacts.length,
          itemBuilder: (context, index) {
            final contact = contacts[index];
            return GlassCard(
              verticalPadding: 12,
              onTap: () => Navigator.pop(context, contact.number),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(contact.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                  Text(contact.number),
                ],
              ).alignment(Alignment.centerLeft),
            ).padding(vertical: 5);
          },
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.6,
      child: Column(
        children: [
          GlassInputField(
            controller: _searchController,
            hintText: context.l10n.searchContacts,
            onChanged: context.read<ContactsCubit>().search,
          ).padding(bottom: 10),
          Expanded(
            child: BlocBuilder<ContactsCubit, ContactsState>(
              builder: (context, state) => _body(context, state),
            ),
          ),
        ],
      ),
    );
  }
}
