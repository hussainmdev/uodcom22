import 'package:flutter/material.dart';
import 'package:students_grades_platform/core/extensions/context_l10n.dart';
import 'package:students_grades_platform/core/theme/app_colors.dart';
import 'package:students_grades_platform/core/theme/app_spacing.dart';
import 'package:students_grades_platform/core/utilities/get_ordinal_name.dart';
import 'package:students_grades_platform/features/home/models/midterm.dart';
import 'package:students_grades_platform/features/home/widgets/midterm_score_card.dart';
import 'package:students_grades_platform/features/home/widgets/midterm_type_card.dart';
import 'package:students_grades_platform/features/home/enum/midterm_type.dart';

class MidtermTab extends StatelessWidget {
  const MidtermTab({super.key, required this.midterms});

  final List<Midterm>? midterms;

  @override
  Widget build(BuildContext context) {
    final practical = midterms
        ?.where((midterm) => midterm.type == MidtermType.practical)
        .toList();
    final theory = midterms
        ?.where((midterm) => midterm.type == MidtermType.theory)
        .toList();
    if ((practical == null || practical.isEmpty) &&
        (theory == null || theory.isEmpty)) {
      return Center(
        child: Text(
          context.l10n.noMidterms,
          style: TextStyle(fontSize: 16),
        ),
      );
    }
    final colors = Theme.of(context).colorScheme;
    return SingleChildScrollView(
      padding: EdgeInsets.all(AppSpacing.medium),
      child: Column(
        spacing: AppSpacing.medium,
        children: [
          if (theory != null && theory.isNotEmpty)
            MidtermTypeCard(
              title: context.l10n.theoryLabel,
              icon: Icons.menu_book_outlined,
              iconColor: colors.onPrimaryContainer,
              backgroundColor: colors.primaryContainer,
              rows: theory
                  .map(
                    (midterm) => MidtermScoreCard(
                  label: context.l10n.midtermOrdinal(GetOrdinalName.getOrdinalName(theory.indexOf(midterm) + 1, context.l10n)),
                  score: midterm.score,
                  maxScore: midterm.maxScore,
                  barColor: AppColors.theory,
                  barSurfaceColor: colors.surfaceContainer,
                ),
              )
                  .toList(),
              midtermsAvg: theory.length > 1 ? theory.map((e) => (e.score / e.maxScore) * 100).reduce((a, b) => a + b) / theory.length : null,
            ),
          if (practical != null && practical.isNotEmpty)
            MidtermTypeCard(
              title: context.l10n.practicalLabel,
              icon: Icons.science_outlined,
              iconColor: colors.onSecondaryContainer,
              backgroundColor: colors.secondaryContainer,
              rows: practical
                  .map(
                    (midterm) => MidtermScoreCard(
                  label: context.l10n.midtermOrdinal(GetOrdinalName.getOrdinalName(practical.indexOf(midterm) + 1, context.l10n)),
                  score: midterm.score,
                  maxScore: midterm.maxScore,
                  barColor: AppColors.practical,
                  barSurfaceColor: Theme.of(context).colorScheme.surfaceContainer,
                ),
              )
                  .toList(),
              midtermsAvg: practical.length > 1 ? practical.map((e) => (e.score / e.maxScore) * 100).reduce((a, b) => a + b) / practical.length : null,
            ),
        ],
      ),
    );
  }
}