// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grade_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GradeModel _$GradeModelFromJson(Map<String, dynamic> json) => _GradeModel(
  studentName: json['name'] as String,
  grade: (json['grade'] as num).toDouble(),
);

Map<String, dynamic> _$GradeModelToJson(_GradeModel instance) =>
    <String, dynamic>{'name': instance.studentName, 'grade': instance.grade};
