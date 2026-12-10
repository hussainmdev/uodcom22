import 'package:flutter/material.dart';
import 'package:students_grades_platform/core/extensions/context_l10n.dart';
import 'package:students_grades_platform/core/theme/app_spacing.dart';
import 'package:students_grades_platform/features/home/models/assessment_item.dart';
import 'package:students_grades_platform/features/home/widgets/assessment_items_container.dart';

class AssessmentItemsTab extends StatelessWidget {
  const AssessmentItemsTab({super.key, required this.items});

  final List<AssessmentItem>? items;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    if (items == null || items!.isEmpty) {
      return Center(
        child: Text(
          context.l10n.noItemsAvailable,
          style: TextStyle(color: colors.onSurfaceVariant),
        ),
      );
    }
    final itemsNotPartOFContinuousAssessment = items!.where(
      (item) => !item.isPartOfContinuousAssessment,
    ).toList();
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.medium),
        child: Column(
          spacing: AppSpacing.small,
          children: [
            if (itemsNotPartOFContinuousAssessment.isNotEmpty)
              AssessmentItemsContainer(colors: colors, items: itemsNotPartOFContinuousAssessment),
          ],
        ),
      ),
    );
  }
}




