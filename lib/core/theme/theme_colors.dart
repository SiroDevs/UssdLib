// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import '../../common/constants/app_colors.dart';

class ThemeColors extends ThemeExtension<ThemeColors> {
  const ThemeColors({
    required this.brand,
    required this.onBrand,
    required this.border,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.success,
    required this.warning,
    required this.error,
    required this.favorite,
    required this.backdrop,
    required this.blobs,
  });

  final Color brand;
  final Color onBrand;
  final Color border;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color success;
  final Color warning;
  final Color error;
  final Color favorite;
  final List<Color> backdrop;
  final List<Color> blobs;

  static const light = ThemeColors(
    brand: AppColors.brand,
    onBrand: AppColors.onBrand,
    border: AppColors.lightBorder,
    textPrimary: AppColors.lightText,
    textSecondary: AppColors.lightTextSecondary,
    textMuted: AppColors.lightTextMuted,
    success: AppColors.success,
    warning: AppColors.warning,
    error: AppColors.error,
    favorite: AppColors.favorite,
    backdrop: AppColors.lightBackdrop,
    blobs: AppColors.lightBlobs,
  );

  static const dark = ThemeColors(
    brand: AppColors.brand,
    onBrand: AppColors.onBrand,
    border: AppColors.darkBorder,
    textPrimary: AppColors.darkText,
    textSecondary: AppColors.darkTextSecondary,
    textMuted: AppColors.darkTextMuted,
    success: AppColors.success,
    warning: AppColors.warning,
    error: AppColors.error,
    favorite: AppColors.favorite,
    backdrop: AppColors.darkBackdrop,
    blobs: AppColors.darkBlobs,
  );

  @override
  ThemeColors copyWith() => this;

  @override
  ThemeColors lerp(ThemeColors? other, double t) => t < 0.5 ? this : (other ?? this);
}

extension ThemeColorsContext on BuildContext {
  ThemeColors get colors => Theme.of(this).extension<ThemeColors>()!;
}
