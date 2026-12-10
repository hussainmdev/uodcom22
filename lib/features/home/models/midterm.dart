import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:students_grades_platform/features/home/enum/midterm_type.dart';

part 'midterm.freezed.dart';

@freezed
abstract class Midterm with _$Midterm {
  const factory Midterm({
    required String id,
    required double score,
    double? scoreOF100,
    required double maxScore,
    required MidtermType type,
    double? avgScore,
  }) = _Midterm;
}
