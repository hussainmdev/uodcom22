// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'is_online_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(IsOnlineController)
final isOnlineControllerProvider = IsOnlineControllerProvider._();

final class IsOnlineControllerProvider
    extends $AsyncNotifierProvider<IsOnlineController, bool> {
  IsOnlineControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isOnlineControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isOnlineControllerHash();

  @$internal
  @override
  IsOnlineController create() => IsOnlineController();
}

String _$isOnlineControllerHash() =>
    r'a7f83ec47c8445801b20824b9a3ca09d015b7e41';

abstract class _$IsOnlineController extends $AsyncNotifier<bool> {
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
