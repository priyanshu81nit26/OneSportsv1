import 'package:flutter/widgets.dart';

/// Corner-radius tokens — docs/10-ui-design-system.md §3.
class OSRadii {
  const OSRadii._();

  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double pill = 999;

  static const BorderRadius smRadius = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius mdRadius = BorderRadius.all(Radius.circular(md));
  static const BorderRadius lgRadius = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius xlRadius = BorderRadius.all(Radius.circular(xl));
  static const BorderRadius xxlRadius = BorderRadius.all(Radius.circular(xxl));
  static const BorderRadius pillRadius = BorderRadius.all(Radius.circular(pill));

  /// Cards default to lg (16); large hero cards may use xl/xxl.
  static const BorderRadius card = lgRadius;

  /// Buttons are always pill-shaped.
  static const BorderRadius button = pillRadius;

  /// Bottom sheets round only the top corners at xxl (24).
  static const BorderRadius sheetTop = BorderRadius.only(
    topLeft: Radius.circular(xxl),
    topRight: Radius.circular(xxl),
  );

  /// Text inputs.
  static const BorderRadius input = mdRadius;
}
