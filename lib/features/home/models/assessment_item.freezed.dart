// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'assessment_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AssessmentItem {

 String get id; String get title; String get arabicTitle; double get maxScore; double get score; AssessmentItemType get type; bool get isPartOfContinuousAssessment;
/// Create a copy of AssessmentItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AssessmentItemCopyWith<AssessmentItem> get copyWith => _$AssessmentItemCopyWithImpl<AssessmentItem>(this as AssessmentItem, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AssessmentItem&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.arabicTitle, arabicTitle) || other.arabicTitle == arabicTitle)&&(identical(other.maxScore, maxScore) || other.maxScore == maxScore)&&(identical(other.score, score) || other.score == score)&&(identical(other.type, type) || other.type == type)&&(identical(other.isPartOfContinuousAssessment, isPartOfContinuousAssessment) || other.isPartOfContinuousAssessment == isPartOfContinuousAssessment));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,arabicTitle,maxScore,score,type,isPartOfContinuousAssessment);

@override
String toString() {
  return 'AssessmentItem(id: $id, title: $title, arabicTitle: $arabicTitle, maxScore: $maxScore, score: $score, type: $type, isPartOfContinuousAssessment: $isPartOfContinuousAssessment)';
}


}

/// @nodoc
abstract mixin class $AssessmentItemCopyWith<$Res>  {
  factory $AssessmentItemCopyWith(AssessmentItem value, $Res Function(AssessmentItem) _then) = _$AssessmentItemCopyWithImpl;
@useResult
$Res call({
 String id, String title, String arabicTitle, double maxScore, double score, AssessmentItemType type, bool isPartOfContinuousAssessment
});




}
/// @nodoc
class _$AssessmentItemCopyWithImpl<$Res>
    implements $AssessmentItemCopyWith<$Res> {
  _$AssessmentItemCopyWithImpl(this._self, this._then);

  final AssessmentItem _self;
  final $Res Function(AssessmentItem) _then;

/// Create a copy of AssessmentItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? arabicTitle = null,Object? maxScore = null,Object? score = null,Object? type = null,Object? isPartOfContinuousAssessment = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,arabicTitle: null == arabicTitle ? _self.arabicTitle : arabicTitle // ignore: cast_nullable_to_non_nullable
as String,maxScore: null == maxScore ? _self.maxScore : maxScore // ignore: cast_nullable_to_non_nullable
as double,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as AssessmentItemType,isPartOfContinuousAssessment: null == isPartOfContinuousAssessment ? _self.isPartOfContinuousAssessment : isPartOfContinuousAssessment // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AssessmentItem].
extension AssessmentItemPatterns on AssessmentItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AssessmentItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AssessmentItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AssessmentItem value)  $default,){
final _that = this;
switch (_that) {
case _AssessmentItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AssessmentItem value)?  $default,){
final _that = this;
switch (_that) {
case _AssessmentItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String arabicTitle,  double maxScore,  double score,  AssessmentItemType type,  bool isPartOfContinuousAssessment)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AssessmentItem() when $default != null:
return $default(_that.id,_that.title,_that.arabicTitle,_that.maxScore,_that.score,_that.type,_that.isPartOfContinuousAssessment);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String arabicTitle,  double maxScore,  double score,  AssessmentItemType type,  bool isPartOfContinuousAssessment)  $default,) {final _that = this;
switch (_that) {
case _AssessmentItem():
return $default(_that.id,_that.title,_that.arabicTitle,_that.maxScore,_that.score,_that.type,_that.isPartOfContinuousAssessment);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String arabicTitle,  double maxScore,  double score,  AssessmentItemType type,  bool isPartOfContinuousAssessment)?  $default,) {final _that = this;
switch (_that) {
case _AssessmentItem() when $default != null:
return $default(_that.id,_that.title,_that.arabicTitle,_that.maxScore,_that.score,_that.type,_that.isPartOfContinuousAssessment);case _:
  return null;

}
}

}

/// @nodoc


class _AssessmentItem implements AssessmentItem {
  const _AssessmentItem({required this.id, required this.title, required this.arabicTitle, required this.maxScore, required this.score, required this.type, required this.isPartOfContinuousAssessment});
  

@override final  String id;
@override final  String title;
@override final  String arabicTitle;
@override final  double maxScore;
@override final  double score;
@override final  AssessmentItemType type;
@override final  bool isPartOfContinuousAssessment;

/// Create a copy of AssessmentItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AssessmentItemCopyWith<_AssessmentItem> get copyWith => __$AssessmentItemCopyWithImpl<_AssessmentItem>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AssessmentItem&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.arabicTitle, arabicTitle) || other.arabicTitle == arabicTitle)&&(identical(other.maxScore, maxScore) || other.maxScore == maxScore)&&(identical(other.score, score) || other.score == score)&&(identical(other.type, type) || other.type == type)&&(identical(other.isPartOfContinuousAssessment, isPartOfContinuousAssessment) || other.isPartOfContinuousAssessment == isPartOfContinuousAssessment));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,arabicTitle,maxScore,score,type,isPartOfContinuousAssessment);

@override
String toString() {
  return 'AssessmentItem(id: $id, title: $title, arabicTitle: $arabicTitle, maxScore: $maxScore, score: $score, type: $type, isPartOfContinuousAssessment: $isPartOfContinuousAssessment)';
}


}

/// @nodoc
abstract mixin class _$AssessmentItemCopyWith<$Res> implements $AssessmentItemCopyWith<$Res> {
  factory _$AssessmentItemCopyWith(_AssessmentItem value, $Res Function(_AssessmentItem) _then) = __$AssessmentItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String arabicTitle, double maxScore, double score, AssessmentItemType type, bool isPartOfContinuousAssessment
});




}
/// @nodoc
class __$AssessmentItemCopyWithImpl<$Res>
    implements _$AssessmentItemCopyWith<$Res> {
  __$AssessmentItemCopyWithImpl(this._self, this._then);

  final _AssessmentItem _self;
  final $Res Function(_AssessmentItem) _then;

/// Create a copy of AssessmentItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? arabicTitle = null,Object? maxScore = null,Object? score = null,Object? type = null,Object? isPartOfContinuousAssessment = null,}) {
  return _then(_AssessmentItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,arabicTitle: null == arabicTitle ? _self.arabicTitle : arabicTitle // ignore: cast_nullable_to_non_nullable
as String,maxScore: null == maxScore ? _self.maxScore : maxScore // ignore: cast_nullable_to_non_nullable
as double,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as AssessmentItemType,isPartOfContinuousAssessment: null == isPartOfContinuousAssessment ? _self.isPartOfContinuousAssessment : isPartOfContinuousAssessment // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
