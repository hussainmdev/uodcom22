import 'package:flutter/material.dart';
import 'package:students_grades_platform/core/theme/app_spacing.dart';

class SelectionBottomSheet extends StatelessWidget {
  const SelectionBottomSheet({
    super.key,
    required this.options,
    required this.selectedIndex,
    required this.onOptionSelected,
    required this.title,
  });

  final List<String> options;
  final int selectedIndex;
  final void Function(int) onOptionSelected;
  final String title;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min, // Automatically snaps to content size
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.large),
            child: Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          ...options.map((option) {
            return ListTile(
              title: Text(option),
              onTap: () {
                onOptionSelected(options.indexOf(option));
                Navigator.of(context).pop(option); // Return the selected option
              },
              trailing: options.indexOf(option) == selectedIndex
                  ? Icon(Icons.check, color: Theme.of(context).colorScheme.secondary)
                  : null,
            );
          }),
        ],
      ),
    );
  }
}
