import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:students_grades_platform/core/providers/auth_state_notifier.dart';

class RouterRefreshNotifier extends ChangeNotifier {
RouterRefreshNotifier(Ref ref) {
  ref.listen(authStateProvider, (previous, next) {
    notifyListeners();
  });
}
}
