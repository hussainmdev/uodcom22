// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'subject_record.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SubjectRecord {

 String get id; String get title; Term get term; ContinuousAssessment? get continuousAssessment; List<Midterm>? get midterms; List<AssessmentItem>? get assessmentItems;
/// Create a copy of SubjectRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubjectRecordCopyWith<SubjectRecord> get copyWith => _$SubjectRecordCopyWithImpl<SubjectRecord>(this as SubjectRecord, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubjectRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.term, term) || other.term == term)&&(identical(other.continuousAssessment, continuousAssessment) || other.continuousAssessment == continuousAssessment)&&const DeepCollectionEquality().equals(other.midterms, midterms)&&const DeepCollectionEquality().equals(other.assessmentItems, assessmentItems));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,term,continuousAssessment,const DeepCollectionEquality().hash(midterms),const DeepCollectionEquality().hash(assessmentItems));

@override
String toString() {
  return 'SubjectRecord(id: $id, title: $title, term: $term, continuousAssessment: $continuousAssessment, midterms: $midterms, assessmentItems: $assessmentItems)';
}


}

/// @nodoc
abstract mixin class $SubjectRecordCopyWith<$Res>  {
  factory $SubjectRecordCopyWith(SubjectRecord value, $Res Function(SubjectRecord) _then) = _$SubjectRecordCopyWithImpl;
@useResult
$Res call({
 String id, String title, Term term, ContinuousAssessment? continuousAssessment, List<Midterm>? midterms, List<AssessmentItem>? assessmentItems
});


$ContinuousAssessmentCopyWith<$Res>? get continuousAssessment;

}
/// @nodoc
class _$SubjectRecordCopyWithImpl<$Res>
    implements $SubjectRecordCopyWith<$Res> {
  _$SubjectRecordCopyWithImpl(this._self, this._then);

  final SubjectRecord _self;
  final $Res Function(SubjectRecord) _then;

/// Create a copy of SubjectRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? term = null,Object? continuousAssessment = freezed,Object? midterms = freezed,Object? assessmentItems = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,term: null == term ? _self.term : term // ignore: cast_nullable_to_non_nullable
as Term,continuousAssessment: freezed == continuousAssessment ? _self.continuousAssessment : continuousAssessment // ignore: cast_nullable_to_non_nullable
as ContinuousAssessment?,midterms: freezed == midterms ? _self.midterms : midterms // ignore: cast_nullable_to_non_nullable
as List<Midterm>?,assessmentItems: freezed == assessmentItems ? _self.assessmentItems : assessmentItems // ignore: cast_nullable_to_non_nullable
as List<AssessmentItem>?,
  ));
}
/// Create a copy of SubjectRecord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ContinuousAssessmentCopyWith<$Res>? get continuousAssessment {
    if (_self.continuousAssessment == null) {
    return null;
  }

  return $ContinuousAssessmentCopyWith<$Res>(_self.continuousAssessment!, (value) {
    return _then(_self.copyWith(continuousAssessment: value));
  });
}
}


/// Adds pattern-matching-related methods to [SubjectRecord].
extension SubjectRecordPatterns on SubjectRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubjectRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubjectRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubjectRecord value)  $default,){
final _that = this;
switch (_that) {
case _SubjectRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubjectRecord value)?  $default,){
final _that = this;
switch (_that) {
case _SubjectRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  Term term,  ContinuousAssessment? continuousAssessment,  List<Midterm>? midterms,  List<AssessmentItem>? assessmentItems)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubjectRecord() when $default != null:
return $default(_that.id,_that.title,_that.term,_that.continuousAssessment,_that.midterms,_that.assessmentItems);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  Term term,  ContinuousAssessment? continuousAssessment,  List<Midterm>? midterms,  List<AssessmentItem>? assessmentItems)  $default,) {final _that = this;
switch (_that) {
case _SubjectRecord():
return $default(_that.id,_that.title,_that.term,_that.continuousAssessment,_that.midterms,_that.assessmentItems);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  Term term,  ContinuousAssessment? continuousAssessment,  List<Midterm>? midterms,  List<AssessmentItem>? assessmentItems)?  $default,) {final _that = this;
switch (_that) {
case _SubjectRecord() when $default != null:
return $default(_that.id,_that.title,_that.term,_that.continuousAssessment,_that.midterms,_that.assessmentItems);case _:
  return null;

}
}

}

