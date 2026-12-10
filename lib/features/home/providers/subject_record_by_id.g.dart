// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subject_record_by_id.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(subjectRecordById)
final subjectRecordByIdProvider = SubjectRecordByIdFamily._();

final class SubjectRecordByIdProvider
    extends
        $FunctionalProvider<
          AsyncValue<SubjectRecord>,
          SubjectRecord,
          FutureOr<SubjectRecord>
        >
    with $FutureModifier<SubjectRecord>, $FutureProvider<SubjectRecord> {
  SubjectRecordByIdProvider._({
    required SubjectRecordByIdFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'subjectRecordByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$subjectRecordByIdHash();

  @override
  String toString() {
    return r'subjectRecordByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<SubjectRecord> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SubjectRecord> create(Ref ref) {
    final argument = this.argument as String;
    return subjectRecordById(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SubjectRecordByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$subjectRecordByIdHash() => r'caaac9d608d7538b82049bd227d67042a221f871';

final class SubjectRecordByIdFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<SubjectRecord>, String> {
  SubjectRecordByIdFamily._()
    : super(
        retry: null,
        name: r'subjectRecordByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SubjectRecordByIdProvider call(String id) =>
      SubjectRecordByIdProvider._(argument: id, from: this);

  @override
  String toString() => r'subjectRecordByIdProvider';
}
