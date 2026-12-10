// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grades_visibility_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(GradesVisibility)
final gradesVisibilityProvider = GradesVisibilityProvider._();

final class GradesVisibilityProvider
    extends $AsyncNotifierProvider<GradesVisibility, bool> {
  GradesVisibilityProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gradesVisibilityProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gradesVisibilityHash();

  @$internal
  @override
  GradesVisibility create() => GradesVisibility();
}

String _$gradesVisibilityHash() => r'ce62192129c0f9d704a2b66dcbc7f4a6605ad781';

abstract class _$GradesVisibility extends $AsyncNotifier<bool> {
  FutureOr<bool> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<bool>, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<bool>, bool>,
              AsyncValue<bool>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
