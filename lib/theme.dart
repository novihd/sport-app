// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SportsAppTheme {
  static const Color primaryPurple = Color(0xFF7A5AF8);
  static const Color deepPurple = Color(0xFF4D37A5);
  static const Color lightPurple = Color(0xFF9B7EFF);
  static const Color vibrantOrange = Color(0xFFFF6B35);
  static const Color tealAccent = Color(0xFF14B8A6);
  static const Color pinkAccent = Color(0xFFEC4899);
  
  static const Color darkBackground = Color(0xFF1E1B4B);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color surfaceColor = Color(0xFFF8FAFC);
  
  static const Color primaryText = Color(0xFF1F2937);
  static const Color secondaryText = Color(0xFF6B7280);
  static const Color whiteText = Color(0xFFFFFFFF);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      
      colorScheme: const ColorScheme.light(
        primary: primaryPurple,
        primaryContainer: lightPurple,
        onPrimary: whiteText,
        onPrimaryContainer: deepPurple,
        secondary: vibrantOrange,
        secondaryContainer: Color(0xFFFFE4DB),
        onSecondary: whiteText,
        onSecondaryContainer: Color(0xFFB8441F),
        tertiary: tealAccent,
        tertiaryContainer: Color(0xFFB2F5EA),
        onTertiary: whiteText,
        onTertiaryContainer: Color(0xFF065F46),
        surface: cardBackground,
        surfaceVariant: Color(0xFFF1F5F9),
        onSurface: primaryText,
        onSurfaceVariant: secondaryText,
        background: surfaceColor,
        onBackground: primaryText,
        outline: Color(0xFFE5E7EB),
        outlineVariant: Color(0xFFF1F5F9),
      ),
      
      textTheme: GoogleFonts.rubikTextTheme().copyWith(
        displayLarge: GoogleFonts.rubik(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: primaryText,
        ),
        displayMedium: GoogleFonts.rubik(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: primaryText,
        ),
        headlineLarge: GoogleFonts.rubik(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: primaryText,
        ),
        headlineMedium: GoogleFonts.rubik(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: primaryText,
        ),
        titleLarge: GoogleFonts.rubik(
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: primaryText,
        ),
        titleMedium: GoogleFonts.rubik(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: primaryText,
        ),
        bodyLarge: GoogleFonts.rubik(
          fontSize: 16,
          fontWeight: FontWeight.normal,
          color: primaryText,
        ),
        bodyMedium: GoogleFonts.rubik(
          fontSize: 14,
          fontWeight: FontWeight.normal,
          color: secondaryText,
        ),
        labelLarge: GoogleFonts.rubik(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: whiteText,
        ),
      ),
      
      appBarTheme: AppBarTheme(
        backgroundColor: primaryPurple,
        foregroundColor: whiteText,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.rubik(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: whiteText,
        ),
        iconTheme: const IconThemeData(color: whiteText),
      ),
      
      cardTheme: CardTheme(
        color: cardBackground,
        elevation: 4,
        shadowColor: Colors.black.withOpacity(0.1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryPurple,
          foregroundColor: whiteText,
          elevation: 2,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.rubik(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: vibrantOrange,
        foregroundColor: whiteText,
        elevation: 4,
      ),
      
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: cardBackground,
        selectedItemColor: primaryPurple,
        unselectedItemColor: secondaryText,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
        selectedLabelStyle: GoogleFonts.rubik(
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        unselectedLabelStyle: GoogleFonts.rubik(
          fontSize: 12,
          fontWeight: FontWeight.normal,
        ),
      ),
      
      chipTheme: ChipThemeData(
        backgroundColor: lightPurple.withOpacity(0.1),
        selectedColor: primaryPurple,
        labelStyle: GoogleFonts.rubik(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryPurple, width: 2),
        ),
        labelStyle: GoogleFonts.rubik(
          color: secondaryText,
          fontSize: 14,
        ),
        hintStyle: GoogleFonts.rubik(
          color: secondaryText,
          fontSize: 14,
        ),
      ),
    );
  }
}