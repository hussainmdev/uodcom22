// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'users_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(usersService)
final usersServiceProvider = UsersServiceProvider._();

final class UsersServiceProvider
    extends $FunctionalProvider<UsersService, UsersService, UsersService>
    with $Provider<UsersService> {
  UsersServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'usersServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$usersServiceHash();

  @$internal
  @override
  $ProviderElement<UsersService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  UsersService create(Ref ref) {
    return usersService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UsersService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UsersService>(value),
    );
  }
}

String _$usersServiceHash() => r'497444fc33e0ddccd851dec67ab5a992c27a341b';
