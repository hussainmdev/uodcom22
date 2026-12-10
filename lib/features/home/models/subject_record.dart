import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:students_grades_platform/core/enum/term.dart';
import 'package:students_grades_platform/features/home/models/assessment_item.dart';
import 'package:students_grades_platform/features/home/models/continuous_assessment.dart';
import 'package:students_grades_platform/features/home/models/midterm.dart';

part 'subject_record.freezed.dart';

@freezed
abstract class SubjectRecord with _$SubjectRecord {
  const factory SubjectRecord({
    required String id,
    required String title,
    required Term term,
    ContinuousAssessment? continuousAssessment,
    List<Midterm>? midterms,
    List<AssessmentItem>? assessmentItems,
  }) = _SubjectRecord;
}