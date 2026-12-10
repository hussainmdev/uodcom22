import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:students_grades_platform/core/enum/app_route.dart';
import 'package:students_grades_platform/core/theme/app_spacing.dart';

class SubjectTile extends StatelessWidget {
  final String title;
  final String subjectId;

  const SubjectTile({super.key, required this.title, required this.subjectId});

  @override
  Widget build(BuildContext context) {
    return Material(
      clipBehavior: Clip.hardEdge,
      borderRadius: BorderRadius.circular(16),
      child: ListTile(
        tileColor: Theme.of(context).colorScheme.surfaceContainer,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.medium,
          vertical: AppSpacing.small,
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        trailing: Icon(
          Icons.chevron_left,
          color: Theme.of(context).colorScheme.outline,
        ),
        onTap: () {
          context.pushNamed(
            AppRoute.subjectDetails.name,
            pathParameters: {'subjectId': subjectId},
          );
        },
      ),
    );
  }
}
