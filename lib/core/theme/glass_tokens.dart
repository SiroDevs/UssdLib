// Flutter imports:
import 'package:flutter/material.dart';

// Glass look values shared by every glass component
class GlassTokens extends ThemeExtension<GlassTokens> {
  const GlassTokens({
    required this.surfaceColor,
    required this.highlightColor,
    required this.borderColor,
    required this.shadowColor,
    required this.blurSigma,
  });

  static const double pillRadius = 100;
  static const double pillRadius1 = 20;
  static const double panelRadius = 36;

  final Color surfaceColor;
  final Color highlightColor;
  final Color borderColor;
  final Color shadowColor;
  final double blurSigma;

  static const light = GlassTokens(
    surfaceColor: Color(0x66FFFFFF),
    highlightColor: Color(0xB3FFFFFF),
    borderColor: Color(0x80FFFFFF),
    shadowColor: Color(0x1A1B2A4A),
    blurSigma: 18,
  );

  static const dark = GlassTokens(
    surfaceColor: Color(0x401E2433),
    highlightColor: Color(0x26FFFFFF),
    borderColor: Color(0x33FFFFFF),
    shadowColor: Color(0x66000000),
    blurSigma: 18,
  );

  @override
  GlassTokens copyWith({
    Color? surfaceColor,
    Color? highlightColor,
    Color? borderColor,
    Color? shadowColor,
    double? blurSigma,
  }) {
    return GlassTokens(
      surfaceColor: surfaceColor ?? this.surfaceColor,
      highlightColor: highlightColor ?? this.highlightColor,
      borderColor: borderColor ?? this.borderColor,
      shadowColor: shadowColor ?? this.shadowColor,
      blurSigma: blurSigma ?? this.blurSigma,
    );
  }

  @override
  GlassTokens lerp(GlassTokens? other, double t) {
    if (other == null) return this;
    return GlassTokens(
      surfaceColor: Color.lerp(surfaceColor, other.surfaceColor, t)!,
      highlightColor: Color.lerp(highlightColor, other.highlightColor, t)!,
      borderColor: Color.lerp(borderColor, other.borderColor, t)!,
      shadowColor: Color.lerp(shadowColor, other.shadowColor, t)!,
      blurSigma: blurSigma + (other.blurSigma - blurSigma) * t,
    );
  }
}
