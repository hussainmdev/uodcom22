


import 'package:students_grades_platform/core/config/app_logger.dart';
import 'package:students_grades_platform/core/config/result.dart';
import 'package:students_grades_platform/features/admin/models/grade_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AdminService {
  final SupabaseClient _client;

  AdminService(this._client);

  Future<Result<List<GradeModel>, Object>> uploadMidterm(Map<String, dynamic> payload) async {
    try {
      final response = await _client.rpc('upload_midterm', params: payload);
      final List<GradeModel> grades = List.from(response.map((e) => GradeModel.fromJson(e)).toList());
      return Success(grades);
    } catch (e) {
      AppLogger.error('Error uploading midterm', error: e);
      return Failure(e);
    }
  }
}