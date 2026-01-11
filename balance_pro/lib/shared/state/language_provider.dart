// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class LanguageProvider extends ChangeNotifier {
//   static const _key = 'app_lang';

//   Locale _locale = const Locale('en');
//   Locale get locale => _locale;

//   String get code => _locale.languageCode;

//   Future<void> load() async {
//     final prefs = await SharedPreferences.getInstance();
//     final saved = prefs.getString(_key) ?? 'en';
//     _locale = Locale(saved);
//     notifyListeners();
//   }

//   Future<void> setLocale(String code) async {
//     _locale = Locale(code);
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString(_key, code);
//     notifyListeners();
//   }
// }
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageProvider extends ChangeNotifier {
  static const _key = 'app_lang';

  Locale _locale = const Locale('en');
  Locale get locale => _locale;

  String get code => _locale.languageCode;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_key) ?? 'en';
    _locale = Locale(saved);
    notifyListeners();
  }

  Future<void> setLocale(String code) async {
    _locale = Locale(code);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, code);
    notifyListeners();
  }
}
