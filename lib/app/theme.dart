import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color background = Color(0xFF0D0D1A);
  static const Color primaryNeon = Color(0xFF00FFFF); // Cyan
  static const Color secondaryNeon = Color(0xFFFF00FF); // Magenta
  static const Color accentNeon = Color(0xFF00FF00); // Green
  static const Color warningNeon = Color(0xFFFF3300); // Red-Orange
  static const Color goldNeon = Color(0xFFFFD700);

  static ThemeData get neonTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      primaryColor: primaryNeon,
      colorScheme: const ColorScheme.dark(
        primary: primaryNeon,
        secondary: secondaryNeon,
        surface: background,
        error: warningNeon,
      ),
      textTheme: GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme).copyWith(
        displayLarge: GoogleFonts.outfit(
          color: primaryNeon,
          fontWeight: FontWeight.bold,
          shadows: [
            const Shadow(color: primaryNeon, blurRadius: 10),
          ],
        ),
        displayMedium: GoogleFonts.outfit(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: GoogleFonts.outfit(
          color: Colors.white,
          fontSize: 18,
        ),
        bodyMedium: GoogleFonts.outfit(
          color: Colors.white70,
          fontSize: 16,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: primaryNeon,
          side: const BorderSide(color: primaryNeon, width: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          textStyle: GoogleFonts.outfit(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ).copyWith(
          overlayColor: WidgetStateProperty.all(primaryNeon.withValues(alpha: 0.2)),
        ),
      ),
    );
  }
}
