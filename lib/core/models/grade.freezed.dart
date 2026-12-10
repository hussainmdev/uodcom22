// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'grade.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Grade {

 String? get id; String get subjectTitle; Term get term; String? get studentName; double get maxScore; double get score;
/// Create a copy of Grade
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GradeCopyWith<Grade> get copyWith => _$GradeCopyWithImpl<Grade>(this as Grade, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Grade&&(identical(other.id, id) || other.id == id)&&(identical(other.subjectTitle, subjectTitle) || other.subjectTitle == subjectTitle)&&(identical(other.term, term) || other.term == term)&&(identical(other.studentName, studentName) || other.studentName == studentName)&&(identical(other.maxScore, maxScore) || other.maxScore == maxScore)&&(identical(other.score, score) || other.score == score));
}


@override
int get hashCode => Object.hash(runtimeType,id,subjectTitle,term,studentName,maxScore,score);

@override
String toString() {
  return 'Grade(id: $id, subjectTitle: $subjectTitle, term: $term, studentName: $studentName, maxScore: $maxScore, score: $score)';
}


}

/// @nodoc
abstract mixin class $GradeCopyWith<$Res>  {
  factory $GradeCopyWith(Grade value, $Res Function(Grade) _then) = _$GradeCopyWithImpl;
@useResult
$Res call({
 String? id, String subjectTitle, Term term, String? studentName, double maxScore, double score
});




}
/// @nodoc
class _$GradeCopyWithImpl<$Res>
    implements $GradeCopyWith<$Res> {
  _$GradeCopyWithImpl(this._self, this._then);

  final Grade _self;
  final $Res Function(Grade) _then;

/// Create a copy of Grade
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? subjectTitle = null,Object? term = null,Object? studentName = freezed,Object? maxScore = null,Object? score = null,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,subjectTitle: null == subjectTitle ? _self.subjectTitle : subjectTitle // ignore: cast_nullable_to_non_nullable
as String,term: null == term ? _self.term : term // ignore: cast_nullable_to_non_nullable
as Term,studentName: freezed == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String?,maxScore: null == maxScore ? _self.maxScore : maxScore // ignore: cast_nullable_to_non_nullable
as double,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [Grade].
extension GradePatterns on Grade {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Midterm value)?  midterm,TResult Function( ContinuousAssessment value)?  continuousAssessment,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Midterm() when midterm != null:
return midterm(_that);case ContinuousAssessment() when continuousAssessment != null:
return continuousAssessment(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Midterm value)  midterm,required TResult Function( ContinuousAssessment value)  continuousAssessment,}){
final _that = this;
switch (_that) {
case Midterm():
return midterm(_that);case ContinuousAssessment():
return continuousAssessment(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Midterm value)?  midterm,TResult? Function( ContinuousAssessment value)?  continuousAssessment,}){
final _that = this;
switch (_that) {
case Midterm() when midterm != null:
return midterm(_that);case ContinuousAssessment() when continuousAssessment != null:
return continuousAssessment(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String? id,  String subjectTitle,  Term term,  String? studentName,  double maxScore,  double score,  double scoreOf100,  double studentsAverage)?  midterm,TResult Function( String? id,  String subjectTitle,  Term term,  String? studentName,  double maxScore,  double score,  double? theoryScore,  double? practicalScore,  double? activityScore,  double? activityMaxScore,  double? theoryMaxScore,  double? practicalMaxScore)?  continuousAssessment,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Midterm() when midterm != null:
return midterm(_that.id,_that.subjectTitle,_that.term,_that.studentName,_that.maxScore,_that.score,_that.scoreOf100,_that.studentsAverage);case ContinuousAssessment() when continuousAssessment != null:
return continuousAssessment(_that.id,_that.subjectTitle,_that.term,_that.studentName,_that.maxScore,_that.score,_that.theoryScore,_that.practicalScore,_that.activityScore,_that.activityMaxScore,_that.theoryMaxScore,_that.practicalMaxScore);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String? id,  String subjectTitle,  Term term,  String? studentName,  double maxScore,  double score,  double scoreOf100,  double studentsAverage)  midterm,required TResult Function( String? id,  String subjectTitle,  Term term,  String? studentName,  double maxScore,  double score,  double? theoryScore,  double? practicalScore,  double? activityScore,  double? activityMaxScore,  double? theoryMaxScore,  double? practicalMaxScore)  continuousAssessment,}) {final _that = this;
switch (_that) {
case Midterm():
return midterm(_that.id,_that.subjectTitle,_that.term,_that.studentName,_that.maxScore,_that.score,_that.scoreOf100,_that.studentsAverage);case ContinuousAssessment():
return continuousAssessment(_that.id,_that.subjectTitle,_that.term,_that.studentName,_that.maxScore,_that.score,_that.theoryScore,_that.practicalScore,_that.activityScore,_that.activityMaxScore,_that.theoryMaxScore,_that.practicalMaxScore);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String? id,  String subjectTitle,  Term term,  String? studentName,  double maxScore,  double score,  double scoreOf100,  double studentsAverage)?  midterm,TResult? Function( String? id,  String subjectTitle,  Term term,  String? studentName,  double maxScore,  double score,  double? theoryScore,  double? practicalScore,  double? activityScore,  double? activityMaxScore,  double? theoryMaxScore,  double? practicalMaxScore)?  continuousAssessment,}) {final _that = this;
switch (_that) {
case Midterm() when midterm != null:
return midterm(_that.id,_that.subjectTitle,_that.term,_that.studentName,_that.maxScore,_that.score,_that.scoreOf100,_that.studentsAverage);case ContinuousAssessment() when continuousAssessment != null:
return continuousAssessment(_that.id,_that.subjectTitle,_that.term,_that.studentName,_that.maxScore,_that.score,_that.theoryScore,_that.practicalScore,_that.activityScore,_that.activityMaxScore,_that.theoryMaxScore,_that.practicalMaxScore);case _:
  return null;

}
}

}

