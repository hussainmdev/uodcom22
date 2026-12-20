// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'continuous_assessment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ContinuousAssessment {

 String get id; double? get theoryScore; double? get practicalScore; double? get theoryMaxScore; double? get practicalMaxScore; double? get score; double? get maxScore;
/// Create a copy of ContinuousAssessment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContinuousAssessmentCopyWith<ContinuousAssessment> get copyWith => _$ContinuousAssessmentCopyWithImpl<ContinuousAssessment>(this as ContinuousAssessment, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ContinuousAssessment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContinuousAssessment&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.theoryScore, _this.theoryScore) || other.theoryScore == _this.theoryScore)&&(identical(other.practicalScore, _this.practicalScore) || other.practicalScore == _this.practicalScore)&&(identical(other.theoryMaxScore, _this.theoryMaxScore) || other.theoryMaxScore == _this.theoryMaxScore)&&(identical(other.practicalMaxScore, _this.practicalMaxScore) || other.practicalMaxScore == _this.practicalMaxScore)&&(identical(other.score, _this.score) || other.score == _this.score)&&(identical(other.maxScore, _this.maxScore) || other.maxScore == _this.maxScore));
}


@override
int get hashCode {
  final _this = this as ContinuousAssessment;
  return Object.hash(runtimeType,_this.id,_this.theoryScore,_this.practicalScore,_this.theoryMaxScore,_this.practicalMaxScore,_this.score,_this.maxScore);
}

@override
String toString() {
  final _this = this as ContinuousAssessment;
  return 'ContinuousAssessment(id: ${_this.id}, theoryScore: ${_this.theoryScore}, practicalScore: ${_this.practicalScore}, theoryMaxScore: ${_this.theoryMaxScore}, practicalMaxScore: ${_this.practicalMaxScore}, score: ${_this.score}, maxScore: ${_this.maxScore})';
}


}

