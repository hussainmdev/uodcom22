import 'package:freezed_annotation/freezed_annotation.dart';

part 'grade_model.freezed.dart';
part 'grade_model.g.dart';


// this is the grade returned after uploading to it publicly as the students asked
@freezed
abstract class GradeModel with _$GradeModel {
  const factory GradeModel({
    @JsonKey(name: "name")required String studentName,
    @JsonKey(name: "grade")required double grade,
  }) = _GradeModel;

  factory GradeModel.fromJson(Map<String, dynamic> json) =>
      _$GradeModelFromJson(json);
}