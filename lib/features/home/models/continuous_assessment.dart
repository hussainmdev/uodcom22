import 'package:freezed_annotation/freezed_annotation.dart';

part 'continuous_assessment.freezed.dart';


@freezed
abstract class ContinuousAssessment with _$ContinuousAssessment {
  const factory ContinuousAssessment({
    required String id,
    double? theoryScore,
    double? practicalScore,
    double? theoryMaxScore,
    double? practicalMaxScore,
    double? score,
    double? maxScore,
  }) = _ContinuousAssessment;
}