/// @nodoc


class Midterm implements Grade {
  const Midterm({required this.id, required this.subjectTitle, required this.term, required this.studentName, required this.maxScore, required this.score, required this.scoreOf100, required this.studentsAverage});
  

@override final  String? id;
@override final  String subjectTitle;
@override final  Term term;
@override final  String? studentName;
@override final  double maxScore;
@override final  double score;
 final  double scoreOf100;
 final  double studentsAverage;

/// Create a copy of Grade
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MidtermCopyWith<Midterm> get copyWith => _$MidtermCopyWithImpl<Midterm>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Midterm&&(identical(other.id, id) || other.id == id)&&(identical(other.subjectTitle, subjectTitle) || other.subjectTitle == subjectTitle)&&(identical(other.term, term) || other.term == term)&&(identical(other.studentName, studentName) || other.studentName == studentName)&&(identical(other.maxScore, maxScore) || other.maxScore == maxScore)&&(identical(other.score, score) || other.score == score)&&(identical(other.scoreOf100, scoreOf100) || other.scoreOf100 == scoreOf100)&&(identical(other.studentsAverage, studentsAverage) || other.studentsAverage == studentsAverage));
}


@override
int get hashCode => Object.hash(runtimeType,id,subjectTitle,term,studentName,maxScore,score,scoreOf100,studentsAverage);

@override
String toString() {
  return 'Grade.midterm(id: $id, subjectTitle: $subjectTitle, term: $term, studentName: $studentName, maxScore: $maxScore, score: $score, scoreOf100: $scoreOf100, studentsAverage: $studentsAverage)';
}


}

