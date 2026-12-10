// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supabase_auth_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(supabaseAuthService)
final supabaseAuthServiceProvider = SupabaseAuthServiceProvider._();

final class SupabaseAuthServiceProvider
    extends
        $FunctionalProvider<
          SupabaseAuthService,
          SupabaseAuthService,
          SupabaseAuthService
        >
    with $Provider<SupabaseAuthService> {
  SupabaseAuthServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'supabaseAuthServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$supabaseAuthServiceHash();

  @$internal
  @override
  $ProviderElement<SupabaseAuthService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SupabaseAuthService create(Ref ref) {
    return supabaseAuthService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SupabaseAuthService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SupabaseAuthService>(value),
    );
  }
}

String _$supabaseAuthServiceHash() =>
    r'08355d9bcbd0c054c2064a119217a88143b159f0';
