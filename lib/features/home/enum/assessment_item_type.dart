import 'package:flutter/material.dart';

enum AssessmentItemType{
  activity(icon: Icons.people),
  assignment(icon: Icons.assignment),
  quiz(icon: Icons.quiz),
  seminar(icon: Icons.person);

  final IconData icon;

  const AssessmentItemType({required this.icon});
}