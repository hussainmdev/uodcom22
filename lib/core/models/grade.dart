import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:students_grades_platform/core/enum/term.dart';

part 'grade.freezed.dart';

@freezed
abstract class Grade with _$Grade {
  const factory Grade.midterm({
    required String? id,
    required String subjectTitle,
    required Term term,
    required String? studentName,
    required double maxScore,
    required double score,
    required double scoreOf100,
    required double studentsAverage,
  }) = Midterm;
  const factory Grade.continuousAssessment({
    required String? id,
    required String subjectTitle,
    required Term term,
    required String? studentName,
    required double maxScore,
    required double score,
    double? theoryScore,
    double? practicalScore,
    double? activityScore,
    double? activityMaxScore,
    double? theoryMaxScore,
    double? practicalMaxScore,
  }) = ContinuousAssessment;
}