/// @nodoc


class _SubjectRecord implements SubjectRecord {
  const _SubjectRecord({required this.id, required this.title, required this.term, this.continuousAssessment, final  List<Midterm>? midterms, final  List<AssessmentItem>? assessmentItems}): _midterms = midterms,_assessmentItems = assessmentItems;
  

@override final  String id;
@override final  String title;
@override final  Term term;
@override final  ContinuousAssessment? continuousAssessment;
 final  List<Midterm>? _midterms;
@override List<Midterm>? get midterms {
  final value = _midterms;
  if (value == null) return null;
  if (_midterms is EqualUnmodifiableListView) return _midterms;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<AssessmentItem>? _assessmentItems;
@override List<AssessmentItem>? get assessmentItems {
  final value = _assessmentItems;
  if (value == null) return null;
  if (_assessmentItems is EqualUnmodifiableListView) return _assessmentItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of SubjectRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubjectRecordCopyWith<_SubjectRecord> get copyWith => __$SubjectRecordCopyWithImpl<_SubjectRecord>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubjectRecord&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.term, term) || other.term == term)&&(identical(other.continuousAssessment, continuousAssessment) || other.continuousAssessment == continuousAssessment)&&const DeepCollectionEquality().equals(other._midterms, _midterms)&&const DeepCollectionEquality().equals(other._assessmentItems, _assessmentItems));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,term,continuousAssessment,const DeepCollectionEquality().hash(_midterms),const DeepCollectionEquality().hash(_assessmentItems));

@override
String toString() {
  return 'SubjectRecord(id: $id, title: $title, term: $term, continuousAssessment: $continuousAssessment, midterms: $midterms, assessmentItems: $assessmentItems)';
}


}

/// @nodoc
abstract mixin class _$SubjectRecordCopyWith<$Res> implements $SubjectRecordCopyWith<$Res> {
  factory _$SubjectRecordCopyWith(_SubjectRecord value, $Res Function(_SubjectRecord) _then) = __$SubjectRecordCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, Term term, ContinuousAssessment? continuousAssessment, List<Midterm>? midterms, List<AssessmentItem>? assessmentItems
});


@override $ContinuousAssessmentCopyWith<$Res>? get continuousAssessment;

}
/// @nodoc
class __$SubjectRecordCopyWithImpl<$Res>
    implements _$SubjectRecordCopyWith<$Res> {
  __$SubjectRecordCopyWithImpl(this._self, this._then);

  final _SubjectRecord _self;
  final $Res Function(_SubjectRecord) _then;

/// Create a copy of SubjectRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? term = null,Object? continuousAssessment = freezed,Object? midterms = freezed,Object? assessmentItems = freezed,}) {
  return _then(_SubjectRecord(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,term: null == term ? _self.term : term // ignore: cast_nullable_to_non_nullable
as Term,continuousAssessment: freezed == continuousAssessment ? _self.continuousAssessment : continuousAssessment // ignore: cast_nullable_to_non_nullable
as ContinuousAssessment?,midterms: freezed == midterms ? _self._midterms : midterms // ignore: cast_nullable_to_non_nullable
as List<Midterm>?,assessmentItems: freezed == assessmentItems ? _self._assessmentItems : assessmentItems // ignore: cast_nullable_to_non_nullable
as List<AssessmentItem>?,
  ));
}

/// Create a copy of SubjectRecord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ContinuousAssessmentCopyWith<$Res>? get continuousAssessment {
    if (_self.continuousAssessment == null) {
    return null;
  }

  return $ContinuousAssessmentCopyWith<$Res>(_self.continuousAssessment!, (value) {
    return _then(_self.copyWith(continuousAssessment: value));
  });
}
}

// dart format on
