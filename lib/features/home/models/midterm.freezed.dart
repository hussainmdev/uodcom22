// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'midterm.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Midterm {

 String get id; double get score; double? get scoreOF100; double get maxScore; MidtermType get type; double? get avgScore;
/// Create a copy of Midterm
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MidtermCopyWith<Midterm> get copyWith => _$MidtermCopyWithImpl<Midterm>(this as Midterm, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Midterm&&(identical(other.id, id) || other.id == id)&&(identical(other.score, score) || other.score == score)&&(identical(other.scoreOF100, scoreOF100) || other.scoreOF100 == scoreOF100)&&(identical(other.maxScore, maxScore) || other.maxScore == maxScore)&&(identical(other.type, type) || other.type == type)&&(identical(other.avgScore, avgScore) || other.avgScore == avgScore));
}


@override
int get hashCode => Object.hash(runtimeType,id,score,scoreOF100,maxScore,type,avgScore);

@override
String toString() {
  return 'Midterm(id: $id, score: $score, scoreOF100: $scoreOF100, maxScore: $maxScore, type: $type, avgScore: $avgScore)';
}


}

/// @nodoc
abstract mixin class $MidtermCopyWith<$Res>  {
  factory $MidtermCopyWith(Midterm value, $Res Function(Midterm) _then) = _$MidtermCopyWithImpl;
@useResult
$Res call({
 String id, double score, double? scoreOF100, double maxScore, MidtermType type, double? avgScore
});




}
/// @nodoc
class _$MidtermCopyWithImpl<$Res>
    implements $MidtermCopyWith<$Res> {
  _$MidtermCopyWithImpl(this._self, this._then);

  final Midterm _self;
  final $Res Function(Midterm) _then;

/// Create a copy of Midterm
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? score = null,Object? scoreOF100 = freezed,Object? maxScore = null,Object? type = null,Object? avgScore = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,scoreOF100: freezed == scoreOF100 ? _self.scoreOF100 : scoreOF100 // ignore: cast_nullable_to_non_nullable
as double?,maxScore: null == maxScore ? _self.maxScore : maxScore // ignore: cast_nullable_to_non_nullable
as double,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MidtermType,avgScore: freezed == avgScore ? _self.avgScore : avgScore // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [Midterm].
extension MidtermPatterns on Midterm {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Midterm value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Midterm() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Midterm value)  $default,){
final _that = this;
switch (_that) {
case _Midterm():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Midterm value)?  $default,){
final _that = this;
switch (_that) {
case _Midterm() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  double score,  double? scoreOF100,  double maxScore,  MidtermType type,  double? avgScore)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Midterm() when $default != null:
return $default(_that.id,_that.score,_that.scoreOF100,_that.maxScore,_that.type,_that.avgScore);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  double score,  double? scoreOF100,  double maxScore,  MidtermType type,  double? avgScore)  $default,) {final _that = this;
switch (_that) {
case _Midterm():
return $default(_that.id,_that.score,_that.scoreOF100,_that.maxScore,_that.type,_that.avgScore);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  double score,  double? scoreOF100,  double maxScore,  MidtermType type,  double? avgScore)?  $default,) {final _that = this;
switch (_that) {
case _Midterm() when $default != null:
return $default(_that.id,_that.score,_that.scoreOF100,_that.maxScore,_that.type,_that.avgScore);case _:
  return null;

}
}

}

/// @nodoc


class _Midterm implements Midterm {
  const _Midterm({required this.id, required this.score, this.scoreOF100, required this.maxScore, required this.type, this.avgScore});
  

@override final  String id;
@override final  double score;
@override final  double? scoreOF100;
@override final  double maxScore;
@override final  MidtermType type;
@override final  double? avgScore;

/// Create a copy of Midterm
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MidtermCopyWith<_Midterm> get copyWith => __$MidtermCopyWithImpl<_Midterm>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Midterm&&(identical(other.id, id) || other.id == id)&&(identical(other.score, score) || other.score == score)&&(identical(other.scoreOF100, scoreOF100) || other.scoreOF100 == scoreOF100)&&(identical(other.maxScore, maxScore) || other.maxScore == maxScore)&&(identical(other.type, type) || other.type == type)&&(identical(other.avgScore, avgScore) || other.avgScore == avgScore));
}


@override
int get hashCode => Object.hash(runtimeType,id,score,scoreOF100,maxScore,type,avgScore);

@override
String toString() {
  return 'Midterm(id: $id, score: $score, scoreOF100: $scoreOF100, maxScore: $maxScore, type: $type, avgScore: $avgScore)';
}


}

/// @nodoc
abstract mixin class _$MidtermCopyWith<$Res> implements $MidtermCopyWith<$Res> {
  factory _$MidtermCopyWith(_Midterm value, $Res Function(_Midterm) _then) = __$MidtermCopyWithImpl;
@override @useResult
$Res call({
 String id, double score, double? scoreOF100, double maxScore, MidtermType type, double? avgScore
});




}
/// @nodoc
class __$MidtermCopyWithImpl<$Res>
    implements _$MidtermCopyWith<$Res> {
  __$MidtermCopyWithImpl(this._self, this._then);

  final _Midterm _self;
  final $Res Function(_Midterm) _then;

/// Create a copy of Midterm
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? score = null,Object? scoreOF100 = freezed,Object? maxScore = null,Object? type = null,Object? avgScore = freezed,}) {
  return _then(_Midterm(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double,scoreOF100: freezed == scoreOF100 ? _self.scoreOF100 : scoreOF100 // ignore: cast_nullable_to_non_nullable
as double?,maxScore: null == maxScore ? _self.maxScore : maxScore // ignore: cast_nullable_to_non_nullable
as double,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MidtermType,avgScore: freezed == avgScore ? _self.avgScore : avgScore // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
