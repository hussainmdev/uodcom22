import 'package:flutter/material.dart';
import 'package:students_grades_platform/features/home/models/assessment_item.dart';
import 'package:students_grades_platform/features/home/widgets/assessment_tile.dart';

class AssessmentItemsContainer extends StatelessWidget {
  const AssessmentItemsContainer({
    super.key,
    required this.colors,
    required this.items,
  });

  final ColorScheme colors;
  final List<AssessmentItem>? items;

  @override
  Widget build(BuildContext context) {
    final languageCode = Localizations.localeOf(context).languageCode;

    return Container(
      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: colors.outlineVariant, width: 1.0),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(items!.length, (index) {
          final item = items![index];
          return AssessmentTile(
            icon: item.type.icon,
            title: languageCode == 'en' ? item.title : item.arabicTitle,
            score: item.score,
            maxScore: item.maxScore,
            isLast: index == items!.length - 1,
          );
        }),
      ),
    );
  }
}