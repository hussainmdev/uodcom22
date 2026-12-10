import 'package:flutter/material.dart';
import 'package:students_grades_platform/core/enum/term.dart';
import 'package:students_grades_platform/core/extensions/context_l10n.dart';
import 'package:students_grades_platform/core/providers/selected_term_controller.dart';
import 'package:students_grades_platform/features/settings/widgets/selection_bottom_sheet.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TermSelectionSheet extends ConsumerWidget {
  const TermSelectionSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final options = Term.values
        .map(
          (term) => term == Term.first
              ? context.l10n.firstOrdinal
              : context.l10n.secondOrdinal,
        )
        .toList();
    final selectedTerm = ref.watch(selectedTermControllerProvider);

    return SelectionBottomSheet(
      title: context.l10n.chooseCourse,
      options: options,
      selectedIndex: selectedTerm.index,
      onOptionSelected: (index) {
        final selectedTerm = Term.values[index];
        ref.read(selectedTermControllerProvider.notifier).updateTerm(selectedTerm);
      },
    );
  }
}
