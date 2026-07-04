import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';

enum SyncStatus { synced, queued, failed }

/// Offline-outbox sync indicator used on the scoring/check-in panels
/// (docs/03 §5, docs/09 §5) — green/yellow/red per the spec.
class SyncStatusDot extends StatelessWidget {
  const SyncStatusDot({super.key, required this.status});

  final SyncStatus status;

  Color get _color => switch (status) {
        SyncStatus.synced => OSColors.success,
        SyncStatus.queued => OSColors.warning,
        SyncStatus.failed => OSColors.error,
      };

  String get _label => switch (status) {
        SyncStatus.synced => 'Synced',
        SyncStatus.queued => 'Syncing…',
        SyncStatus.failed => 'Sync failed',
      };

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).extension<OSTheme>() ?? OSTheme.dark;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: _color, shape: BoxShape.circle),
        ),
        const SizedBox(width: OSSpacing.xs),
        Text(_label, style: OSTypography.caption(tokens.textSecondary)),
      ],
    );
  }
}
