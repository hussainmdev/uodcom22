import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:students_grades_platform/core/config/router/router_refresh_notifier.dart';
import 'package:students_grades_platform/core/enum/app_route.dart';
import 'package:students_grades_platform/core/enum/auth_status.dart';
import 'package:students_grades_platform/core/enum/role.dart';
import 'package:students_grades_platform/core/providers/auth_state_notifier.dart';
import 'package:students_grades_platform/core/auth/screens/log_in_screen.dart';
import 'package:students_grades_platform/core/providers/role_provider.dart';
import 'package:students_grades_platform/features/admin/screens/admin_screen.dart';
import 'package:students_grades_platform/features/home/screens/subject_details_screen.dart';
import 'package:students_grades_platform/features/home/screens/subjects_screen.dart';
import 'package:students_grades_platform/features/main-shell/shell_screen.dart';
import 'package:students_grades_platform/features/settings/screens/change_password_screen.dart';
import 'package:students_grades_platform/features/settings/screens/settings_screen.dart';
import 'package:students_grades_platform/features/splash/splash_screen.dart';

part 'router.g.dart';

@riverpod
GoRouter goRouter(Ref ref) {
  final routerRefreshNotifier = RouterRefreshNotifier(ref);

  return GoRouter(
    initialLocation: AppRoute.subjects.path,
    routes: [
      ShellRoute(
        builder: (context, state, child) =>
            MainShellScreen(state: state, child: child),
        routes: [
          GoRoute(
            path: AppRoute.subjects.path,
            name: AppRoute.subjects.name,
            builder: (context, state) => SubjectsScreen(),
          ),
          GoRoute(
            path: AppRoute.subjectDetails.path,
            name: AppRoute.subjectDetails.name,
            builder: (context, state) {
              final subjectId = state.pathParameters['subjectId']!;
              return SubjectDetailsScreen(subjectId: subjectId);
            },
          ),
          GoRoute(
            path: AppRoute.settings.path,
            name: AppRoute.settings.name,
            builder: (context, state) => SettingsScreen(),
          ),
          GoRoute(
            path: AppRoute.changePassword.path,
            name: AppRoute.changePassword.name,
            builder: (context, state) => ChangePasswordScreen(),
          ),
          GoRoute(
            path: AppRoute.admin.path,
            name: AppRoute.admin.name,
            builder: (context, state) => AdminScreen(),
          ),
        ],
      ),

      GoRoute(
        path: AppRoute.login.path,
        name: AppRoute.login.name,
        builder: (context, state) => LogInScreen(),
      ),
      GoRoute(
        path: AppRoute.splash.path,
        name: AppRoute.splash.name,
        builder: (context, state) => SplashScreen(),
      ),
    ],
    redirect: (context, state) async {
      final result = ref.watch(authStateProvider);
      final user = switch (result) {
        AsyncData(value: final authState) => switch (authState.status) {
          AuthStatus.authenticated ||
          AuthStatus.authenticatedOffline => authState.user,
          _ => null,
        },
        _ => null,
      };
      final isLoading = result.isLoading;
      if (isLoading) {
        return AppRoute.splash.path;
      }
      final isLoggedIn = user != null;
      final isLoggingIn = state.matchedLocation == AppRoute.login.path;
      if (isLoggedIn) {
        if (isLoggingIn) {
          return AppRoute.subjects.path;
        }
      } else {
        return isLoggingIn ? null : AppRoute.login.path;
      }
      final navigatingToAdmin = state.matchedLocation == AppRoute.admin.path;
      final isNotAdmin = ref.watch(roleProvider).value != Role.admin;
      if (navigatingToAdmin && isNotAdmin) {
        return AppRoute.subjects.path;
      }
      return null;
    },
    refreshListenable: routerRefreshNotifier,
  );
}