/// @nodoc
abstract mixin class $ContinuousAssessmentCopyWith<$Res>  {
  factory $ContinuousAssessmentCopyWith(ContinuousAssessment value, $Res Function(ContinuousAssessment) _then) = _$ContinuousAssessmentCopyWithImpl;
@useResult
$Res call({
 String id, double? theoryScore, double? practicalScore, double? theoryMaxScore, double? practicalMaxScore, double? score, double? maxScore
});




}
/// @nodoc
class _$ContinuousAssessmentCopyWithImpl<$Res>
    implements $ContinuousAssessmentCopyWith<$Res> {
  _$ContinuousAssessmentCopyWithImpl(this._self, this._then);

  final ContinuousAssessment _self;
  final $Res Function(ContinuousAssessment) _then;

/// Create a copy of ContinuousAssessment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? theoryScore = freezed,Object? practicalScore = freezed,Object? theoryMaxScore = freezed,Object? practicalMaxScore = freezed,Object? score = freezed,Object? maxScore = freezed,}) {
  return _then(ContinuousAssessment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,theoryScore: freezed == theoryScore ? _self.theoryScore : theoryScore // ignore: cast_nullable_to_non_nullable
as double?,practicalScore: freezed == practicalScore ? _self.practicalScore : practicalScore // ignore: cast_nullable_to_non_nullable
as double?,theoryMaxScore: freezed == theoryMaxScore ? _self.theoryMaxScore : theoryMaxScore // ignore: cast_nullable_to_non_nullable
as double?,practicalMaxScore: freezed == practicalMaxScore ? _self.practicalMaxScore : practicalMaxScore // ignore: cast_nullable_to_non_nullable
as double?,score: freezed == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double?,maxScore: freezed == maxScore ? _self.maxScore : maxScore // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [ContinuousAssessment].
extension ContinuousAssessmentPatterns on ContinuousAssessment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContinuousAssessment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContinuousAssessment() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContinuousAssessment value)  $default,){
final _that = this;
switch (_that) {
case _ContinuousAssessment():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContinuousAssessment value)?  $default,){
final _that = this;
switch (_that) {
case _ContinuousAssessment() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  double? theoryScore,  double? practicalScore,  double? theoryMaxScore,  double? practicalMaxScore,  double? score,  double? maxScore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContinuousAssessment() when $default != null:
return $default(_that.id,_that.theoryScore,_that.practicalScore,_that.theoryMaxScore,_that.practicalMaxScore,_that.score,_that.maxScore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  double? theoryScore,  double? practicalScore,  double? theoryMaxScore,  double? practicalMaxScore,  double? score,  double? maxScore)  $default,) {final _that = this;
switch (_that) {
case _ContinuousAssessment():
return $default(_that.id,_that.theoryScore,_that.practicalScore,_that.theoryMaxScore,_that.practicalMaxScore,_that.score,_that.maxScore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  double? theoryScore,  double? practicalScore,  double? theoryMaxScore,  double? practicalMaxScore,  double? score,  double? maxScore)?  $default,) {final _that = this;
switch (_that) {
case _ContinuousAssessment() when $default != null:
return $default(_that.id,_that.theoryScore,_that.practicalScore,_that.theoryMaxScore,_that.practicalMaxScore,_that.score,_that.maxScore);case _:
  return null;

}
}

}

/// @nodoc


class _ContinuousAssessment implements ContinuousAssessment {
  const _ContinuousAssessment({required this.id, this.theoryScore, this.practicalScore, this.theoryMaxScore, this.practicalMaxScore, this.score, this.maxScore});
  

@override final  String id;
@override final  double? theoryScore;
@override final  double? practicalScore;
@override final  double? theoryMaxScore;
@override final  double? practicalMaxScore;
@override final  double? score;
@override final  double? maxScore;

/// Create a copy of ContinuousAssessment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContinuousAssessmentCopyWith<_ContinuousAssessment> get copyWith => __$ContinuousAssessmentCopyWithImpl<_ContinuousAssessment>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContinuousAssessment&&(identical(other.id, id) || other.id == id)&&(identical(other.theoryScore, theoryScore) || other.theoryScore == theoryScore)&&(identical(other.practicalScore, practicalScore) || other.practicalScore == practicalScore)&&(identical(other.theoryMaxScore, theoryMaxScore) || other.theoryMaxScore == theoryMaxScore)&&(identical(other.practicalMaxScore, practicalMaxScore) || other.practicalMaxScore == practicalMaxScore)&&(identical(other.score, score) || other.score == score)&&(identical(other.maxScore, maxScore) || other.maxScore == maxScore));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,theoryScore,practicalScore,theoryMaxScore,practicalMaxScore,score,maxScore);
}

@override
String toString() {
    return 'ContinuousAssessment(id: $id, theoryScore: $theoryScore, practicalScore: $practicalScore, theoryMaxScore: $theoryMaxScore, practicalMaxScore: $practicalMaxScore, score: $score, maxScore: $maxScore)';
}


}

/// @nodoc
abstract mixin class _$ContinuousAssessmentCopyWith<$Res> implements $ContinuousAssessmentCopyWith<$Res> {
  factory _$ContinuousAssessmentCopyWith(_ContinuousAssessment value, $Res Function(_ContinuousAssessment) _then) = __$ContinuousAssessmentCopyWithImpl;
@override @useResult
$Res call({
 String id, double? theoryScore, double? practicalScore, double? theoryMaxScore, double? practicalMaxScore, double? score, double? maxScore
});




}
/// @nodoc
class __$ContinuousAssessmentCopyWithImpl<$Res>
    implements _$ContinuousAssessmentCopyWith<$Res> {
  __$ContinuousAssessmentCopyWithImpl(this._self, this._then);

  final _ContinuousAssessment _self;
  final $Res Function(_ContinuousAssessment) _then;

/// Create a copy of ContinuousAssessment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? theoryScore = freezed,Object? practicalScore = freezed,Object? theoryMaxScore = freezed,Object? practicalMaxScore = freezed,Object? score = freezed,Object? maxScore = freezed,}) {
  return _then(_ContinuousAssessment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,theoryScore: freezed == theoryScore ? _self.theoryScore : theoryScore // ignore: cast_nullable_to_non_nullable
as double?,practicalScore: freezed == practicalScore ? _self.practicalScore : practicalScore // ignore: cast_nullable_to_non_nullable
as double?,theoryMaxScore: freezed == theoryMaxScore ? _self.theoryMaxScore : theoryMaxScore // ignore: cast_nullable_to_non_nullable
as double?,practicalMaxScore: freezed == practicalMaxScore ? _self.practicalMaxScore : practicalMaxScore // ignore: cast_nullable_to_non_nullable
as double?,score: freezed == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double?,maxScore: freezed == maxScore ? _self.maxScore : maxScore // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
