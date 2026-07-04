import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

/// No-network UX state banner — shown at the top of a screen while cached
/// data remains visible underneath (docs/10 §10).
class OfflineBanner extends StatelessWidget {
  const OfflineBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: OSSpacing.sm, horizontal: OSSpacing.lg),
      color: OSColors.warning.withValues(alpha: 0.15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.cloud_off_rounded, size: 16, color: OSColors.warning),
          const SizedBox(width: OSSpacing.xs),
          Text(
            "You're offline — showing cached data.",
            style: OSTypography.caption(OSColors.warning),
          ),
        ],
      ),
    );
  }
}
