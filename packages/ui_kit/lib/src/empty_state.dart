import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

/// Empty UX state — illustration + reason + primary CTA (docs/10 §10, §9).
/// [illustration] is intentionally a slot: V1 fills it from a licensed,
/// token-recolored library per ADR-008; swap-in-place when the bespoke
/// set ships post-launch.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.title,
    this.message,
    this.illustration,
    this.ctaLabel,
    this.onCtaPressed,
  });

  final String title;
  final String? message;
  final Widget? illustration;
  final String? ctaLabel;
  final VoidCallback? onCtaPressed;

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).extension<OSTheme>() ?? OSTheme.dark;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(OSSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (illustration != null) ...[
              SizedBox(height: 160, child: illustration),
              const SizedBox(height: OSSpacing.lg),
            ],
            Text(
              title,
              textAlign: TextAlign.center,
              style: OSTypography.title(tokens.textPrimary),
            ),
            if (message != null) ...[
              const SizedBox(height: OSSpacing.sm),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: OSTypography.body(tokens.textSecondary),
              ),
            ],
            if (ctaLabel != null && onCtaPressed != null) ...[
              const SizedBox(height: OSSpacing.lg),
              TextButton(onPressed: onCtaPressed, child: Text(ctaLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}
