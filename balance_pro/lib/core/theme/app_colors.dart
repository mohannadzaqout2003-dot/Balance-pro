import 'package:flutter/material.dart';

class AppColors {
  final Color background;
  final Color surface;

  final Color primary;
  final Color secondary;

  final Color textPrimary;
  final Color textSecondary;

  final Color icon;
  final Color divider;
  final Color border;

  /// ✅ Balanced status colors (NOT neon)
  final Color success;
  final Color successBg;
  final Color onSuccess;

  final Color error;
  final Color errorBg;
  final Color onError;

  const AppColors({
    required this.background,
    required this.surface,
    required this.primary,
    required this.secondary,
    required this.textPrimary,
    required this.textSecondary,
    required this.icon,
    required this.divider,
    required this.border,
    required this.success,
    required this.successBg,
    required this.onSuccess,
    required this.error,
    required this.errorBg,
    required this.onError,
  });

  /// 🌞 Light Mode — clean + warm background + fintech vibe
  static const light = AppColors(
    background: Color(0xFFF6F2EA), // warm off-white
    surface: Color(0xFFFFFFFF),

    primary: Color(0xFF5B5CE6), // refined indigo
    secondary: Color(0xFF8B7BFF),

    textPrimary: Color(0xFF14161A),
    textSecondary: Color(0xFF5C6670),

    icon: Color(0xFF14161A),
    divider: Color(0xFFE7E2D9),
    border: Color(0xFFE7E2D9),

    // ✅ balanced green (not neon)
    success: Color(0xFF1F8A5B),
    successBg: Color(0xFFE7F4EE),
    onSuccess: Color(0xFFFFFFFF),

    // ✅ balanced red (not neon)
    error: Color(0xFFC2413A),
    errorBg: Color(0xFFFBEAE8),
    onError: Color(0xFFFFFFFF),
  );

  /// 🌙 Dark Mode — charcoal + soft contrast
  static const dark = AppColors(
    background: Color(0xFF0B0C10), // deep charcoal
    surface: Color(0xFF14161A), // elevated panel

    primary: Color(0xFF9B8CFF), // soft indigo for dark
    secondary: Color(0xFF6F66FF),

    textPrimary: Color(0xFFEDEEF2),
    textSecondary: Color(0xFFB5BCC5),

    icon: Color(0xFFEDEEF2),
    divider: Color(0xFF23262D),
    border: Color(0xFF23262D),

    // ✅ balanced green (dark friendly)
    success: Color(0xFF2E9B6E),
    successBg: Color(0xFF16241D),
    onSuccess: Color(0xFFEDEEF2),

    // ✅ balanced red (dark friendly)
    error: Color(0xFFD0635A),
    errorBg: Color(0xFF2A1716),
    onError: Color(0xFFEDEEF2),
  );
}
