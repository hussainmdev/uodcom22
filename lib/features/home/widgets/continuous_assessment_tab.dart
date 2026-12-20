import 'package:flutter/material.dart';
import 'package:students_grades_platform/core/extensions/context_l10n.dart';
import 'package:students_grades_platform/core/theme/app_spacing.dart';
import 'package:students_grades_platform/features/home/enum/assessment_item_type.dart';
import 'package:students_grades_platform/features/home/models/assessment_item.dart';
import 'package:students_grades_platform/features/home/widgets/assessment_tile.dart';
import 'package:students_grades_platform/features/home/widgets/assessment_total_card.dart';
import 'package:students_grades_platform/features/home/models/continuous_assessment.dart';

class ContinuousAssessmentTab extends StatelessWidget {
  const ContinuousAssessmentTab({
    super.key,
    required this.continuousAssessment,
    required this.assessmentItems,
  });

  final ContinuousAssessment? continuousAssessment;
  final List<AssessmentItem>? assessmentItems;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.surfaceContainer;
    if (continuousAssessment == null) {
      return Center(
        child: Text(
          context.l10n.continuousAssessmentMissing,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      );
    }
    final theoryScore = continuousAssessment!.theoryScore;
    final theoryMaxScore = continuousAssessment!.theoryMaxScore;
    final practicalScore = continuousAssessment!.practicalScore;
    final practicalMaxScore = continuousAssessment!.practicalMaxScore;
    final languageCode = Localizations.localeOf(context).languageCode;

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.medium),
        child: Material(
          clipBehavior: .hardEdge,
          borderRadius: BorderRadius.circular(12),
          color: color,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Theme.of(context).colorScheme.outlineVariant,
                width: 1,
              ),
            ),
            child: Column(
              children: [
                AssessmentTotalCard(
                  score: continuousAssessment!.score ?? 0,
                  maxScore: continuousAssessment!.maxScore ?? 0,
                ),

                if (theoryScore != null)
                  AssessmentTile(
                    icon: Icons.menu_book_outlined,
                    title: context.l10n.theoryScoreLabel,
                    score: theoryScore,
                    maxScore: theoryMaxScore,
                  ),
                if (practicalScore != null)
                  AssessmentTile(
                    icon: Icons.science_outlined,
                    title: context.l10n.practicalScoreLabel,
                    score: practicalScore,
                    maxScore: practicalMaxScore,
                  ),
                if (assessmentItems != null && assessmentItems!.isNotEmpty)
                  ...List.generate(assessmentItems!.length, (index) {
                    final item = assessmentItems![index];
                    final icon = AssessmentItemType.values
                        .firstWhere((type) => type == item.type)
                        .icon;
                    return AssessmentTile(
                      icon: icon,
                      title: languageCode == 'en' ? item.title : item.arabicTitle,
                      score: item.score,
                      maxScore: item.maxScore,
                    );
                  }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
