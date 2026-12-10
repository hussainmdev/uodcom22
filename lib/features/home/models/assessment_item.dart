import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:students_grades_platform/features/home/enum/assessment_item_type.dart';

part 'assessment_item.freezed.dart';


@freezed
abstract class AssessmentItem with _$AssessmentItem {
  const factory AssessmentItem({
    required String id,
    required String title,
    required String arabicTitle,
    required double maxScore,
    required double score,
    required AssessmentItemType type,
    required bool isPartOfContinuousAssessment,
  }) = _AssessmentItem;
}