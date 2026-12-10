import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:students_grades_platform/core/config/result.dart';
import 'package:students_grades_platform/core/providers/is_online_provider.dart';
import 'package:students_grades_platform/features/home/models/subject_record.dart';
import 'package:students_grades_platform/features/home/services/subject_record_service.dart';

part 'subject_records_provider.g.dart';

@Riverpod(keepAlive: true)
Future<List<SubjectRecord>> subjectRecords(Ref ref) async {
  final isOnline = await ref.watch(isOnlineControllerProvider.future);
  final service = ref.watch(subjectRecordServiceProvider);
  if (!isOnline){
    final savedRecords = service.getSavedRecords();
    if (savedRecords != null){
      return savedRecords;
    }
  }
  final records = await service.fetchRecords();
  return switch (records) {
    Success(:final data) => data,
    Failure(:final error) => throw error,
  };
}