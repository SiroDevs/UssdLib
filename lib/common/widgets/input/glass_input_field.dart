// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import '../glass/glass_surface.dart';

// Glass text field with optional trailing action widgets
class GlassInputField extends StatelessWidget {
  const GlassInputField({
    super.key,
    required this.controller,
    required this.hintText,
    this.actions = const [],
    this.readOnly = false,
    this.focusNode,
    this.onChanged,
    this.keyboardType,
  });

  final TextEditingController controller;
  final String hintText;
  final List<Widget> actions;
  final bool readOnly;
  final FocusNode? focusNode;
  final ValueChanged<String>? onChanged;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GlassSurface(
      verticalPadding: 4,
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              readOnly: readOnly,
              keyboardType: keyboardType,
              showCursor: true,
              onChanged: onChanged,
              style: textTheme.titleLarge,
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: textTheme.titleMedium?.copyWith(
                  color: textTheme.titleMedium?.color?.withValues(alpha: 0.5),
                ),
                border: InputBorder.none,
              ),
            ),
          ),
          ...actions,
        ],
      ),
    );
  }
}
