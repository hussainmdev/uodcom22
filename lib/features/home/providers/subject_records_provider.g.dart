// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subject_records_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(subjectRecords)
final subjectRecordsProvider = SubjectRecordsProvider._();

final class SubjectRecordsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<SubjectRecord>>,
          List<SubjectRecord>,
          FutureOr<List<SubjectRecord>>
        >
    with
        $FutureModifier<List<SubjectRecord>>,
        $FutureProvider<List<SubjectRecord>> {
  SubjectRecordsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'subjectRecordsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$subjectRecordsHash();

  @$internal
  @override
  $FutureProviderElement<List<SubjectRecord>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<SubjectRecord>> create(Ref ref) {
    return subjectRecords(ref);
  }
}

String _$subjectRecordsHash() => r'47ae78e92758b95fcad781d69391d884abac6fcd';
