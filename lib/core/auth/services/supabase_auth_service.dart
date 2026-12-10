import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:students_grades_platform/core/auth/data/auth_error_mapper.dart';
import 'package:students_grades_platform/core/config/app_logger.dart';
import 'package:students_grades_platform/core/config/result.dart';
import 'package:students_grades_platform/core/providers/supabase_client_provider.dart';
import 'package:students_grades_platform/core/providers/locale_controller.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'supabase_auth_service.g.dart';

@riverpod
SupabaseAuthService supabaseAuthService(Ref ref) {
  final supabaseClient = ref.watch(supabaseClientProvider);
  return SupabaseAuthService(ref: ref, supabaseClient: supabaseClient);
}

class SupabaseAuthService {
  const SupabaseAuthService({required this.ref, required this.supabaseClient});

  final Ref ref;

  final SupabaseClient supabaseClient;

  Future<Result> login(String email, String password) async {
    try {
      await supabaseClient.auth.signInWithPassword(
        email: '$email@mail.com',
        password: password,
      );
      return const Success(null);
    } catch (e) {
      AppLogger.error('Error logging in', error: e);
      return Failure(AuthErrorMapper.mapErrorToMessage(e, ref.read(localeControllerProvider)));
    }
  }

  Future<Result> signOut() async {
    try {
      await supabaseClient.auth.signOut();
      return const Success(null);
    } catch (e) {
      AppLogger.error('Error signing out', error: e);
      return Failure(AuthErrorMapper.mapErrorToMessage(e, ref.read(localeControllerProvider)));
    }
  }

  Future<Result> changePassword (String newPassword) async {
    try {
      final user = supabaseClient.auth.currentUser;
      if (user == null) {
        AppLogger.error('No signed in User tried to change password');
        return Failure(AuthErrorMapper.mapErrorToMessage(Exception('User not signed in'), ref.read(localeControllerProvider)));
      }
      await supabaseClient.auth.updateUser(UserAttributes(password: newPassword));
      return const Success(null);
    } catch (e) {
      AppLogger.error('Error changing password', error: e);
      return Failure(AuthErrorMapper.mapErrorToMessage(e, ref.read(localeControllerProvider)));
    }
  }
}
