/// 8px-grid spacing tokens — docs/10-ui-design-system.md §2.
class OSSpacing {
  const OSSpacing._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;

  /// Standard screen edge padding.
  static const double screenPadding = lg;

  /// Standard glass-card internal padding.
  static const double cardPadding = lg;

  /// Vertical gap between stacked sections on a screen.
  static const double sectionGap = xl;
}
