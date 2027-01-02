import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppColors {
  // Deep obsidian base (richer than flat dark gray for optical glass contrast)
  static const background = Color(0xFF050507);
  static const backgroundElevated = Color(0xFF0B0B0F);
  static const surface = Color(0xFF121216);
  static const surfaceElevated = Color(0xFF1A1A20);
  static const navBar = Color(0xFF0E0E12);

  // Liquid Champagne Gold palette
  static const gold = Color(0xFFDDB65C);
  static const goldLight = Color(0xFFF6E2A6);
  static const goldDark = Color(0xFFA67F28);
  static const goldShimmer = Color(0xFFFFF0C4);
  static const goldGlow = Color(0xFF4A3410);

  // Accessible high-contrast dark-mode text (>= 4.5:1 on obsidian glass)
  static const textPrimary = Color(0xFFF8F5EE);
  static const textSecondary = Color(0xFFC5BFB5);
  static const muted = Color(0xFFACA59B);

  // Optical glass borders & fills
  static const glassFill = Color(0x14FFFFFF);
  static const glassFillStrong = Color(0x1FFFFFFF);
  static const glassGoldFill = Color(0x1EDDB65C);
  static const glassBorderBright = Color(0x52F6E2A6);
  static const glassBorderSubtle = Color(0x20FFFFFF);

  // Semantic accents
  static const success = Color(0xFF52D196);
  static const warning = Color(0xFFF5BC57);
  static const danger = Color(0xFFFF7A85);
  static const info = Color(0xFF72BEFF);
}

class AppMotion {
  static const Duration fast = Duration(milliseconds: 140);
  static const Duration standard = Duration(milliseconds: 280);
  static const Duration slow = Duration(milliseconds: 420);
  static const Duration nav = Duration(milliseconds: 340);

  // iOS-style fluid deceleration spring curve
  static const Curve iosCurve = Cubic(0.22, 1.0, 0.36, 1.0);
  static const Curve iosSpring = Cubic(0.34, 1.28, 0.64, 1.0);
  static const Curve exitCurve = Curves.easeInCubic;
}

class AppRadii {
  static const double sm = 12;
  static const double md = 18;
  static const double lg = 24;
  static const double xl = 28;
  static const double pill = 999;
}

class AppText {
  static const List<String> fallback = [
    'SF Pro Display',
    'Plus Jakarta Sans',
    'Inter',
    'Noto Sans Devanagari',
    'Roboto',
    'sans-serif',
  ];

  static const TextStyle displayLarge = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.7,
    height: 1.15,
    color: AppColors.textPrimary,
    fontFamilyFallback: fallback,
  );

  static const TextStyle displayMedium = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.45,
    height: 1.2,
    color: AppColors.textPrimary,
    fontFamilyFallback: fallback,
  );

  static const TextStyle titleLarge = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.25,
    height: 1.25,
    color: AppColors.textPrimary,
    fontFamilyFallback: fallback,
  );

  static const TextStyle titleMedium = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.15,
    height: 1.3,
    color: AppColors.textPrimary,
    fontFamilyFallback: fallback,
  );

  static const TextStyle body = TextStyle(
    fontSize: 13.5,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.textPrimary,
    fontFamilyFallback: fallback,
  );

  static const TextStyle bodyMuted = TextStyle(
    fontSize: 12.5,
    fontWeight: FontWeight.w400,
    height: 1.45,
    color: AppColors.muted,
    fontFamilyFallback: fallback,
  );

  static const TextStyle labelCaps = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.35,
    color: AppColors.goldLight,
    fontFamilyFallback: fallback,
  );

  static const TextStyle numeric = TextStyle(
    fontFeatures: [FontFeature.tabularFigures()],
    fontFamilyFallback: fallback,
  );
}

ThemeData buildAppTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.background,
    splashColor: AppColors.gold.withValues(alpha: .10),
    highlightColor: Colors.transparent,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.gold,
      secondary: AppColors.goldLight,
      surface: AppColors.surface,
      error: AppColors.danger,
      onPrimary: Colors.black,
      onSecondary: Colors.black,
      onSurface: AppColors.textPrimary,
    ),
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: CupertinoPageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
        TargetPlatform.linux: CupertinoPageTransitionsBuilder(),
        TargetPlatform.windows: CupertinoPageTransitionsBuilder(),
      },
    ),
    textTheme: const TextTheme(
      displayLarge: AppText.displayLarge,
      headlineSmall: AppText.displayMedium,
      titleLarge: AppText.titleLarge,
      titleMedium: AppText.titleMedium,
      bodyLarge: AppText.body,
      bodyMedium: AppText.body,
      bodySmall: AppText.bodyMuted,
      labelSmall: AppText.labelCaps,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      foregroundColor: AppColors.textPrimary,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontSize: 16.5,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.2,
        color: AppColors.textPrimary,
        fontFamilyFallback: AppText.fallback,
      ),
    ),
    dividerColor: Colors.white12,
    snackBarTheme: SnackBarThemeData(
      backgroundColor: const Color(0xE81C1914),
      contentTextStyle: const TextStyle(
        color: AppColors.textPrimary,
        fontSize: 13,
        fontWeight: FontWeight.w500,
        fontFamilyFallback: AppText.fallback,
      ),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: AppColors.gold.withValues(alpha: .35)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white.withValues(alpha: .055),
      hintStyle: const TextStyle(color: AppColors.muted, fontSize: 13),
      labelStyle: const TextStyle(color: AppColors.goldLight, fontSize: 13),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Colors.white.withValues(alpha: .14)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Colors.white.withValues(alpha: .14)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.gold, width: 1.5),
      ),
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: AppColors.gold,
      inactiveTrackColor: Colors.white12,
      thumbColor: AppColors.goldLight,
      overlayColor: AppColors.gold.withValues(alpha: .18),
      trackHeight: 4,
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.goldLight,
        minimumSize: const Size(48, 44),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.goldLight,
        minimumSize: const Size(48, 48),
        side: BorderSide(color: AppColors.gold.withValues(alpha: .42)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.gold,
        foregroundColor: Colors.black,
        minimumSize: const Size(48, 48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: const TextStyle(
          fontWeight: FontWeight.w800,
          letterSpacing: -0.1,
          fontFamilyFallback: AppText.fallback,
        ),
      ),
    ),
  );
}

BoxDecoration goldCardDecoration({
  double radius = 20,
  double borderOpacity = 0.24,
  bool gradient = false,
}) {
  return BoxDecoration(
    color: gradient ? null : Colors.white.withValues(alpha: .055),
    gradient: gradient
        ? LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF352815).withValues(alpha: .82),
              const Color(0xFF17130C).withValues(alpha: .78),
              const Color(0xFF0E0E12).withValues(alpha: .88),
            ],
          )
        : LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.white.withValues(alpha: .085),
              Colors.white.withValues(alpha: .032),
            ],
          ),
    borderRadius: BorderRadius.circular(radius),
    border: Border.all(
      color: AppColors.goldLight.withValues(alpha: borderOpacity),
      width: 0.9,
    ),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: .34),
        blurRadius: 10,
        offset: const Offset(0, 4),
      ),
    ],
  );
}

Color courseAccentColor(String courseId) {
  switch (courseId) {
    case 'basic':
      return const Color(0xFFE5C168);
    case 'dca':
      return const Color(0xFF72BEFF);
    case 'adca':
      return const Color(0xFF52D196);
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
