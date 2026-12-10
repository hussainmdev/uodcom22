enum AppRoute {
  login(path: '/login', name: 'Login'),
  midterm(path: '/', name: 'Midterm'),
  continuousAssessment(
    path: '/continuous-assessment',
    name: 'Continuous Assessment',
  ),
  admin(path: '/admin', name: 'Admin'),
  splash(path: '/splash', name: 'Splash'),
  settings(path: '/settings', name: 'Settings'),
  subjects(path: '/subjects', name: 'Subjects'),
  subjectDetails(path: '/subjects/:subjectId', name: 'Subject Details'),
  changePassword(path: '/settings/change-password', name: 'Change Password');

  final String path;
  final String name;

  const AppRoute({required this.path, required this.name});
}
