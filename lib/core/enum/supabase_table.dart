enum SupabaseTable {
  users('users'),
  subjects('subjects'),
  midterm('midterm'),
  studentMidtermScores('student_midterm_scores'),
  continuousAssessment('continuous_assessment'),
  studentAssessmentScores('student_assessment_scores');

  final String name;

  const SupabaseTable(this.name);
}
