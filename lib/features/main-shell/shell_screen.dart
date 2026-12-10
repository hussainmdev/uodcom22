import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:students_grades_platform/core/enum/app_route.dart';
import 'package:students_grades_platform/core/enum/role.dart';
import 'package:students_grades_platform/core/extensions/context_l10n.dart';
import 'package:students_grades_platform/core/providers/role_provider.dart';


class MainShellScreen extends ConsumerWidget {
  final Widget child;
  final GoRouterState state;
  const MainShellScreen({super.key, required this.child, required this.state});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final isNotAdmin = ref.watch(roleProvider).value != Role.admin; // not admin if user is student or state is loadig or error;
    final currentLocation = state.matchedLocation;
    final currentIndex = switch (currentLocation) {
      _ when currentLocation.startsWith(AppRoute.settings.path) => 1,
      _ when currentLocation.startsWith(AppRoute.admin.path) => isNotAdmin ? 0 : 2,
      _ => 0,
    };
    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {

          switch (index) {
            case 0:
              context.go(AppRoute.subjects.path);
              break;
            case 1:
              context.go(AppRoute.settings.path);
              break;
            case 2:
              if (!isNotAdmin) {
                context.go(AppRoute.admin.path);
              }
              break;
          }
        },
        selectedItemColor: Theme.of(context).colorScheme.primary,
        backgroundColor: Theme.of(context).colorScheme.surfaceBright,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.chrome_reader_mode),
            label: context.l10n.subjectsTitle,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            activeIcon: Icon(Icons.settings),
            label: context.l10n.settingsTitle,
          ),
          if (!isNotAdmin)
            BottomNavigationBarItem(
              icon: Icon(Icons.admin_panel_settings_outlined),
              activeIcon: Icon(Icons.admin_panel_settings),
              label: context.l10n.adminTitle,
            ),
        ],
      ),
    );
  }
}
