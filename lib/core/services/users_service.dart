import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:students_grades_platform/core/config/app_logger.dart';
import 'package:students_grades_platform/core/config/result.dart';
import 'package:students_grades_platform/core/enum/role.dart';
import 'package:students_grades_platform/core/models/app_user.dart';
import 'package:students_grades_platform/core/providers/supabase_client_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'users_service.g.dart';

@riverpod
UsersService usersService(Ref ref) {
  final supabaseClient = ref.watch(supabaseClientProvider);
  return UsersService(supabaseClient);
}

class UsersService {
  final SupabaseClient supabaseClient;

  const UsersService(this.supabaseClient);

  Future<AppUser?> getCurrentUser() async {
    final user = supabaseClient.auth.currentUser;
    if (user == null) {
      return null;
    }
    final userId = user.id;
    try {
      final response = await supabaseClient
          .from('users')
          .select()
          .eq('id', userId)
          .single();
      return response.isEmpty ? null : AppUser.fromJson(response);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Error fetching current user',
        error: e,
        stackTrace: stackTrace,
      );
      return null;
    }
  }

  Future<Result<bool, Object>> isGradesVisible() async {
    final user = supabaseClient.auth.currentUser;
    if (user == null) {
      return Failure('User not found');
    }
    final userId = user.id;
    try {
      final response = await supabaseClient
          .from('users')
          .select('is_included')
          .eq('id', userId)
          .single();
      return Success(response['is_included'] as bool);
    } catch (e, stackTrace) {
      print(e.toString());
      AppLogger.error(
        'Error checking grades visibility',
        error: e,
        stackTrace: stackTrace,
      );

      return Failure('Something went wrong while checking grades visibility');
    }
  }

  Future<Result<void, Object>> setVisibility(bool value) async {
    final user = supabaseClient.auth.currentUser;
    if (user == null) {
      return Failure('User not found');
    }
    final userId = user.id;
    try {
      await supabaseClient
          .from('users')
          .update({'is_included': value})
          .eq('id', userId);
      return Success(null);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Error setting grades visibility',
        error: e,
        stackTrace: stackTrace,
      );
      // TODO: implement better error handling and mapping
      return Failure('Something went wrong while setting grades visibility');
    }
  }

  Future<Result<Role, Object>> getUserRole() async {
    final user = supabaseClient.auth.currentUser;
    if (user == null) {
      return Failure('User not found');
    }
    final userId = user.id;
    try {
      final response = await supabaseClient
          .from('users')
          .select('role')
          .eq('id', userId)
          .single();
      final roleString = response['role'] as String?;
      if (roleString == null) {
        return Failure('Role not found');
      }
      final role = Role.values.firstWhere(
        (r) => r.name == roleString,
        orElse: () => throw Exception('Invalid role value: $roleString'),
      );
      return Success(role);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Error fetching user role',
        error: e,
        stackTrace: stackTrace,
      );
      return Failure('Something went wrong while fetching user role');
    }
  }
}
