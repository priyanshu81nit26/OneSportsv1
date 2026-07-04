import 'package:flutter/widgets.dart';

/// Color tokens — docs/10-ui-design-system.md §1.
/// Dark is the default and only shipped theme in V1 (ADR-008); light values
/// are defined so enabling the theme later is a config flip, not a rewrite.
class OSColors {
  const OSColors._();

  // --- Dark (default) ---
  static const Color darkBgBase = Color(0xFF0D1117);
  static const Color darkBgElevated = Color(0xFF131A24);
  static const Color darkGlassFill = Color(0x1AFFFFFF); // ~10% white
  static const Color darkGlassFillLow = Color(0x0FFFFFFF); // ~6% white
  static const Color darkGlassFillHigh = Color(0x24FFFFFF); // ~14% white
  static const Color darkTextPrimary = Color(0xFFF2F5F9);
  static const Color darkTextSecondary = Color(0xFFA7B0BE);
  static const Color darkTextTertiary = Color(0xFF6B7482);

  // --- Light ---
  static const Color lightBgBase = Color(0xFFF6F8FB);
  static const Color lightBgElevated = Color(0xFFFFFFFF);
  static const Color lightGlassFill = Color(0x0F0D1117); // ~6% ink
  static const Color lightGlassFillLow = Color(0x0A0D1117); // ~4% ink
  static const Color lightGlassFillHigh = Color(0x140D1117); // ~8% ink
  static const Color lightTextPrimary = Color(0xFF0D1117);
  static const Color lightTextSecondary = Color(0xFF4B5563);
  static const Color lightTextTertiary = Color(0xFF6B7280);

  // --- Accents (shared across themes) ---
  static const Color accentGradientStart = Color(0xFF2E8BFF); // blue
  static const Color accentGradientEnd = Color(0xFF23E0C8); // cyan
  static const Color accentAltStart = Color(0xFF8B5CF6); // purple
  static const Color accentAltEnd = Color(0xFFEC4899); // pink

  static const LinearGradient accentGradient = LinearGradient(
    colors: [accentGradientStart, accentGradientEnd],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient accentAltGradient = LinearGradient(
    colors: [accentAltStart, accentAltEnd],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  // --- Semantic state colors (shared) ---
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF5A524);
  static const Color error = Color(0xFFF04438);
  static const Color info = Color(0xFF2E8BFF);

  // --- Category colors (docs/10 §6 — matches map pins + calendar) ---
  static const Color categorySports = Color(0xFF2E8BFF);
  static const Color categoryCultural = Color(0xFF8B5CF6);
  static const Color categoryFitness = Color(0xFF22C55E);
  static const Color categoryAcademic = Color(0xFFF5A524);
  static const Color categoryEsports = Color(0xFFF04438);
}
