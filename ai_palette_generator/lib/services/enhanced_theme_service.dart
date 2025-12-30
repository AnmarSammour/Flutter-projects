import 'package:flutter/material.dart';

class EnhancedAppColors {
  // Primary Colors
  static const Color primary = Color(0xFF2196F3);
  static const Color primaryDark = Color(0xFF1976D2);
  static const Color primaryLight = Color(0xFF64B5F6);

  // Background Colors
  static const Color background = Color(0xFF121212);
  static const Color surface = Color(0xFF1E1E1E);
  static const Color surfaceVariant = Color(0xFF2A2A2A);

  // Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B0B0);
  static const Color textTertiary = Color(0xFF808080);

  // Semantic Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFF44336);
  static const Color warning = Color(0xFFFFC107);
  static const Color info = Color(0xFF2196F3);

  // Border Colors
  static const Color border = Color(0xFF404040);
  static const Color borderLight = Color(0xFF303030);

  // Light mode colors
  static const Color lightBackground = Color(0xFFFAFAFA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightTextPrimary = Color(0xFF000000);
  static const Color lightTextSecondary = Color(0xFF666666);
}

class EnhancedAppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
}

class EnhancedAppBorderRadius {
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 24.0;
  static const double full = 999.0;
}

class EnhancedAppTheme {
  static ThemeData get darkTheme {
    return ThemeData.dark(useMaterial3: true).copyWith(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: EnhancedAppColors.background,
      cardColor: EnhancedAppColors.surface,
      colorScheme: ColorScheme.fromSeed(
        seedColor: EnhancedAppColors.primary,
        brightness: Brightness.dark,
        background: EnhancedAppColors.background,
        surface: EnhancedAppColors.surface,
      ),
      // AppBar
      appBarTheme: AppBarTheme(
        backgroundColor: EnhancedAppColors.surface,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: const TextStyle(
          color: EnhancedAppColors.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: const IconThemeData(
          color: EnhancedAppColors.textPrimary,
        ),
      ),
      // Text Theme
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: EnhancedAppColors.textPrimary,
        ),
        headlineMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: EnhancedAppColors.textPrimary,
        ),
        headlineSmall: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: EnhancedAppColors.textPrimary,
        ),
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: EnhancedAppColors.textPrimary,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: EnhancedAppColors.textPrimary,
        ),
        titleSmall: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: EnhancedAppColors.textSecondary,
        ),
        bodyLarge: TextStyle(
          fontSize: 16,
          color: EnhancedAppColors.textPrimary,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: EnhancedAppColors.textSecondary,
        ),
        bodySmall: TextStyle(
          fontSize: 12,
          color: EnhancedAppColors.textTertiary,
        ),
      ),
      // Input Decoration
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: EnhancedAppColors.surfaceVariant,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: EnhancedAppSpacing.md,
          vertical: EnhancedAppSpacing.sm,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(EnhancedAppBorderRadius.md),
          borderSide: const BorderSide(
            color: EnhancedAppColors.border,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(EnhancedAppBorderRadius.md),
          borderSide: const BorderSide(
            color: EnhancedAppColors.border,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(EnhancedAppBorderRadius.md),
          borderSide: const BorderSide(
            color: EnhancedAppColors.primary,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(EnhancedAppBorderRadius.md),
          borderSide: const BorderSide(
            color: EnhancedAppColors.error,
          ),
        ),
        hintStyle: const TextStyle(
          color: EnhancedAppColors.textTertiary,
        ),
      ),
      // Button Themes
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: EnhancedAppColors.primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(
            horizontal: EnhancedAppSpacing.lg,
            vertical: EnhancedAppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(EnhancedAppBorderRadius.md),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: EnhancedAppColors.primary,
          side: const BorderSide(
            color: EnhancedAppColors.primary,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: EnhancedAppSpacing.lg,
            vertical: EnhancedAppSpacing.md,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(EnhancedAppBorderRadius.md),
          ),
        ),
      ),
      // Icon Theme
      iconTheme: const IconThemeData(
        color: EnhancedAppColors.textPrimary,
      ),
    );
  }

  static ThemeData get lightTheme {
    return ThemeData.light(useMaterial3: true).copyWith(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: EnhancedAppColors.lightBackground,
      cardColor: EnhancedAppColors.lightSurface,
      colorScheme: ColorScheme.fromSeed(
        seedColor: EnhancedAppColors.primary,
        brightness: Brightness.light,
        background: EnhancedAppColors.lightBackground,
        surface: EnhancedAppColors.lightSurface,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: EnhancedAppColors.lightSurface,
        elevation: 1,
        centerTitle: false,
        titleTextStyle: const TextStyle(
          color: EnhancedAppColors.lightTextPrimary,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: const IconThemeData(
          color: EnhancedAppColors.lightTextPrimary,
        ),
      ),
    );
  }
}
