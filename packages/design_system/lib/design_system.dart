/// ONESPORTS design tokens — dark glassmorphism, theme-able for a future
/// light mode (hidden until post-launch per ADR-008).
///
/// Features must consume these tokens only — no hard-coded colors, sizes,
/// radii, or durations (see docs/09-state-management.md §6).
library design_system;

export 'src/colors.dart';
export 'src/spacing.dart';
export 'src/radii.dart';
export 'src/typography.dart';
export 'src/motion.dart';
export 'src/theme.dart';
