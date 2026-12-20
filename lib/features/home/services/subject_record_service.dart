import 'dart:convert';

import 'package:hive_ce_flutter/adapters.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:students_grades_platform/core/config/app_logger.dart';
import 'package:students_grades_platform/core/config/result.dart';
import 'package:students_grades_platform/core/enum/term.dart';
import 'package:students_grades_platform/core/providers/records_box_provider.dart';
import 'package:students_grades_platform/core/providers/supabase_client_provider.dart';
import 'package:students_grades_platform/features/home/enum/assessment_item_type.dart';
import 'package:students_grades_platform/features/home/enum/midterm_type.dart';
import 'package:students_grades_platform/features/home/models/assessment_item.dart';
import 'package:students_grades_platform/features/home/models/continuous_assessment.dart';
import 'package:students_grades_platform/features/home/models/midterm.dart';
import 'package:students_grades_platform/features/home/models/subject_record.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'subject_record_service.g.dart';

@riverpod
SubjectRecordService subjectRecordService(Ref ref) {
  final supabaseClient = ref.watch(supabaseClientProvider);
  final hiveBox = ref.read(recordsBoxProvider);
  return SubjectRecordService(supabaseClient, hiveBox);
}

class SubjectRecordService {
  final SupabaseClient _supabaseClient;
  final Box _hiveBox;

  const SubjectRecordService(this._supabaseClient, this._hiveBox);

  List<SubjectRecord> _mapToRecords(List<Map<String, dynamic>> json) {
    return json.map((json) {
      final continuousAssessment =
          json['continuous_assessment'] as Map<String, dynamic>?;
      final studentAssessmentScores =
          (continuousAssessment?['student_assessment_scores'] as List?) ??
          const [];
      final studentAssessment = studentAssessmentScores.isNotEmpty
          ? studentAssessmentScores.first as Map<String, dynamic>?
          : null;
      final mappedMidterms = json['midterm'] != null
          ? (json['midterm'] as List)
                .whereType<Map<String, dynamic>>()
                .map((midterm) {
                  final studentMidtermScores =
                      (midterm['student_midterm_scores'] as List?) ?? const [];
                  final studentMidtermScore = studentMidtermScores.isNotEmpty
                      ? studentMidtermScores.first as Map<String, dynamic>?
                      : null;

                  if (studentMidtermScore == null ||
                      studentMidtermScore['score'] == null) {
                    return null;
                  }

                  return Midterm(
                    id: midterm['id'],
                    score: (studentMidtermScore['score'] as num).toDouble(),
                    maxScore: (midterm['max_score'] as num?)?.toDouble() ?? 0.0,
                    type: MidtermType.values.firstWhere(
                      (t) => t.name == midterm['type'],
                    ),
                  );
                })
                .whereType<Midterm>()
                .toList()
          : <Midterm>[];

      final mappedAssessmentItems = json['assessment_items'] != null
          ? (json['assessment_items'] as List)
                .whereType<Map<String, dynamic>>()
                .map((item) {
                  final studentAssessmentItems =
                      (item['student_assessment_item'] as List?) ?? const [];
                  final studentAssessmentItem =
                      studentAssessmentItems.isNotEmpty
                      ? studentAssessmentItems.first as Map<String, dynamic>?
                      : null;

                  if (studentAssessmentItem == null ||
                      studentAssessmentItem['score'] == null) {
                    return null;
                  }

                  return AssessmentItem(
                    id: item['id'],
                    title: item['title'],
                    arabicTitle: item['arabic_title'],
                    maxScore: (item['max_score'] as num?)?.toDouble() ?? 0.0,
                    score: (studentAssessmentItem['score'] as num).toDouble(),
                    type: AssessmentItemType.values.firstWhere(
                      (t) => t.name == item['type'],
                    ),
                    isPartOfContinuousAssessment:
                        item['is_part_of_continuous_assessment'] as bool? ??
                        false,
                  );
                })
                .whereType<AssessmentItem>()
                .toList()
          : <AssessmentItem>[];

      final mappedContinuousAssessment = continuousAssessment == null
          ? null
          : () {
              final scoreEntry = studentAssessment;
              if (scoreEntry == null ||
                  (scoreEntry['score'] == null &&
                      scoreEntry['theory_score'] == null &&
                      scoreEntry['practical_score'] == null)) {
                return null;
              }

              return ContinuousAssessment(
                id: continuousAssessment['id'],
                maxScore: (continuousAssessment['max_score'] as num?)?.toDouble(),
                score: (scoreEntry['score'] as num?)?.toDouble(),
                theoryScore: (scoreEntry['theory_score'] as num?)?.toDouble(),
                practicalScore: (scoreEntry['practical_score'] as num?)
                    ?.toDouble(),
                theoryMaxScore:
                    (continuousAssessment['theory_max_score'] as num?)
                        ?.toDouble(),
                practicalMaxScore:
                    (continuousAssessment['practical_max_score'] as num?)
                        ?.toDouble(),
              );
            }();

      return SubjectRecord(
        id: json['id'],
        title: json['title'],
        term: Term.values.firstWhere((term) => term.name == json['term']),
        continuousAssessment: mappedContinuousAssessment,
        midterms: mappedMidterms.isEmpty ? [] : mappedMidterms,
        assessmentItems: mappedAssessmentItems.isEmpty
            ? []
            : mappedAssessmentItems,
      );
    }).toList();
  }

  List<SubjectRecord>? getSavedRecords() {
    final rawData = _hiveBox.get('user_records');
    if (rawData == null) {
      return null;
    }
    final List decoded = jsonDecode(rawData as String);
    final data = decoded.cast<Map<String, dynamic>>();
    return _mapToRecords(data);
  }

  Future<Result<List<SubjectRecord>, Object>> fetchRecords() async {
    final studentId = _supabaseClient.auth.currentUser?.id;
    if (studentId == null) {
      return Failure('User not authenticated');
    }
    try {
      final response = await _supabaseClient.from('subjects').select('''
      id,
      title,
      term,
      
      midterm (
        id,
        type,
        max_score,
        average_score,
        student_midterm_scores (
          id,
          score,
          score_of_100,
          student_id
        )
      ),
      
      continuous_assessment (
        id,
        theory_max_score,
        practical_max_score,
        activity_max_score,
        max_score,
        student_assessment_scores (
          id,
          score,
          theory_score,
          practical_score,
          activity_score,
          student_id
        )
      ),
 
      assessment_items (
        id,
        title,
        arabic_title,
        description,
        type,
        max_score,
        is_part_of_continuous_assessment,
        student_assessment_item (
          id,
          score,
          student_id
        )
      )
    ''');
      _hiveBox.put('user_records', jsonEncode(response));
      final subjects = _mapToRecords(response);
      return Success(subjects);
    } catch (e, stackTrace) {
      AppLogger.error(
        'Error fetching subjects',
        error: e,
        stackTrace: stackTrace,
      );
      return Failure(e.toString());
    }
  }
}
