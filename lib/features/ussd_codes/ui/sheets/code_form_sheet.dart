// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:styled_widget/styled_widget.dart';

// Project imports:
import '../../../../common/utils/validators.dart';
import '../../../../common/widgets/glass/glass_bottom_sheet.dart';
import '../../../../common/widgets/action/glass_button.dart';
import '../../../../common/widgets/input/glass_input_field.dart';
import '../../../../data/models/ussd/ussd_code.dart';
import '../../../../l10n/l10n.dart';
import '../../cubit/ussd_codes_cubit.dart';

// Opens the add/edit form for a USSD code
Future<void> showCodeFormSheet(
  BuildContext context, {
  UssdCode? existing,
  bool startAsFavorite = false,
}) {
  return showGlassBottomSheet<void>(
    context,
    builder: (_) => CodeForm(existing: existing, startAsFavorite: startAsFavorite),
  );
}

class CodeForm extends StatefulWidget {
  const CodeForm({super.key, this.existing, this.startAsFavorite = false});

  final UssdCode? existing;
  final bool startAsFavorite;

  @override
  State<CodeForm> createState() => _CodeFormState();
}

class _CodeFormState extends State<CodeForm> {
  late final TextEditingController _nameController =
      TextEditingController(text: widget.existing?.name);
  late final TextEditingController _codeController =
      TextEditingController(text: widget.existing?.code);
  late final TextEditingController _descriptionController =
      TextEditingController(text: widget.existing?.description);
  String? _errorText;

  @override
  void dispose() {
    _nameController.dispose();
    _codeController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _save() {
    final l10n = context.l10n;
    final name = _nameController.text.trim();
    final code = _codeController.text.trim();
    final description = _descriptionController.text.trim();

    if (name.isEmpty) return setState(() => _errorText = l10n.nameRequired);
    if (!UssdValidator.isValid(code)) return setState(() => _errorText = l10n.invalidCode);

    final base = widget.existing;
    final now = DateTime.now().millisecondsSinceEpoch;
    context.read<UssdCodesCubit>().save(UssdCode(
          id: base?.id,
          name: name,
          code: code,
          description: description.isEmpty ? null : description,
          operator: base?.operator,
          isFavorite: base?.isFavorite ?? widget.startAsFavorite,
          isDefault: base?.isDefault ?? false,
          createdAt: base?.createdAt ?? now,
          updatedAt: now,
        ));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isEditing = widget.existing != null;
    final isDefault = widget.existing?.isDefault ?? false;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          isEditing ? l10n.editCode : l10n.addCode,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
        ).padding(bottom: 12),
        GlassInputField(controller: _nameController, hintText: l10n.codeNameLabel).padding(vertical: 5),
        GlassInputField(
          controller: _codeController,
          hintText: l10n.codeValueLabel,
          readOnly: isDefault,
          keyboardType: TextInputType.phone,
        ).padding(vertical: 5),
        GlassInputField(
          controller: _descriptionController,
          hintText: l10n.codeDescriptionLabel,
        ).padding(vertical: 5),
        if (_errorText != null)
          Text(
            _errorText!,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ).padding(top: 6, horizontal: 12),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            GlassButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel)),
            const SizedBox(width: 10),
            GlassButton(
              tint: Theme.of(context).colorScheme.primary.withValues(alpha: 0.25),
              onPressed: _save,
              child: Text(l10n.save),
            ),
          ],
        ),
      ],
    );
  }
}
