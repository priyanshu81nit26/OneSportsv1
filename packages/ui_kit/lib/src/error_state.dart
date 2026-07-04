import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

/// Error UX state — friendly message + Retry, never a raw exception
/// (docs/10 §10). Feed the mapped [Failure.message], not a stack trace.
class ErrorState extends StatelessWidget {
  const ErrorState({
    super.key,
    this.message = "Something went wrong. Let's try that again.",
    this.onRetry,
    this.onReport,
  });

  final String message;
  final VoidCallback? onRetry;
  final VoidCallback? onReport;

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).extension<OSTheme>() ?? OSTheme.dark;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(OSSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline_rounded, size: 48, color: OSColors.error),
            const SizedBox(height: OSSpacing.md),
            Text(
              message,
              textAlign: TextAlign.center,
              style: OSTypography.body(tokens.textSecondary),
            ),
            const SizedBox(height: OSSpacing.lg),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (onRetry != null)
                  TextButton(onPressed: onRetry, child: const Text('Retry')),
                if (onReport != null)
                  TextButton(onPressed: onReport, child: const Text('Report issue')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
