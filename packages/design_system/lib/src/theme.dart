import 'package:flutter/material.dart';

import 'colors.dart';
import 'radii.dart';
import 'typography.dart';

/// App-wide token bundle exposed via [Theme.of(context).extension<OSTheme>()].
/// Carries the values that don't map cleanly onto [ThemeData] (glass fills,
/// gradients, category colors) so `ui_kit` and features read one source.
@immutable
class OSTheme extends ThemeExtension<OSTheme> {
  const OSTheme({
    required this.bgBase,
    required this.bgElevated,
    required this.glassFill,
    required this.glassFillLow,
    required this.glassFillHigh,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
  });

  final Color bgBase;
  final Color bgElevated;
  final Color glassFill;
  final Color glassFillLow;
  final Color glassFillHigh;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;

  static const OSTheme dark = OSTheme(
    bgBase: OSColors.darkBgBase,
    bgElevated: OSColors.darkBgElevated,
    glassFill: OSColors.darkGlassFill,
    glassFillLow: OSColors.darkGlassFillLow,
    glassFillHigh: OSColors.darkGlassFillHigh,
    textPrimary: OSColors.darkTextPrimary,
    textSecondary: OSColors.darkTextSecondary,
    textTertiary: OSColors.darkTextTertiary,
  );

  static const OSTheme light = OSTheme(
    bgBase: OSColors.lightBgBase,
    bgElevated: OSColors.lightBgElevated,
    glassFill: OSColors.lightGlassFill,
    glassFillLow: OSColors.lightGlassFillLow,
    glassFillHigh: OSColors.lightGlassFillHigh,
    textPrimary: OSColors.lightTextPrimary,
    textSecondary: OSColors.lightTextSecondary,
    textTertiary: OSColors.lightTextTertiary,
  );

  @override
  OSTheme copyWith({
    Color? bgBase,
    Color? bgElevated,
    Color? glassFill,
    Color? glassFillLow,
    Color? glassFillHigh,
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
  }) {
    return OSTheme(
      bgBase: bgBase ?? this.bgBase,
      bgElevated: bgElevated ?? this.bgElevated,
      glassFill: glassFill ?? this.glassFill,
      glassFillLow: glassFillLow ?? this.glassFillLow,
      glassFillHigh: glassFillHigh ?? this.glassFillHigh,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary: textTertiary ?? this.textTertiary,
    );
  }

  @override
  OSTheme lerp(ThemeExtension<OSTheme>? other, double t) {
    if (other is! OSTheme) return this;
    return OSTheme(
      bgBase: Color.lerp(bgBase, other.bgBase, t)!,
      bgElevated: Color.lerp(bgElevated, other.bgElevated, t)!,
      glassFill: Color.lerp(glassFill, other.glassFill, t)!,
      glassFillLow: Color.lerp(glassFillLow, other.glassFillLow, t)!,
      glassFillHigh: Color.lerp(glassFillHigh, other.glassFillHigh, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textTertiary: Color.lerp(textTertiary, other.textTertiary, t)!,
    );
  }
}

/// Builds the app's [ThemeData]. V1 ships dark-only (ADR-008); [buildLightTheme]
/// exists so enabling the toggle later is a config flip, not a rewrite.
class OSThemeBuilder {
  const OSThemeBuilder._();

  static ThemeData buildDarkTheme() => _build(OSTheme.dark, Brightness.dark);

  static ThemeData buildLightTheme() => _build(OSTheme.light, Brightness.light);

  static ThemeData _build(OSTheme tokens, Brightness brightness) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: OSColors.accentGradientStart,
      brightness: brightness,
      surface: tokens.bgElevated,
    );

    return ThemeData(
      brightness: brightness,
      useMaterial3: true,
      scaffoldBackgroundColor: tokens.bgBase,
      colorScheme: colorScheme,
      extensions: [tokens],
      textTheme: TextTheme(
        displayLarge: OSTypography.display(tokens.textPrimary),
        headlineLarge: OSTypography.h1(tokens.textPrimary),
        headlineMedium: OSTypography.h2(tokens.textPrimary),
        titleMedium: OSTypography.title(tokens.textPrimary),
        bodyMedium: OSTypography.body(tokens.textPrimary),
        labelMedium: OSTypography.label(tokens.textSecondary),
        bodySmall: OSTypography.caption(tokens.textTertiary),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: tokens.bgBase,
        foregroundColor: tokens.textPrimary,
        elevation: 0,
        centerTitle: false,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: OSRadii.button),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: tokens.glassFill,
        border: OutlineInputBorder(
          borderRadius: OSRadii.input,
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
