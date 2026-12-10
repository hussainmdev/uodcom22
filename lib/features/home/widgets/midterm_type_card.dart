import 'package:flutter/material.dart';
import 'package:students_grades_platform/core/extensions/context_l10n.dart';
import 'package:students_grades_platform/core/theme/app_colors.dart';
import 'package:students_grades_platform/features/home/widgets/midterm_score_card.dart';
import 'package:students_grades_platform/core/theme/app_spacing.dart';

class MidtermTypeCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color iconColor;
  final Color? backgroundColor;
  final List<MidtermScoreCard> rows;
  final double? midtermsAvg;

  const MidtermTypeCard({
    super.key,
    required this.title,
    required this.icon,
    this.iconColor = AppColors.theory,
    this.backgroundColor,
    required this.rows,
    this.midtermsAvg,
  });

  @override
  Widget build(BuildContext context) {
    final resolvedIconColor = iconColor;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color:
            backgroundColor ?? Theme.of(context).colorScheme.surfaceContainer,
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.large),
        child: Column(
          spacing: AppSpacing.medium,
          mainAxisSize: MainAxisSize.min,

          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: resolvedIconColor, size: 24),
                const SizedBox(width: AppSpacing.small),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            ...rows,

            if (midtermsAvg != null)
              Text(
                context.l10n.midtermsAvg(midtermsAvg!.toStringAsFixed(2)),
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
