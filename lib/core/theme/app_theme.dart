import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get darkTheme {
    final baseTheme = ThemeData.dark();
    final robotoSlab = GoogleFonts.robotoSlab();

    return baseTheme.copyWith(
      scaffoldBackgroundColor: AppColors.darkGrey,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.black,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.robotoSlab(
          color: AppColors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
          letterSpacing: 6, // High letter spacing as per visual
        ),
      ),
      textTheme: baseTheme.textTheme.copyWith(
        // Used for Headlines and Detail Titles
        headlineLarge: GoogleFonts.robotoSlab(
          fontSize: 29,
          fontWeight: FontWeight.bold,
          color: AppColors.silver,
        ),
        // Used for Headlines in Cards
        headlineMedium: GoogleFonts.robotoSlab(
          fontSize: 20,
          fontWeight: FontWeight.normal, // Regular as per spec
          color: AppColors.silver,
        ),
        // Used for Metadata (Source, Date) - Bold 12sp
        titleSmall: GoogleFonts.robotoSlab(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: AppColors.mutedGrey,
        ),
        // Used for Details Content
        bodyMedium: GoogleFonts.robotoSlab(
          fontSize: 14,
          fontWeight: FontWeight.normal,
          color: AppColors.mutedGrey,
          height: 1.5, // Better readability
        ),
      ),
    );
  }
}
