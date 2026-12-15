// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'theme_colors.dart';

class ThemeFonts {
  static const String trebuchet = 'Trebuchet MS';
}

class AppTextStyles {
  static TextStyle label(BuildContext context) {
    return TextStyle(
      color: context.colors.textSecondary,
      fontSize: 13,
      fontWeight: FontWeight.w700,
    );
  }
}
