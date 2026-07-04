import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:ui_kit/ui_kit.dart';

/// Shared placeholder body for tabs whose feature isn't built yet — proves
/// the 5-tab shell + design tokens work end to end (docs/12 Phase-0 "hello
/// glass" exit gate) without pretending a feature exists before its wave.
class TabPlaceholderScreen extends StatelessWidget {
  const TabPlaceholderScreen({
    super.key,
    required this.title,
    required this.emptyTitle,
    required this.emptyMessage,
    this.trailing,
  });

  final String title;
  final String emptyTitle;
  final String emptyMessage;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).extension<OSTheme>() ?? OSTheme.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(title, style: OSTypography.h2(tokens.textPrimary)),
        actions: [if (trailing != null) trailing!],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(OSSpacing.lg),
          child: GlassCard(
            child: EmptyState(title: emptyTitle, message: emptyMessage),
          ),
        ),
      ),
    );
  }
}
