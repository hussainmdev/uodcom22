import 'package:flutter/material.dart';
import 'package:students_grades_platform/core/theme/app_spacing.dart';

class BaseScreen extends StatelessWidget {
  const BaseScreen({super.key, required this.child, this.appBar});

  final Widget child;
  final AppBar? appBar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar,
      body: Center(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints.loose(Size(500, 500)),
            child: Card(
              elevation: 10,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.xxxlarge),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
