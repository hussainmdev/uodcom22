import 'package:flutter/material.dart';

class AssessmentTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final double score;
  final double? maxScore;
  final bool isLast;

  const AssessmentTile({
    super.key,
    required this.icon,
    required this.title,
    required this.score,
    this.maxScore,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(
          bottom: BorderSide(color: colors.outlineVariant, width: 1.0),
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16.0,
          vertical: 2.0,
        ),
        leading: Icon(icon, color: colors.secondary, size: 24.0),
        title: Text(
          title,
          style: const TextStyle(fontSize: 14.0, fontWeight: FontWeight.w600),
        ),
        trailing: Text.rich(
          textDirection: .ltr,
          TextSpan(
            children: [
              TextSpan(
                text: '$score ',
                style: const TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextSpan(
                text: '/${maxScore ?? '-'}',
                style: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w400),
              ),
            ],
          ),
        ),
      ),
    );
  }
}