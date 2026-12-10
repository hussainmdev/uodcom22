import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:students_grades_platform/core/enum/auth_status.dart';
import 'package:students_grades_platform/core/enum/term.dart';
import 'package:students_grades_platform/core/extensions/context_l10n.dart';
import 'package:students_grades_platform/core/providers/auth_state_notifier.dart';
import 'package:students_grades_platform/core/providers/is_online_provider.dart';
import 'package:students_grades_platform/core/providers/selected_term_controller.dart';
import 'package:students_grades_platform/core/theme/app_spacing.dart';
import 'package:students_grades_platform/features/home/widgets/subject_tile.dart';
import 'package:students_grades_platform/features/home/providers/subject_records_of_term_provider.dart';
import 'package:students_grades_platform/features/home/providers/subject_records_provider.dart';

class SubjectsScreen extends ConsumerWidget {
  const SubjectsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    void refreshSubjectRecords() async {
      final messenger = ScaffoldMessenger.of(context);
      final networkTimeoutMessage = context.l10n.connectionTimedOut;
      messenger.clearSnackBars();
      final isOnline = await ref
          .read(isOnlineControllerProvider.notifier)
          .checkNow();
      if (isOnline) {
        if (!context.mounted) {
          return;
        }
        ref.invalidate(subjectRecordsProvider);
        await ref.read(subjectRecordsProvider.future);
      } else {
        messenger.showSnackBar(
          SnackBar(content: Text(networkTimeoutMessage)),
        );
      }
    }

    final user = ref
        .watch(authStateProvider)
        .when(
          data: (authState) => switch (authState.status) {
            AuthStatus.authenticated ||
            AuthStatus.authenticatedOffline => authState.user,
            _ => null,
          },
          error: (error, stackTrace) => null,
          loading: () => null,
        );
    if (user == null) {
      return const SizedBox.shrink();
    }

    final term = ref.watch(selectedTermControllerProvider);
    final result = ref.watch(subjectRecordsOfTermProvider(term));
    final termName = term == Term.first
        ? context.l10n.firstOrdinal
        : context.l10n.secondOrdinal;
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async {
          refreshSubjectRecords();
        },
        child: result.when(
          skipLoadingOnReload: true,
          data: (records) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.large),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GreetingHeader(userName: user.name),
                    const SizedBox(height: AppSpacing.large),
                    Text(
                      context.l10n.courseLabel(termName),
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: AppSpacing.small),
                    Expanded(
                      child: ListView.separated(
                        itemCount: records.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: AppSpacing.medium),
                        itemBuilder: (context, index) {
                          final subject = records[index];
                          return SubjectTile(
                            title: subject.title,
                            subjectId: subject.id,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
          error: (error, stackTrace) {
            return Center(child: Text(context.l10n.subjectDataLoadError));
          },
          loading: () {
            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}

class GreetingHeader extends StatelessWidget {
  final String userName;

  const GreetingHeader({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              context.l10n.greeting,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              userName,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(width: AppSpacing.small),
            const Text('👋', style: TextStyle(fontSize: 22)),
          ],
        ),
      ],
    );
  }
}

