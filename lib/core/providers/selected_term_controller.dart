import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:students_grades_platform/core/enum/term.dart';
import 'package:students_grades_platform/core/services/shared_preferences_service.dart';

part 'selected_term_controller.g.dart';

@riverpod
Term initialTerm(Ref ref) {
  return Term.first;
}

@Riverpod(keepAlive: true)
class SelectedTermController extends _$SelectedTermController {
  @override
  Term build() => ref.read(initialTermProvider);

  void updateTerm(Term term) {
    state = term;
    ref.read(sharedPreferencesServiceProvider).setTerm(term);
  }
}