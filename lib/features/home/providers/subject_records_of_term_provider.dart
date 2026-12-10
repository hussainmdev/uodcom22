import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:students_grades_platform/core/enum/term.dart';
import 'package:students_grades_platform/features/home/models/subject_record.dart';
import 'package:students_grades_platform/features/home/providers/subject_records_provider.dart';

part 'subject_records_of_term_provider.g.dart';

@Riverpod(keepAlive: true)
Future<List<SubjectRecord>> subjectRecordsOfTerm(Ref ref, Term term) async {
  final records = await ref.watch(subjectRecordsProvider.future);
  return records.where((record) => record.term == term).toList();
}