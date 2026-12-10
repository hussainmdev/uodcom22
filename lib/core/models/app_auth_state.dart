import 'package:students_grades_platform/core/enum/auth_status.dart';
import 'package:students_grades_platform/core/models/app_user.dart';

class AppAuthState {
  final AuthStatus status;
  final AppUser? user;
  final String? errorMessage;

  const AppAuthState({
    required this.status,
    this.user,
    this.errorMessage,
  });

  factory AppAuthState.initial() => const AppAuthState(status: AuthStatus.initial);
  factory AppAuthState.unauthenticated([String? msg]) =>
      AppAuthState(status: AuthStatus.unauthenticated, errorMessage: msg);
  factory AppAuthState.authenticated(AppUser user) =>
      AppAuthState(status: AuthStatus.authenticated, user: user);
  factory AppAuthState.authenticatedOffline(AppUser user) =>
      AppAuthState(status: AuthStatus.authenticatedOffline, user: user);
}