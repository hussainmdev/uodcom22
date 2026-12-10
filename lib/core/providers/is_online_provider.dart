import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:students_grades_platform/core/providers/supabase_client_provider.dart';
import 'package:http/http.dart' as http;

part 'is_online_provider.g.dart';

@riverpod
class IsOnlineController extends _$IsOnlineController {
  final Connectivity _connectivity = Connectivity();

  @override
  FutureOr<bool> build() async {
    _connectivity.onConnectivityChanged.listen(_onConnectivityChanged);
    return await _check();
  }

  Future<void> _onConnectivityChanged(List<ConnectivityResult> results) async {
    final hasHardwareConnectivity = !results.contains(ConnectivityResult.none);
    if (!hasHardwareConnectivity) {
      state = AsyncData(false);
      return;
    }
    state = AsyncLoading();
    final isOnline = await _checkInternetConnection();
    state = AsyncData(isOnline);
  }
  Future<bool> _checkInternetConnection() async {
    try {
      final supabaseClient = ref.read(supabaseClientProvider);
      final supabaseUrl = supabaseClient.rest.url;
      final response = await http.head(Uri.parse(supabaseUrl)).timeout(const Duration(seconds: 3));
      return response.statusCode > 0 && response.statusCode < 500;
    } catch (_) {
      return false;
    }
  }
  Future<bool >_check() async{
    final connectivityResult = await _connectivity.checkConnectivity();
    if (connectivityResult.contains(ConnectivityResult.none)) {
      return false;
    }
    final isOnline = await _checkInternetConnection();
    return isOnline;
  }
  Future<bool> checkNow() async {
    state = AsyncLoading();
    final isOnline = await _check();
    state = AsyncData(isOnline);
    return isOnline;
  }

  void markAsOffline() {
    state = AsyncData(false);
  }
}
