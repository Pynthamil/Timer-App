import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Light Mode
  static const Color lightBg = Color(0xFFF5F5F5);
  static const Color lightSurface = Colors.white;
  static const Color lightTextMain = Color(0xFF111111);
  static const Color lightTextSecondary = Color(0xFF777777);
  static const Color lightDivider = Color(0xFFEEEEEE);

  // Dark Mode
  static const Color darkBg = Color(0xFF0E0E0E);
  static const Color darkSurface = Color(0xFF1A1A1A);
  static const Color darkTextMain = Color(0xFFF5F5F5);
  static const Color darkTextSecondary = Color(0xFFA0A0A0);
  static const Color darkDivider = Color(0xFF222222);

  // Common
  static const Color primary = Color(0xFF4A90E2); // Modern Muted Blue
  static const Color accent = Color(0xFF4A90E2);
}

class AppTheme {
  static const double borderRadius = 12.0;

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: ColorScheme.light(
        surface: AppColors.lightSurface,
        primary: AppColors.primary,
        onPrimary: Colors.white,
        secondary: AppColors.accent,
        onSurface: AppColors.lightTextMain,
        onSurfaceVariant: AppColors.lightTextSecondary,
        outline: AppColors.lightDivider,
      ),
      scaffoldBackgroundColor: AppColors.lightBg,
      textTheme: GoogleFonts.outfitTextTheme().apply(
        bodyColor: AppColors.lightTextMain,
        displayColor: AppColors.lightTextMain,
      ),
      elevatedButtonTheme: _elevatedButtonTheme(Brightness.light),
      outlinedButtonTheme: _outlinedButtonTheme(Brightness.light),
      cardTheme: _cardTheme(Brightness.light),
      dividerTheme: const DividerThemeData(color: AppColors.lightDivider, thickness: 1),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.dark(
        surface: AppColors.darkSurface,
        primary: AppColors.primary,
        onPrimary: Colors.white,
        secondary: AppColors.accent,
        onSurface: AppColors.darkTextMain,
        onSurfaceVariant: AppColors.darkTextSecondary,
        outline: AppColors.darkDivider,
      ),
      scaffoldBackgroundColor: AppColors.darkBg,
      textTheme: GoogleFonts.outfitTextTheme().apply(
        bodyColor: AppColors.darkTextMain,
        displayColor: AppColors.darkTextMain,
      ),
      elevatedButtonTheme: _elevatedButtonTheme(Brightness.dark),
      outlinedButtonTheme: _outlinedButtonTheme(Brightness.dark),
      cardTheme: _cardTheme(Brightness.dark),
      dividerTheme: const DividerThemeData(color: AppColors.darkDivider, thickness: 1),
    );
  }

  static ElevatedButtonThemeData _elevatedButtonTheme(Brightness brightness) {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
      ),
    );
  }

  static OutlinedButtonThemeData _outlinedButtonTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: isDark ? AppColors.darkTextMain : AppColors.lightTextMain,
        side: BorderSide(color: isDark ? AppColors.darkDivider : AppColors.lightDivider),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
      ),
    );
  }

  static CardThemeData _cardTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    return CardThemeData(
      color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
      elevation: isDark ? 0 : 2,
      shadowColor: Colors.black.withOpacity(0.05),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        side: isDark ? const BorderSide(color: AppColors.darkDivider) : BorderSide.none,
      ),
      margin: const EdgeInsets.all(8),
    );
  }

  static TextStyle get timerTextStyle {
    return GoogleFonts.outfit(
      fontSize: 84,
      fontWeight: FontWeight.w600,
      letterSpacing: -2,
    );
  }

  static TextStyle get headingStyle {
    return GoogleFonts.outfit(
      fontSize: 24,
      fontWeight: FontWeight.w600,
    );
  }

  static TextStyle get subHeadingStyle {
    return GoogleFonts.outfit(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: AppColors.lightTextSecondary,
    );
  }
}
