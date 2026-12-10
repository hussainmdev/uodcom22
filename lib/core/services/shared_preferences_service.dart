import 'package:shared_preferences/shared_preferences.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:students_grades_platform/core/enum/term.dart';

part 'shared_preferences_service.g.dart';

@riverpod
SharedPreferencesService sharedPreferencesService(Ref ref) {
  return SharedPreferencesService();
}

class SharedPreferencesService {
  final _pref = SharedPreferencesAsync();


  void setDarkMode(bool isDarkMode) async {
    await _pref.setBool('is_dark_mode', isDarkMode);
  }

  Future<bool?> isDarkMode() async {
    return await _pref.getBool('is_dark_mode');
  }

  void setTerm(Term term) async{
    await _pref.setString('term', term.name);
  }

  Future<String?> getTerm() async {
    return await _pref.getString('term');
  }

  void setLocale(String languageCode) async {
    await _pref.setString('locale', languageCode);
  }

  Future<String?> getLocale() async {
    return await _pref.getString('locale');
  }

  void clearLocale() async {
    await _pref.remove('locale');
  }
}
