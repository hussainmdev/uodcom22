// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'role_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(role)
final roleProvider = RoleProvider._();

final class RoleProvider
    extends $FunctionalProvider<AsyncValue<Role>, Role, FutureOr<Role>>
    with $FutureModifier<Role>, $FutureProvider<Role> {
  RoleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'roleProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$roleHash();

  @$internal
  @override
  $FutureProviderElement<Role> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Role> create(Ref ref) {
    return role(ref);
  }
}

String _$roleHash() => r'a2b02be3b988fc6c5d71b6b4e2cc3fea90e651f4';
