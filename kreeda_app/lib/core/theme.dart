import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Colors from DESIGN.md
  static const Color surface = Color(0xFF131313);
  static const Color surfaceContainer = Color(0xFF1f1f1f);
  static const Color surfaceContainerHighest = Color(0xFF353535);
  static const Color surfaceContainerLowest = Color(0xFF0e0e0e);
  static const Color surfaceVariant = Color(0xFF353535);
  static const Color primary = Color(0xFF4be277);
  static const Color onPrimary = Color(0xFF003915);
  static const Color secondary = Color(0xFFffb3ad);
  static const Color onSecondary = Color(0xFF68000a);
  static const Color background = Color(0xFF131313);
  static const Color onBackground = Color(0xFFe2e2e2);
  static const Color onSurface = Color(0xFFe2e2e2);
  static const Color onSurfaceVariant = Color(0xFFbccbb9);
  
  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: primary,
        onPrimary: onPrimary,
        secondary: secondary,
        onSecondary: onSecondary,
        surface: surface,
        onSurface: onBackground,
        error: Color(0xFFffb4ab),
        onError: Color(0xFF690005),
      ),
      scaffoldBackgroundColor: background,
      textTheme: GoogleFonts.lexendTextTheme().copyWith(
        displayLarge: GoogleFonts.lexend(fontSize: 48, fontWeight: FontWeight.w800, letterSpacing: -1.92, height: 1.1),
        displayMedium: GoogleFonts.lexend(fontSize: 32, fontWeight: FontWeight.w700, letterSpacing: -0.64, height: 1.2),
        displaySmall: GoogleFonts.lexend(fontSize: 24, fontWeight: FontWeight.w700, height: 1.2),
        bodyLarge: GoogleFonts.lexend(fontSize: 18, fontWeight: FontWeight.w500, height: 1.5),
        bodyMedium: GoogleFonts.lexend(fontSize: 16, fontWeight: FontWeight.w400, height: 1.5),
        labelLarge: GoogleFonts.lexend(fontSize: 18, fontWeight: FontWeight.w700, height: 1.0), // Button
        labelSmall: GoogleFonts.lexend(fontSize: 12, fontWeight: FontWeight.w600, height: 1.0, letterSpacing: 0.6), // label-sm
      ).apply(
        bodyColor: onBackground,
        displayColor: primary,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: onPrimary,
          textStyle: GoogleFonts.lexend(fontSize: 18, fontWeight: FontWeight.w700),
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          side: const BorderSide(color: onBackground, width: 2),
          padding: const EdgeInsets.symmetric(vertical: 24),
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: onBackground,
          textStyle: GoogleFonts.lexend(fontSize: 18, fontWeight: FontWeight.w700),
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          side: const BorderSide(color: onBackground, width: 2),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        border: const OutlineInputBorder(
          borderSide: BorderSide(color: onBackground, width: 2),
          borderRadius: BorderRadius.zero,
        ),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: onBackground, width: 2),
          borderRadius: BorderRadius.zero,
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: primary, width: 2),
          borderRadius: BorderRadius.zero,
        ),
        labelStyle: GoogleFonts.lexend(fontSize: 12, fontWeight: FontWeight.w600, color: onSurfaceVariant),
      ),
    );
  }
}
