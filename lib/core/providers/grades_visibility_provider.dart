import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:students_grades_platform/core/config/result.dart';
import 'package:students_grades_platform/core/services/users_service.dart';

part 'grades_visibility_provider.g.dart';

@riverpod
class GradesVisibility extends _$GradesVisibility {
  @override
  Future<bool> build() async {
    final usersService = ref.read(usersServiceProvider);
    final result = await usersService.isGradesVisible();
    return switch (result) {
      Success(:final data) => data,
      Failure(:final error) => throw Exception(
        'Failed to fetch grades visibility: $error',
      ),
    };
  }

  void setVisibility(bool value) async {
    final usersService = ref.read(usersServiceProvider);
    final result = await usersService.setVisibility(value);
    switch (result) {
      case Success():
        state = AsyncValue.data(value);
      case Failure(:final error):
        state = AsyncValue.error(
          'Failed to toggle grades visibility: $error',
          StackTrace.current,
        );
    }
  }
}
