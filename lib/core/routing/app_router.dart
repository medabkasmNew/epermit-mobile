import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presenation/screens/login_screen.dart';
import '../../features/auth/presenation/screens/splash_screen.dart';
import '../../features/debug/presentation/screens/debug_screen.dart';
import '../../features/home/presentations/screens/home_screen.dart';
import '../../features/permits/presentations/screens/permits_screen.dart';
import '../../features/profile/presentations/screens/about_screen.dart';
import '../../features/profile/presentations/screens/change_password_screen.dart';
import '../../features/profile/presentations/screens/contact_screen.dart';
import '../../features/profile/presentations/screens/profile_screen.dart';
import '../../features/review/presentations/screens/review_screen.dart';
import '../session/session_notifier.dart';
import 'app_routes.dart';
import 'main_shell.dart';

/// Where the session says the user must be. null = stay where they are.
String? _redirect(SessionStatus session, String location) {
  switch (session) {
    case SessionStatus.unknown:
      return location == AppRoutes.splash ? null : AppRoutes.splash;
    case SessionStatus.unauthenticated:
    case SessionStatus.expired:
      return location == AppRoutes.login ? null : AppRoutes.login;
    case SessionStatus.authenticated:
      return (location == AppRoutes.splash || location == AppRoutes.login)
          ? AppRoutes.home
          : null;
  }
}

/// The only place that decides which screen is shown.
final routerProvider = Provider<GoRouter>((ref) {
  // Tells the router to re-run the redirect whenever the session changes.
  final sessionChanged = ValueNotifier<int>(0);
  ref.listen<SessionStatus>(sessionProvider, (_, __) => sessionChanged.value++);

  final router = GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: sessionChanged,
    redirect: (context, state) =>
        _redirect(ref.read(sessionProvider), state.matchedLocation),
    routes: [
      GoRoute(path: AppRoutes.splash, builder: (_, __) => const SplashScreen()),
      GoRoute(path: AppRoutes.login, builder: (_, __) => const LoginScreen()),
      if (kDebugMode)
        GoRoute(path: AppRoutes.debug, builder: (_, __) => const DebugScreen()),

      // The four tabs. Each branch keeps its own page stack and state.
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: AppRoutes.home, builder: (_, __) => const HomeScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: AppRoutes.permits, builder: (_, __) => const PermitsScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: AppRoutes.review, builder: (_, __) => const ReviewScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.profile,
              builder: (_, __) => const ProfileScreen(),
              routes: [
                GoRoute(
                  path: AppRoutes.contactSegment,
                  builder: (_, __) => const ContactScreen(),
                ),
                GoRoute(
                  path: AppRoutes.aboutSegment,
                  builder: (_, __) => const AboutScreen(),
                ),
                GoRoute(
                  path: AppRoutes.changePasswordSegment,
                  builder: (_, __) => const ChangePasswordScreen(),
                ),
              ],
            ),
          ]),
        ],
      ),
    ],
  );

  ref.onDispose(() {
    router.dispose();
    sessionChanged.dispose();
  });
  return router;
});