/// @nodoc
abstract mixin class $MidtermCopyWith<$Res> implements $GradeCopyWith<$Res> {
  factory $MidtermCopyWith(Midterm value, $Res Function(Midterm) _then) = _$MidtermCopyWithImpl;
@override @useResult
$Res call({
 String? id, String subjectTitle, Term term, String? studentName, double maxScore, double score, double scoreOf100, double studentsAverage
});




}
/// @nodoc
class _$MidtermCopyWithImpl<$Res>
    implements $MidtermCopyWith<$Res> {
  _$MidtermCopyWithImpl(this._self, this._then);

  final Midterm _self;
  final $Res Function(Midterm) _then;

/// Create a copy of Grade
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? subjectTitle = null,Object? term = null,Object? studentName = freezed,Object? maxScore = null,Object? score = null,Object? scoreOf100 = null,Object? studentsAverage = null,}) {
  return _then(Midterm(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,subjectTitle: null == subjectTitle ? _self.subjectTitle : subjectTitle // ignore: cast_nullable_to_non_nullable
as String,term: null == term ? _self.term : term // ignore: cast_nullable_to_non_nullable
as Term,studentName: freezed == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String?,maxScore: null == maxScore ? _self.maxScore : maxScore // ignore: cast_nullable_to_non_nullable
as double,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,scoreOf100: null == scoreOf100 ? _self.scoreOf100 : scoreOf100 // ignore: cast_nullable_to_non_nullable
as double,studentsAverage: null == studentsAverage ? _self.studentsAverage : studentsAverage // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class ContinuousAssessment implements Grade {
  const ContinuousAssessment({required this.id, required this.subjectTitle, required this.term, required this.studentName, required this.maxScore, required this.score, this.theoryScore, this.practicalScore, this.activityScore, this.activityMaxScore, this.theoryMaxScore, this.practicalMaxScore});
  

@override final  String? id;
@override final  String subjectTitle;
@override final  Term term;
@override final  String? studentName;
@override final  double maxScore;
@override final  double score;
 final  double? theoryScore;
 final  double? practicalScore;
 final  double? activityScore;
 final  double? activityMaxScore;
 final  double? theoryMaxScore;
 final  double? practicalMaxScore;

/// Create a copy of Grade
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContinuousAssessmentCopyWith<ContinuousAssessment> get copyWith => _$ContinuousAssessmentCopyWithImpl<ContinuousAssessment>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContinuousAssessment&&(identical(other.id, id) || other.id == id)&&(identical(other.subjectTitle, subjectTitle) || other.subjectTitle == subjectTitle)&&(identical(other.term, term) || other.term == term)&&(identical(other.studentName, studentName) || other.studentName == studentName)&&(identical(other.maxScore, maxScore) || other.maxScore == maxScore)&&(identical(other.score, score) || other.score == score)&&(identical(other.theoryScore, theoryScore) || other.theoryScore == theoryScore)&&(identical(other.practicalScore, practicalScore) || other.practicalScore == practicalScore)&&(identical(other.activityScore, activityScore) || other.activityScore == activityScore)&&(identical(other.activityMaxScore, activityMaxScore) || other.activityMaxScore == activityMaxScore)&&(identical(other.theoryMaxScore, theoryMaxScore) || other.theoryMaxScore == theoryMaxScore)&&(identical(other.practicalMaxScore, practicalMaxScore) || other.practicalMaxScore == practicalMaxScore));
}


@override
int get hashCode => Object.hash(runtimeType,id,subjectTitle,term,studentName,maxScore,score,theoryScore,practicalScore,activityScore,activityMaxScore,theoryMaxScore,practicalMaxScore);

@override
String toString() {
  return 'Grade.continuousAssessment(id: $id, subjectTitle: $subjectTitle, term: $term, studentName: $studentName, maxScore: $maxScore, score: $score, theoryScore: $theoryScore, practicalScore: $practicalScore, activityScore: $activityScore, activityMaxScore: $activityMaxScore, theoryMaxScore: $theoryMaxScore, practicalMaxScore: $practicalMaxScore)';
}


}

/// @nodoc
abstract mixin class $ContinuousAssessmentCopyWith<$Res> implements $GradeCopyWith<$Res> {
  factory $ContinuousAssessmentCopyWith(ContinuousAssessment value, $Res Function(ContinuousAssessment) _then) = _$ContinuousAssessmentCopyWithImpl;
@override @useResult
$Res call({
 String? id, String subjectTitle, Term term, String? studentName, double maxScore, double score, double? theoryScore, double? practicalScore, double? activityScore, double? activityMaxScore, double? theoryMaxScore, double? practicalMaxScore
});




}
/// @nodoc
class _$ContinuousAssessmentCopyWithImpl<$Res>
    implements $ContinuousAssessmentCopyWith<$Res> {
  _$ContinuousAssessmentCopyWithImpl(this._self, this._then);

  final ContinuousAssessment _self;
  final $Res Function(ContinuousAssessment) _then;

/// Create a copy of Grade
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? subjectTitle = null,Object? term = null,Object? studentName = freezed,Object? maxScore = null,Object? score = null,Object? theoryScore = freezed,Object? practicalScore = freezed,Object? activityScore = freezed,Object? activityMaxScore = freezed,Object? theoryMaxScore = freezed,Object? practicalMaxScore = freezed,}) {
  return _then(ContinuousAssessment(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,subjectTitle: null == subjectTitle ? _self.subjectTitle : subjectTitle // ignore: cast_nullable_to_non_nullable
as String,term: null == term ? _self.term : term // ignore: cast_nullable_to_non_nullable
as Term,studentName: freezed == studentName ? _self.studentName : studentName // ignore: cast_nullable_to_non_nullable
as String?,maxScore: null == maxScore ? _self.maxScore : maxScore // ignore: cast_nullable_to_non_nullable
as double,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,theoryScore: freezed == theoryScore ? _self.theoryScore : theoryScore // ignore: cast_nullable_to_non_nullable
as double?,practicalScore: freezed == practicalScore ? _self.practicalScore : practicalScore // ignore: cast_nullable_to_non_nullable
as double?,activityScore: freezed == activityScore ? _self.activityScore : activityScore // ignore: cast_nullable_to_non_nullable
as double?,activityMaxScore: freezed == activityMaxScore ? _self.activityMaxScore : activityMaxScore // ignore: cast_nullable_to_non_nullable
as double?,theoryMaxScore: freezed == theoryMaxScore ? _self.theoryMaxScore : theoryMaxScore // ignore: cast_nullable_to_non_nullable
as double?,practicalMaxScore: freezed == practicalMaxScore ? _self.practicalMaxScore : practicalMaxScore // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
