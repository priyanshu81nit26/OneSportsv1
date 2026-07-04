import 'package:flutter/animation.dart';

/// Motion tokens — docs/10-ui-design-system.md §5.
/// Respect `MediaQuery.disableAnimations` (reduce-motion) at the call site.
class OSMotion {
  const OSMotion._();

  static const Duration fast = Duration(milliseconds: 120);
  static const Duration base = Duration(milliseconds: 220);
  static const Duration slow = Duration(milliseconds: 360);

  static const Curve standard = Curves.easeOutCubic;
  static const Curve emphasized = Curves.easeInOutCubicEmphasized;

  /// Scale applied on button/tile press feedback.
  static const double pressScale = 0.97;
}
