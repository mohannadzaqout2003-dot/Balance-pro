import 'package:flutter/material.dart';
import 'app_colors.dart';

extension ThemeX on BuildContext {
  AppColors get c {
    final isDark = Theme.of(this).brightness == Brightness.dark;
    return isDark ? AppColors.dark : AppColors.light;
  }
}
