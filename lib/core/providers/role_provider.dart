import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:students_grades_platform/core/config/result.dart';
import 'package:students_grades_platform/core/enum/role.dart';
import 'package:students_grades_platform/core/services/users_service.dart';

part 'role_provider.g.dart';

@Riverpod(keepAlive: true)
Future<Role> role(Ref ref) async {
  final service = ref.read(usersServiceProvider);
  final result = await service.getUserRole();
  return switch (result) {
    Success(:var data) => data,
    Failure(:var error) => throw Exception('Failed to fetch user role: $error'),
  };
}