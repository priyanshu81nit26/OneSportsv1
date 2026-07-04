import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

/// Filter/category chip — docs/10-ui-design-system.md §7.
class PillChip extends StatelessWidget {
  const PillChip({
    super.key,
    required this.label,
    this.selected = false,
    this.onTap,
    this.leadingDotColor,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  /// Category color dot (sports=blue, cultural=purple, etc. — docs/10 §6).
  final Color? leadingDotColor;

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).extension<OSTheme>() ?? OSTheme.dark;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: OSMotion.fast,
        curve: OSMotion.standard,
        padding: const EdgeInsets.symmetric(horizontal: OSSpacing.md, vertical: OSSpacing.sm),
        decoration: BoxDecoration(
          gradient: selected ? OSColors.accentGradient : null,
          color: selected ? null : tokens.glassFill,
          borderRadius: OSRadii.pillRadius,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (leadingDotColor != null) ...[
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(color: leadingDotColor, shape: BoxShape.circle),
              ),
              const SizedBox(width: OSSpacing.xs),
            ],
            Text(
              label,
              style: OSTypography.label(selected ? Colors.white : tokens.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
