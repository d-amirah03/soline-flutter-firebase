import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Soliné Signature Purple Palette (trendy, chic & demure)
  static const Color primaryViolet = Color(0xFF6C2BD9);
  static const Color deepIndigo = Color(0xFF2D1057);
  static const Color softLilac = Color(0xFFF3ECFF);
  static const Color lilacBorder = Color(0xFFE2D4F8);
  static const Color orchidAccent = Color(0xFFB36AE2);
  static const Color mutedMauve = Color(0xFF6E6280);
  static const Color canvasWhite = Color(0xFFFAF9FC);
  static const Color dangerRose = Color(0xFFDC2626);
  static const Color successEmerald = Color(0xFF15803D);

  static ThemeData get lightTheme {
    // Editorial serif for brand/headings + clean sans-serif for forms/cards
    final textTheme = TextTheme(
      displayLarge: GoogleFonts.cormorantGaramond(
        color: deepIndigo,
        fontWeight: FontWeight.w700,
      ),
      displayMedium: GoogleFonts.cormorantGaramond(
        color: deepIndigo,
        fontWeight: FontWeight.w700,
      ),
      displaySmall: GoogleFonts.cormorantGaramond(
        color: deepIndigo,
        fontWeight: FontWeight.w700,
      ),
      headlineLarge: GoogleFonts.cormorantGaramond(
        color: deepIndigo,
        fontWeight: FontWeight.w700,
      ),
      headlineMedium: GoogleFonts.cormorantGaramond(
        color: deepIndigo,
        fontWeight: FontWeight.w700,
      ),
      headlineSmall: GoogleFonts.cormorantGaramond(
        color: deepIndigo,
        fontWeight: FontWeight.w700,
      ),
      titleLarge: GoogleFonts.cormorantGaramond(
        color: deepIndigo,
        fontWeight: FontWeight.w700,
      ),
      titleMedium: GoogleFonts.plusJakartaSans(
        color: deepIndigo,
        fontWeight: FontWeight.w600,
      ),
      titleSmall: GoogleFonts.plusJakartaSans(
        color: deepIndigo,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: GoogleFonts.plusJakartaSans(color: deepIndigo),
      bodyMedium: GoogleFonts.plusJakartaSans(color: deepIndigo),
      bodySmall: GoogleFonts.plusJakartaSans(color: mutedMauve),
      labelLarge: GoogleFonts.plusJakartaSans(
        color: deepIndigo,
        fontWeight: FontWeight.w600,
      ),
      labelMedium: GoogleFonts.plusJakartaSans(color: mutedMauve),
      labelSmall: GoogleFonts.plusJakartaSans(color: mutedMauve),
    );

    return ThemeData(
      useMaterial3: true,
      textTheme: textTheme,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryViolet,
        primary: primaryViolet,
        secondary: orchidAccent,
        tertiary: deepIndigo,
        surface: Colors.white,
        error: dangerRose,
      ),
      scaffoldBackgroundColor: canvasWhite,
      appBarTheme: AppBarThemeData(
        backgroundColor: deepIndigo,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.cormorantGaramond(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
        ),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 2,
        shadowColor: primaryViolet.withValues(alpha: 0.08),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: lilacBorder, width: 1),
        ),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: Colors.white,
        prefixIconColor: primaryViolet,
        suffixIconColor: mutedMauve,
        labelStyle: GoogleFonts.plusJakartaSans(color: mutedMauve),
        hintStyle: GoogleFonts.plusJakartaSans(
          color: mutedMauve.withValues(alpha: 0.65),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: lilacBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: lilacBorder, width: 1.4),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: primaryViolet, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: dangerRose, width: 1.4),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: dangerRose, width: 2),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryViolet,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 52),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryViolet,
          minimumSize: const Size(double.infinity, 52),
          side: const BorderSide(color: primaryViolet, width: 1.6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryViolet,
          textStyle: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: primaryViolet,
        foregroundColor: Colors.white,
      ),
    );
  }
}
