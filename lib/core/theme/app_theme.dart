import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.darkGrey,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.black,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: AppColors.white,
          fontSize: 24,
          fontWeight: FontWeight.bold,
          letterSpacing: 4,
        ),
      ),
      textTheme: TextTheme(
        headlineLarge: GoogleFonts.robotoSlab(
          fontSize: 29,
          fontWeight: FontWeight.bold,
          color: AppColors.white,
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
        ),
        bodyLarge: GoogleFonts.robotoSlab(
          fontSize: 20,
          fontWeight: FontWeight.normal,
          color: AppColors.silver,
        ),
      ),
    );
  }
}
