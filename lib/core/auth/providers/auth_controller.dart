import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:students_grades_platform/core/config/result.dart';
import 'package:students_grades_platform/core/auth/services/supabase_auth_service.dart';

part 'auth_controller.g.dart';

@riverpod
class AuthController extends _$AuthController {
  late final SupabaseAuthService _supabaseAuthService;
  @override
  FutureOr<bool?> build() async {
    _supabaseAuthService = ref.watch(supabaseAuthServiceProvider);
    return null;
  }

  void signOut() async {
    await _supabaseAuthService.signOut();
  }

  void login(String email, String password) async {
    state = const AsyncValue.loading();
    final result = await _supabaseAuthService
        .login(email, password);
    state = switch (result) {
      Success() => const AsyncValue.data(null),
      Failure(:final error) => AsyncValue.error(error, StackTrace.empty),
    };
  }

  void changePassword(String newPassword) async {
    state = const AsyncValue.loading();
    final result = await _supabaseAuthService
        .changePassword(newPassword);
    state = switch (result) {
      Success() => const AsyncValue.data(true),
      Failure(:final error) => AsyncValue.error(error, StackTrace.empty),
    };
  }
}
