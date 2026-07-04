import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../features/auth/application/auth_controller.dart';
import 'tab_placeholder_screen.dart';

/// The 5-tab bottom navigation (docs/02-user-flows.md §1). Wraps
/// [StatefulShellRoute]'s branch navigator so each tab keeps its own stack.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  static const _tabs = [
    (label: 'Home', icon: Icons.home_rounded),
    (label: 'Explore', icon: Icons.explore_rounded),
    (label: 'Create', icon: Icons.add_circle_rounded),
    (label: 'Community', icon: Icons.groups_rounded),
    (label: 'Profile', icon: Icons.person_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final tokens = Theme.of(context).extension<OSTheme>() ?? OSTheme.dark;

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
        backgroundColor: tokens.bgElevated,
        destinations: [
          for (final tab in _tabs)
            NavigationDestination(icon: Icon(tab.icon), label: tab.label),
        ],
      ),
    );
  }
}

class HomeTabScreen extends StatelessWidget {
  const HomeTabScreen({super.key});
  @override
  Widget build(BuildContext context) => const TabPlaceholderScreen(
        title: 'ONESPORTS',
        emptyTitle: 'No events nearby yet',
        emptyMessage: 'Be the first to create one in your city.',
      );
}

class ExploreTabScreen extends StatelessWidget {
  const ExploreTabScreen({super.key});
  @override
  Widget build(BuildContext context) => const TabPlaceholderScreen(
        title: 'Explore',
        emptyTitle: 'Nothing on the map here',
        emptyMessage: 'Try a wider radius or a different city.',
      );
}

class CreateTabScreen extends StatelessWidget {
  const CreateTabScreen({super.key});
  @override
  Widget build(BuildContext context) => const TabPlaceholderScreen(
        title: 'Create',
        emptyTitle: 'Event creation wizard',
        emptyMessage: 'Coming in MVP 1 — see docs/11-roadmap.md.',
      );
}

class CommunityTabScreen extends StatelessWidget {
  const CommunityTabScreen({super.key});
  @override
  Widget build(BuildContext context) => const TabPlaceholderScreen(
        title: 'Community',
        emptyTitle: "You haven't joined any communities",
        emptyMessage: 'Discover one to get started.',
      );
}

class ProfileTabScreen extends ConsumerWidget {
  const ProfileTabScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return TabPlaceholderScreen(
      title: 'Profile',
      emptyTitle: 'Your profile',
      emptyMessage: 'Stats, badges, and settings land in MVP 1.',
      trailing: IconButton(
        icon: const Icon(Icons.logout_rounded),
        tooltip: 'Sign out',
        onPressed: () => ref.read(authControllerProvider.notifier).signOut(),
      ),
    );
  }
}
