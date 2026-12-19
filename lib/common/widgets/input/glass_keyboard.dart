// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:styled_widget/styled_widget.dart';

// Project imports:
import '../../../core/theme/glass_tokens.dart';
import '../../../l10n/l10n.dart';
import '../action/glass_button.dart';
import '../glass/glass_surface.dart';

// Glass keyboard with USSD characters. It is a plain number pad unless
// [allowAlphabetic] is set, which adds the ABC/123 switch.
class GlassKeyboard extends StatefulWidget {
  const GlassKeyboard({
    super.key,
    required this.onKeyPressed,
    this.allowAlphabetic = false,
  });

  final ValueChanged<String> onKeyPressed;
  final bool allowAlphabetic;

  @override
  State<GlassKeyboard> createState() => _GlassKeyboardState();
}

class _GlassKeyboardState extends State<GlassKeyboard> {
  static const List<List<String>> numericRows = [
    ['1', '2', '3'],
    ['4', '5', '6'],
    ['7', '8', '9'],
    ['*', '0', '#'],
  ];
  static const List<List<String>> alphabeticRows = [
    ['q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p'],
    ['a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l'],
    ['z', 'x', 'c', 'v', 'b', 'n', 'm'],
  ];

  bool _alphabetic = false;

  @override
  void didUpdateWidget(GlassKeyboard oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Always fall back to the number pad once the word keyboard is not allowed
    if (!widget.allowAlphabetic) _alphabetic = false;
  }

  void _toggleMode() => setState(() => _alphabetic = !_alphabetic);

  Widget _key(Widget label, VoidCallback onTap, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: GlassButton(
        blurEnabled: false,
        horizontalPadding: 0,
        verticalPadding: 14,
        onPressed: onTap,
        child: Center(child: label),
      ).padding(horizontal: 3),
    );
  }

  Widget _characterKey(String value) {
    return _key(
      Text(value, style: Theme.of(context).textTheme.titleLarge),
      () => widget.onKeyPressed(value),
    );
  }

  Widget _row(List<Widget> keys) => Row(children: keys).padding(vertical: 3);

  Widget _bottomRow() {
    final l10n = context.l10n;
    final toggleLabel = Text(_alphabetic ? l10n.keyboard123 : l10n.keyboardAbc);
    if (!_alphabetic) return _row([_key(toggleLabel, _toggleMode)]);
    return _row([
      _key(toggleLabel, _toggleMode, flex: 2),
      _key(const Icon(Icons.space_bar), () => widget.onKeyPressed(' '), flex: 5),
      _characterKey('*'),
      _characterKey('#'),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final rows = _alphabetic ? alphabeticRows : numericRows;

    return MediaQuery(
      data: media.copyWith(textScaler: media.textScaler.clamp(maxScaleFactor: 1.2)),
      child: GlassSurface(
        radius: GlassTokens.panelRadius,
        horizontalPadding: 10,
        verticalPadding: 10,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final row in rows) _row([for (final key in row) _characterKey(key)]),
            if (widget.allowAlphabetic) _bottomRow(),
          ],
        ),
      ),
    );
  }
}
