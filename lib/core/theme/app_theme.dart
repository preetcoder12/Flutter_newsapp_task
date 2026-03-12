import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get darkTheme {
    final baseTheme = ThemeData.dark();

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
          letterSpacing: 6,
        ),
      ),
      textTheme: baseTheme.textTheme.copyWith(
        headlineLarge: GoogleFonts.robotoSlab(
          fontSize: 29,
          fontWeight: FontWeight.bold,
          color: AppColors.silver,
        ),
        headlineMedium: GoogleFonts.robotoSlab(
          fontSize: 20,
          fontWeight: FontWeight.normal,
          color: AppColors.silver,
        ),
        titleSmall: GoogleFonts.robotoSlab(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: AppColors.mutedGrey,
        ),
        bodyMedium: GoogleFonts.robotoSlab(
          fontSize: 14,
          fontWeight: FontWeight.normal,
          color: AppColors.mutedGrey,
          height: 1.5,
        ),
      ),
    );
  }
}
