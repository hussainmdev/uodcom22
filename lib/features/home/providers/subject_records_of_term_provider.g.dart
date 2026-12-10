// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subject_records_of_term_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(subjectRecordsOfTerm)
final subjectRecordsOfTermProvider = SubjectRecordsOfTermFamily._();

final class SubjectRecordsOfTermProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<SubjectRecord>>,
          List<SubjectRecord>,
          FutureOr<List<SubjectRecord>>
        >
    with
        $FutureModifier<List<SubjectRecord>>,
        $FutureProvider<List<SubjectRecord>> {
  SubjectRecordsOfTermProvider._({
    required SubjectRecordsOfTermFamily super.from,
    required Term super.argument,
  }) : super(
         retry: null,
         name: r'subjectRecordsOfTermProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$subjectRecordsOfTermHash();

  @override
  String toString() {
    return r'subjectRecordsOfTermProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<SubjectRecord>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<SubjectRecord>> create(Ref ref) {
    final argument = this.argument as Term;
    return subjectRecordsOfTerm(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SubjectRecordsOfTermProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$subjectRecordsOfTermHash() =>
    r'bc5c77b2d890b55ea3597a2bcaffad06942fc0b5';

final class SubjectRecordsOfTermFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<SubjectRecord>>, Term> {
  SubjectRecordsOfTermFamily._()
    : super(
        retry: null,
        name: r'subjectRecordsOfTermProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  SubjectRecordsOfTermProvider call(Term term) =>
      SubjectRecordsOfTermProvider._(argument: term, from: this);

  @override
  String toString() => r'subjectRecordsOfTermProvider';
}
