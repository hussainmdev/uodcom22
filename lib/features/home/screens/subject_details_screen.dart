import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:students_grades_platform/core/extensions/context_l10n.dart';
import 'package:students_grades_platform/features/home/widgets/assessment_items_tab.dart';
import 'package:students_grades_platform/features/home/widgets/continuous_assessment_tab.dart';
import 'package:students_grades_platform/features/home/widgets/midterm_tab.dart';
import 'package:students_grades_platform/features/home/providers/subject_record_by_id.dart';

class SubjectDetailsScreen extends ConsumerWidget {
  final String subjectId;

  const SubjectDetailsScreen({super.key, required this.subjectId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final subjectData = ref.watch(subjectRecordByIdProvider(subjectId));
    return subjectData.when(
      data: (record) {
        return DefaultTabController(
          length: 3,
          child: Scaffold(
            appBar: AppBar(
              title: Text(
                record.title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              centerTitle: true,
              bottom: TabBar(
                labelColor: Theme.of(context).colorScheme.primary,
                unselectedLabelColor: Theme.of(context).colorScheme.outline,
                indicatorColor: Theme.of(context).colorScheme.primary,
                indicatorWeight: 3,
                tabs: [
                  Tab(text: context.l10n.subjectDetailsTabMidterms),
                  Tab(text: context.l10n.subjectDetailsTabAssessment),
                  Tab(text: context.l10n.others),
                ],
              ),
            ),
            body: TabBarView(
              children: [
                MidtermTab(midterms: record.midterms),
                ContinuousAssessmentTab(
                  continuousAssessment: record.continuousAssessment,
                  assessmentItems: record.assessmentItems
                      ?.where((item) => item.isPartOfContinuousAssessment)
                      .toList(),
                ),
                AssessmentItemsTab(items: record.assessmentItems),
              ],
            ),
          ),
        );
      },
      error: (error, stackTrace) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              context.l10n.subjectsTitle,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            centerTitle: true,
          ),
          body: Center(
            child: Text(
              context.l10n.subjectDataLoadError,
              style: TextStyle(
                fontSize: 16,
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ),
        );
      },
      loading: () {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              context.l10n.subjectsTitle,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            centerTitle: true,
          ),
          body: const Center(child: CircularProgressIndicator()),
        );
      },
    );
  }
}
