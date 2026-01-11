import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppStartup {
  static const _kOnboardingDone = 'onboarding_done';

  static Future<void> setOnboardingDone() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kOnboardingDone, true);
  }

  static Future<bool> isOnboardingDone() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_kOnboardingDone) ?? false;
  }

  static Future<String> resolveInitialRoute(BuildContext context) async {
    final done = await isOnboardingDone();
    return done ? '/login' : '/onboarding';
  }
}
