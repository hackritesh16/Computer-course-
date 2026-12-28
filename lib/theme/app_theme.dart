import 'package:flutter/material.dart';

class AppColors {
  static const gold = Color(0xFFD6AE55);
  static const goldLight = Color(0xFFF2D58A);
  static const goldDark = Color(0xFF9E7B2F);
  static const background = Color(0xFF090909);
  static const surface = Color(0xFF171717);
  static const surfaceElevated = Color(0xFF202020);
  static const navBar = Color(0xFF111111);
  static const muted = Color(0xFFAAA6A0);
  static const textPrimary = Color(0xFFF7F4EE);
  static const success = Color(0xFF4CC38A);
  static const warning = Color(0xFFF0B44C);
  static const danger = Color(0xFFE06C75);
  static const info = Color(0xFF6BB5F5);
}

ThemeData buildAppTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.gold,
      secondary: AppColors.goldLight,
      surface: AppColors.surface,
      error: AppColors.danger,
      onPrimary: Colors.black,
      onSecondary: Colors.black,
      onSurface: AppColors.textPrimary,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.background,
      foregroundColor: AppColors.textPrimary,
      elevation: 0,
      centerTitle: false,
    ),
    dividerColor: Colors.white12,
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: AppColors.surfaceElevated,
      contentTextStyle: TextStyle(color: AppColors.textPrimary),
      behavior: SnackBarBehavior.floating,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surfaceElevated,
      hintStyle: const TextStyle(color: AppColors.muted, fontSize: 13),
      labelStyle: const TextStyle(color: AppColors.goldLight, fontSize: 13),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: AppColors.gold.withOpacity(.25)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: AppColors.gold.withOpacity(.22)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.gold, width: 1.4),
      ),
    ),
  );
}

BoxDecoration goldCardDecoration({
  double radius = 18,
  double borderOpacity = 0.22,
  bool gradient = false,
}) {
  return BoxDecoration(
    color: gradient ? null : AppColors.surface,
    gradient: gradient
        ? const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF292117),
              Color(0xFF15120D),
              Color(0xFF101010),
            ],
          )
        : null,
    borderRadius: BorderRadius.circular(radius),
    border: Border.all(color: AppColors.gold.withOpacity(borderOpacity)),
  );
}

Color courseAccentColor(String courseId) {
  switch (courseId) {
    case 'basic':
      return const Color(0xFFD6AE55);
    case 'dca':
      return const Color(0xFF6BB5F5);
    case 'adca':
      return const Color(0xFF4CC38A);
    default:
      return AppColors.gold;
  }
}

Color gradeColor(String grade) {
  switch (grade) {
    case 'A+':
    case 'A':
      return AppColors.success;
    case 'B+':
    case 'B':
      return AppColors.goldLight;
    case 'C':
    case 'D':
      return AppColors.warning;
    default:
      return AppColors.danger;
  }
}
