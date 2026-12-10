import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:students_grades_platform/features/home/models/subject_record.dart';
import 'package:students_grades_platform/features/home/providers/subject_records_provider.dart';

part 'subject_record_by_id.g.dart';

@riverpod
Future<SubjectRecord> subjectRecordById(Ref ref, String id) async {
  final records = await ref.watch(subjectRecordsProvider.future);
  return records.firstWhere((record) => record.id == id);
}