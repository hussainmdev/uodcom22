import 'package:flutter/material.dart';
import 'package:students_grades_platform/core/theme/app_spacing.dart';

class MidtermScoreCard extends StatelessWidget {
  final String label;
  final double score;
  final double maxScore;
  final Color barColor;
  final Color barSurfaceColor;

  const MidtermScoreCard({
    super.key,
    required this.label,
    required this.score,
    required this.maxScore,
    required this.barColor,
    required this.barSurfaceColor,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = maxScore > 0 ? score / maxScore : 0.0;
    return Container(
      padding: EdgeInsets.all(AppSpacing.medium),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceBright,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisSize: .min,
        children: [
          Text(label),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: .center,
            children: [
              const SizedBox(width: AppSpacing.small),
              RichText(
                textDirection: .ltr,
                text: TextSpan(
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                    fontSize: 16,
                  ),
                  children: [
                    TextSpan(
                      text: _formatScore(score),
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextSpan(text: ' / ${_formatScore(maxScore)}'),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    backgroundColor: barSurfaceColor,
                    color: barColor,
                    value: percentage,
                    minHeight: 8,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '${(percentage * 100).toInt()}%',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatScore(double score) {
    return score.truncateToDouble() == score
        ? score.toInt().toString()
        : score.toString();
  }
}
