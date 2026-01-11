import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:balance_pro/core/services/biometric_service.dart';

class BiometricProvider extends ChangeNotifier {
  static const _key = 'biometric_enabled';

  bool _enabled = false;
  bool _loading = false;

  bool get enabled => _enabled;
  bool get loading => _loading;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _enabled = prefs.getBool(_key) ?? false;
    notifyListeners();
  }

  Future<void> _save(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, value);
  }

  Future<bool> setEnabled({
    required bool value,
    required String reason,
  }) async {
    if (_loading) return _enabled;

    _loading = true;
    notifyListeners();

    try {
      if (!value) {
        _enabled = false;
        await _save(false);
        return _enabled;
      }

      final ok = await BiometricService.instance.authenticate(reason: reason);
      if (ok) {
        _enabled = true;
        await _save(true);
      }
      return _enabled;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
