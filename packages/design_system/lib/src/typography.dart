import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

/// Type scale — docs/10-ui-design-system.md §4. Base family: Inter.
/// (Noto Sans Devanagari is layered in automatically by the platform for
/// Hindi text; verify overflow per docs/13-testing-strategy.md.)
class OSTypography {
  const OSTypography._();

  static TextStyle _base({
    required double size,
    required FontWeight weight,
    double? letterSpacing,
    double? height,
    required Color color,
  }) {
    return GoogleFonts.inter(
      fontSize: size,
      fontWeight: weight,
      letterSpacing: letterSpacing,
      height: height,
      color: color,
    );
  }

  static TextStyle display(Color color) => _base(
        size: 32,
        weight: FontWeight.w700,
        letterSpacing: -0.5,
        color: color,
      );

  static TextStyle h1(Color color) =>
      _base(size: 24, weight: FontWeight.w700, color: color);

  static TextStyle h2(Color color) =>
      _base(size: 20, weight: FontWeight.w600, color: color);

  static TextStyle title(Color color) =>
      _base(size: 17, weight: FontWeight.w600, color: color);

  static TextStyle body(Color color) => _base(
        size: 15,
        weight: FontWeight.w400,
        height: 1.4,
        color: color,
      );

  static TextStyle label(Color color) =>
      _base(size: 13, weight: FontWeight.w500, color: color);

  static TextStyle caption(Color color) =>
      _base(size: 12, weight: FontWeight.w400, color: color);
}
