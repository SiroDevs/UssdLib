// Flutter imports:
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:styled_widget/styled_widget.dart';

// Project imports:
import '../../../../common/utils/validators.dart';
import '../../../../common/widgets/glass/glass_bottom_sheet.dart';
import '../../../../common/widgets/action/glass_fab.dart';
import '../../../../common/widgets/input/glass_input_field.dart';
import '../../../../common/widgets/input/glass_keyboard.dart';
import '../../../../l10n/l10n.dart';
import '../../../contacts/cubit/contacts_cubit.dart';
import '../../../contacts/ui/sheets/contacts_picker_sheet.dart';
import '../../../sim/cubit/sim_cubit.dart';
import '../../../sim/ui/sheets/sim_chooser_sheet.dart';
import '../../cubit/ussd_cubit.dart';

// Shared input and keyboard for the initial code and interactive replies
class SessionComposer extends StatefulWidget {
  const SessionComposer({super.key, this.initialCode, this.codeName});

  final String? initialCode;
  final String? codeName;

  @override
  State<SessionComposer> createState() => _SessionComposerState();
}

class _SessionComposerState extends State<SessionComposer> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    final initialCode = widget.initialCode;
    if (initialCode == null) return;
    _controller.text = initialCode;
    WidgetsBinding.instance.addPostFrameCallback((_) => _submit());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _setText(String text) {
    _controller.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }

  void _append(String value) => _setText(_controller.text + value);

  void _deleteLast() {
    final runes = _controller.text.runes.toList();
    if (runes.isEmpty) return;
    _setText(String.fromCharCodes(runes..removeLast()));
  }

  Future<void> _paste() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text;
    if (text != null) _append(text.trim());
  }

  Future<void> _pickContact() async {
    final number = await showGlassBottomSheet<String>(
      context,
      builder: (_) => BlocProvider(
        create: (_) => ContactsCubit()..load(),
        child: const ContactsPickerSheet(),
      ),
    );
    if (number != null) _append(number);
  }

  Future<void> _submit() async {
    final bloc = context.read<UssdCubit>();
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    if (bloc.state.isRunning) {
      if (bloc.state.status == UssdSessionStatus.active && bloc.state.expectsInput) {
        bloc.reply(text);
        _setText('');
      }
      return;
    }
    await _dial(bloc, text);
  }

  Future<void> _dial(UssdCubit bloc, String code) async {
    if (!UssdValidator.isValid(code)) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.invalidCode)));
      return;
    }
    // SIMs are re-read and the user is asked on every session. A dismissed
    // chooser cancels the dial and keeps the typed code.
    final sims = await context.read<SimCubit>().refresh();
    if (!mounted) return;

    var sim = sims.firstOrNull;
    if (sims.length > 1) {
      sim = await showSimChooser(context, sims);
      if (sim == null) return;
    }

    bloc.dial(
      code: code,
      name: widget.codeName,
      subscriptionId: sim?.subscriptionId,
      operator: sim?.carrierName,
    );
    _setText('');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<UssdCubit, UssdState>(
      builder: (context, state) {
        final replying = state.status == UssdSessionStatus.active;
        final canSubmit = !state.isRunning || state.expectsInput;
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GlassInputField(
              controller: _controller,
              hintText: replying ? l10n.enterReply : l10n.enterUssdCode,
              readOnly: true,
              actions: [
                IconButton(tooltip: l10n.pasteTooltip, icon: const Icon(Icons.content_paste_rounded), onPressed: _paste),
                IconButton(tooltip: l10n.contactsTooltip, icon: const Icon(Icons.contacts_rounded), onPressed: _pickContact),
                IconButton(tooltip: l10n.deleteTooltip, icon: const Icon(Icons.backspace_outlined), onPressed: _deleteLast),
              ],
            ).padding(bottom: 10),
            // Number pad only; the word keyboard is offered during a running session
            GlassKeyboard(onKeyPressed: _append, allowAlphabetic: state.isRunning),
            Center(
              child: GlassFab(
                icon: replying ? Icons.send_rounded : Icons.call_rounded,
                tooltip: replying ? l10n.send : l10n.dial,
                onPressed: canSubmit ? _submit : null,
              ),
            ).padding(top: 12),
          ],
        ).padding(horizontal: 12, bottom: 8);
      },
    );
  }
}
