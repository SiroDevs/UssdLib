// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'glass_tokens.dart';
import 'theme_colors.dart';
import 'theme_styles.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get dark => _build(Brightness.dark, ThemeColors.dark, GlassTokens.dark);

  static ThemeData get light => _build(Brightness.light, ThemeColors.light, GlassTokens.light);

  static ThemeData _build(Brightness brightness, ThemeColors colors, GlassTokens glass) {
    final base = ThemeData(
      brightness: brightness,
      useMaterial3: true,
      fontFamily: ThemeFonts.trebuchet,
    );
    return base.copyWith(
      scaffoldBackgroundColor: Colors.transparent,
      colorScheme: base.colorScheme.copyWith(
        brightness: brightness,
        primary: colors.brand,
        secondary: colors.brand,
        error: colors.error,
        onPrimary: colors.onBrand,
        onSurface: colors.textPrimary,
      ),
      textTheme: base.textTheme.apply(
        bodyColor: colors.textPrimary,
        displayColor: colors.textPrimary,
      ),
      iconTheme: IconThemeData(color: colors.textPrimary),
      dividerColor: colors.border,
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: colors.brand,
        selectionColor: colors.brand.withValues(alpha: 0.4),
        selectionHandleColor: colors.brand,
      ),
      extensions: [colors, glass],
    );
  }
}
