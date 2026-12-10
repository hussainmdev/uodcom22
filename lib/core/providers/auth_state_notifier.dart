import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:students_grades_platform/core/models/app_auth_state.dart';
import 'package:students_grades_platform/core/models/app_user.dart';
import 'package:students_grades_platform/core/providers/is_online_provider.dart';
import 'package:students_grades_platform/core/providers/supabase_client_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'auth_state_notifier.g.dart';

@Riverpod(keepAlive: true)
class AuthStateNotifier extends _$AuthStateNotifier {
  StreamSubscription<AuthState>? _authSubscription;

  @override
  Future<AppAuthState> build() async {
    ref.onDispose(() {
      _authSubscription?.cancel();
    });

    ref.listen(isOnlineControllerProvider, (prev, next) {
      final isOnline = next.value ?? false;
      _handleNetworkToggle(isOnline);
    });

    final isOnline = await ref.read(isOnlineControllerProvider.future);
    final supabaseClient = ref.watch(supabaseClientProvider);

    _authSubscription ??= _setupAuthListener(supabaseClient);

    final currentSession = supabaseClient.auth.currentSession;
    if (currentSession == null) {
      return AppAuthState.unauthenticated();
    }
    final name = currentSession.user.userMetadata?['display_name'] as String?;
    if (name == null) {
      return AppAuthState.unauthenticated();
    }
    final appUser = AppUser(id: currentSession.user.id, name: name);
    if (!isOnline) {
      return AppAuthState.authenticatedOffline(appUser);
    }
    return AppAuthState.authenticated(appUser);
  }

  StreamSubscription<AuthState> _setupAuthListener(
    SupabaseClient supabaseClient,
  ) {
    return supabaseClient.auth.onAuthStateChange.listen((data) {
      final event = data.event;
      final session = data.session;

      // Handle all authenticated events (signin, refresh, initial, user update)
      if (session != null &&
          (event == AuthChangeEvent.signedIn ||
              event == AuthChangeEvent.tokenRefreshed ||
              event == AuthChangeEvent.userUpdated ||
              event == AuthChangeEvent.initialSession)) {
        final name = session.user.userMetadata?['display_name'] as String?;
        if (name != null) {
          final isOnline = ref.read(isOnlineControllerProvider).value ?? false;
          final user = AppUser(id: session.user.id, name: name);

          state = AsyncData(
            isOnline
                ? AppAuthState.authenticated(user)
                : AppAuthState.authenticatedOffline(user),
          );
        } else {
          state = AsyncData(AppAuthState.unauthenticated());
        }
      } else if (event == AuthChangeEvent.signedOut) {
        state = AsyncData(AppAuthState.unauthenticated());
      }
    });
  }

  void updateAuthState(AppAuthState authState) {
    state = AsyncData(authState);
  }

  void _handleNetworkToggle(bool isOnline) {
    final currentAuthState = state.value;
    if (currentAuthState == null) return;
    final user = currentAuthState.user;
    if (user != null) {
      state = AsyncData(
        isOnline
            ? AppAuthState.authenticated(user)
            : AppAuthState.authenticatedOffline(user),
      );
    }
  }
}
