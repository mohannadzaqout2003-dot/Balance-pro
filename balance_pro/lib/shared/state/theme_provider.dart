// import 'package:balance_pro/core/theme/app_colors.dart';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class ThemeProvider extends ChangeNotifier {
//   static const String _key = 'theme_mode';

//   ThemeMode _mode = ThemeMode.system;
//   bool _initialized = false;

//   ThemeMode get themeMode => _mode;
//   bool get initialized => _initialized;
//   bool get isDark => _mode == ThemeMode.dark;

//   /// ✅ استدعِ هذا مرة واحدة من main: ThemeProvider()..init()
//   Future<void> init() async {
//     try {
//       final prefs = await SharedPreferences.getInstance();
//       final saved = prefs.getString(_key);

//       _mode = switch (saved) {
//         'dark' => ThemeMode.dark,
//         'light' => ThemeMode.light,
//         'system' => ThemeMode.system,
//         _ => ThemeMode.system,
//       };

//       _initialized = true;
//       notifyListeners();
//     } catch (_) {
//       // ✅ لو صار أي مشكلة بالتخزين، ما نخلي التطبيق يعلق
//       _mode = ThemeMode.system;
//       _initialized = true;
//       notifyListeners();
//     }
//   }

// AppColors get colors {
//   switch (_mode) {
//     case ThemeMode.dark:
//       return AppColors.dark;
//     case ThemeMode.light:
//       return AppColors.light;
//     case ThemeMode.system:
//       return WidgetsBinding.instance.platformDispatcher.platformBrightness ==
//               Brightness.dark
//           ? AppColors.dark
//           : AppColors.light;
//   }
// }

//   Future<void> setThemeMode(ThemeMode mode) async {
//     _mode = mode;
//     notifyListeners();

//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString(_key, mode.name);
//   }

//   Future<void> setDark(bool value) async {
//     await setThemeMode(value ? ThemeMode.dark : ThemeMode.light);
//   }
// }
import 'package:balance_pro/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  static const String _key = 'theme_mode';

  ThemeMode _mode = ThemeMode.system;
  bool _initialized = false;

  ThemeMode get themeMode => _mode;
  bool get initialized => _initialized;
  bool get isDark => _mode == ThemeMode.dark;

  /// ✅ استدعِ هذا مرة واحدة من main: ThemeProvider()..init()
  Future<void> init() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(_key);

      _mode = switch (saved) {
        'dark' => ThemeMode.dark,
        'light' => ThemeMode.light,
        'system' => ThemeMode.system,
        _ => ThemeMode.system,
      };

      _initialized = true;
      notifyListeners();
    } catch (_) {
      _mode = ThemeMode.system;
      _initialized = true;
      notifyListeners();
    }
  }

  AppColors get colors {
    switch (_mode) {
      case ThemeMode.dark:
        return AppColors.dark;
      case ThemeMode.light:
        return AppColors.light;
      case ThemeMode.system:
        return WidgetsBinding.instance.platformDispatcher.platformBrightness == Brightness.dark
            ? AppColors.dark
            : AppColors.light;
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _mode = mode;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, mode.name);
  }

  Future<void> setDark(bool value) async {
    await setThemeMode(value ? ThemeMode.dark : ThemeMode.light);
  }
}
