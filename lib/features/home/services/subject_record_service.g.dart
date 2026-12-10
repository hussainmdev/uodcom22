// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subject_record_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(subjectRecordService)
final subjectRecordServiceProvider = SubjectRecordServiceProvider._();

final class SubjectRecordServiceProvider
    extends
        $FunctionalProvider<
          SubjectRecordService,
          SubjectRecordService,
          SubjectRecordService
        >
    with $Provider<SubjectRecordService> {
  SubjectRecordServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'subjectRecordServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$subjectRecordServiceHash();

  @$internal
  @override
  $ProviderElement<SubjectRecordService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SubjectRecordService create(Ref ref) {
    return subjectRecordService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SubjectRecordService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SubjectRecordService>(value),
    );
  }
}

String _$subjectRecordServiceHash() =>
    r'b616372a56d109ff310103162cd80f7322d1112f';
