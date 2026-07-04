import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/application/auth_controller.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../shell/app_shell.dart';

part 'app_router.g.dart';

/// go_router config — docs/02-user-flows.md §1-2. The 5-tab shell is a
/// [StatefulShellRoute] so each tab keeps independent navigation state;
/// deep links (`onesports.app/@user`, `/live/{eventId}`) attach as top-level
/// routes once their features exist (docs/02 §5, docs/07 identity/scoring).
@riverpod
GoRouter router(RouterRef ref) {
  final authState = ref.watch(authControllerProvider);

  return GoRouter(
    initialLocation: '/home',
    redirect: (context, state) {
      final isLoggedIn = authState.valueOrNull != null;
      final isLoggingIn = state.matchedLocation == '/login';

      if (authState.isLoading) return null; // splash stays until resolved
      if (!isLoggedIn && !isLoggingIn) return '/login';
      if (isLoggedIn && isLoggingIn) return '/home';
      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => AppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [GoRoute(path: '/home', builder: (context, state) => const HomeTabScreen())],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/explore', builder: (context, state) => const ExploreTabScreen()),
            ],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: '/create', builder: (context, state) => const CreateTabScreen())],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/community', builder: (context, state) => const CommunityTabScreen()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/profile', builder: (context, state) => const ProfileTabScreen()),
            ],
          ),
        ],
      ),
    ],
  );
}
