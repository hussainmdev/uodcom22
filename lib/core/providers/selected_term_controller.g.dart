// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'selected_term_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(initialTerm)
final initialTermProvider = InitialTermProvider._();

final class InitialTermProvider extends $FunctionalProvider<Term, Term, Term>
    with $Provider<Term> {
  InitialTermProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'initialTermProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$initialTermHash();

  @$internal
  @override
  $ProviderElement<Term> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Term create(Ref ref) {
    return initialTerm(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Term value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Term>(value),
    );
  }
}

String _$initialTermHash() => r'd34a9e95bd6086c68d61d081fa08cff136b131e0';

@ProviderFor(SelectedTermController)
final selectedTermControllerProvider = SelectedTermControllerProvider._();

final class SelectedTermControllerProvider
    extends $NotifierProvider<SelectedTermController, Term> {
  SelectedTermControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedTermControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedTermControllerHash();

  @$internal
  @override
  SelectedTermController create() => SelectedTermController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Term value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Term>(value),
    );
  }
}

String _$selectedTermControllerHash() =>
    r'70e00c3c16991eea6601de59fceea2e8f0f06008';

abstract class _$SelectedTermController extends $Notifier<Term> {
  Term build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<Term, Term>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Term, Term>,
              Term,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
